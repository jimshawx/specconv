//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
#include <windows.h>

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <stddef.h>
#include <process.h>
#include <assert.h>

#include "files.h"
#include "tapes.h"
#include "zxgfx.h"
#include "machine.h"
#include "emu.h"
#include "specem.h"
#include "sound.h"
#include "ay8912.h"
#include "stats.h"
#include "breakpt.h"
#include "statwin.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char retrieve_tape_bits(int cycles_used);

static unsigned int __stdcall emulation(void *mach);
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//extern REG_PACK regs;
extern unsigned int cycles_used;
extern unsigned int tape_cycles;
extern unsigned int tape_cycles_adjust;
extern unsigned int ay_cycles;

extern unsigned char speckeys[8];
extern unsigned char kempston_keys;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::page_ram(int bank)
{
	membank[3] = &rambanks[bank];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::init_parity(void)
{
	/*
//	FILE *f = fopen("parity.txt", "w");
	int x, b, c;
	for (x = 0; x < 256; x++)
	{
		c = 1;
		for (b = 1; b < 256; b<<=1)
		{
			c ^= !!(x&b);
		}
//		c ^= 1;
		parity[x] = c * FLAGS_PF;
//		fprintf(f, "%02X, ", parity[x]);
//		fputc('\n', f);
	}
//	fclose(f);
	*/
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by non-emulation code to access ram at speed, without contention or anything
void MACHINE::poke_fast(unsigned short a, unsigned char b)
{
	membank[a>>14]->memory[a&0x3fff]=b;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by emulation code to access ram with contention etc.
void MACHINE::poke(unsigned short a, unsigned char b)
{
	int bank;

	mark_type(a, MK_DATA_WR);

	bank = a>>14;

	if (bank == 1) screen->dirty_screen(first_scanline, a);

	if (membank[bank]->flags&BF_READONLY)
	{
		//write to ROM! (spectrum ROM does this in normal operation!)
	}
	else if (membank[bank]->flags&BF_CONTENDED)
	{
#if WRITE_CONTENTION
#endif
		//contended write
		membank[bank]->memory[a&0x3fff]=b;
	}
	else
	{
		//non-contended write
		membank[bank]->memory[a&0x3fff]=b;
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by non-emulation code to access ram at speed, without contention or anything
unsigned char MACHINE::peek_fast(unsigned short a)
{
	return membank[a>>14]->memory[a&0x3fff];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by non-emulation code to access ram at speed, without contention or anything
unsigned short MACHINE::peek_fastw(unsigned short a)
{
	return membank[a>>14]->memory[a&0x3fff] + 256*membank[(a+1)>>14]->memory[(a+1)&0x3fff];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::contend(int bank)
{
	bank;
#if READ_CONTENTION
	if (bank==1 || (membank[bank]->flags&BF_CONTENDED))
	{

		int scanline;
		int scanpixel;
		scanline = (cycle%frame_length) / line_length;
		scanpixel = (cycle%frame_length) % line_length;
		if (scanline >= (int)first_scanline && scanline < (int)first_scanline+192)
		{
			//we're on a visible scanline, check for borders
			if (scanpixel >= 47 && scanpixel < 47+128)
			{
				int contention;
				contention = (scanpixel-47)&7;
				switch (machine_id)
				{
					case SPEC_48K:
					case SPEC_16K:
						cycles_used += max(0, contention-2);
						break;
					default:
						cycles_used += max(0, contention-1);
				}

			}
		}
	}
#endif
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by emulation code to access ram with contention etc. (peeked as DATA)
unsigned char MACHINE::peek(unsigned short a)
{
	int bank;

	mark_type(a, MK_DATA_RD);

	bank = a>>14;
	contend(bank);
	
	return membank[bank]->memory[a&0x3fff];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//this one used by emulation code to access ram with contention etc. (peeked as CODE)
unsigned char MACHINE::peekc(unsigned short a)
{
	int bank;

	mark_type(a, MK_CODE);

	bank = a>>14;
	contend(bank);
	return membank[bank]->memory[a&0x3fff];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
//get the linear address of the memory
static unsigned char rom;
unsigned char *MACHINE::peeka(unsigned short a)
{
	int bank;

	mark_type(a, MK_DATA_RD);

	bank = a>>14;
	contend(bank);

	//ensure we don't corrupt rom
	if (membank[bank]->flags & BF_READONLY)
	{
		rom = membank[bank]->memory[a&0x3fff];
		return &rom;
	}

	return &membank[bank]->memory[a&0x3fff];
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::kill_machine(void)
{
	int x;

	for (x = 0; x < 4; x++)
	{
		if (rombanks[x].memory)
		{
			free(rombanks[x].memory);
			rombanks[x].memory=NULL;
		}
	}

	for (x = 0; x < 8; x++)
	{
		if (rambanks[x].memory)
		{
			free(rambanks[x].memory);
			rambanks[x].memory=NULL;
		}
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::reset_machine(void)
{
	REG_PACK *sregs;

	tape_playing = 0;
	last_was_ei = 0;

	switch (machine_id)
	{
		case SPEC_16K:
			membank[0] = &rombanks[0];
			membank[1] = &rambanks[0];
			membank[2] = &nullbank;
			membank[3] = &nullbank;
			break;

		case SPEC_48K:
			membank[0] = &rombanks[0];
			membank[1] = &rambanks[0];
			membank[2] = &rambanks[1];
			membank[3] = &rambanks[2];
			break;

		case SPEC_128K:
			membank[0] = &rombanks[0];
			membank[1] = &rambanks[5];
			membank[2] = &rambanks[2];
			membank[3] = &rambanks[0];
			break;

		case SPEC_PLUS2:
			membank[0] = &rombanks[0];
			membank[1] = &rambanks[5];
			membank[2] = &rambanks[2];
			membank[3] = &rambanks[0];
			break;

		case SPEC_PLUS2A:
		case SPEC_PLUS3:
			membank[0] = &rombanks[0];
			membank[1] = &rambanks[5];
			membank[2] = &rambanks[2];
			membank[3] = &rambanks[0];
			break;
		default:
			assert(0);

	}

	sregs = get_regs();
	memset(sregs, 0, sizeof *sregs);
	sregs->ix[0].i = 0xffff;
	sregs->ix[1].i = 0xffff;
	sregs->b.f = FLAGS_ZF;
	sregs->r=0x80;
	cycle=0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::reinit_machine(int type)
{
	kill_machine();
	machine_id = type;
	init_machine();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::init_machine(void)
{
	FILE *f;
	int x;
	char *folder;
	char rompath[_MAX_PATH];

	static const char * const rom_names[4]=
	{
		"roms\\48.rom",
		"roms\\128.rom",
		"roms\\plus2.rom",
		"roms\\plus3.rom",
	};

	folder = get_working_folder();
	strcat(folder, "\\");

//	kill_machine();
//	memset(&machine, 0, sizeof machine);
	set_rom_menu(machine_id);

	switch (machine_id)
	{
		case SPEC_16K:
			for (x = 0; x < 1; x++)
			{
				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
				rambanks[x].flags = (x==0)?BF_CONTENDED:0;
				rambanks[x].bank_no = x;
			}
			for (x = 1; x < 8; x++)
				rambanks[x].memory = NULL;

			rombanks[0].memory = (unsigned char *)malloc(0x4000);
			rombanks[0].flags = BF_READONLY;
			sprintf(rompath, "%s%s", folder, rom_names[0]);
			f = fopen(rompath, "rb");
			assert(f);
			fread(rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
			rombanks[0].bank_no = 0;

			rombanks[1].memory=NULL;
			rombanks[2].memory=NULL;
			rombanks[3].memory=NULL;

			screen_start = 14336;//224*64 border lines
			first_scanline = 64;
			line_length  = 224;
			frame_length = 69888;
			scanlines    = 312;
			cpu_hz = 3500000;

			nullbank.memory = (unsigned char *)calloc(0x4000,1);
			nullbank.bank_no = -1;
			nullbank.flags = BF_READONLY;

			break;

		case SPEC_48K:
			for (x = 0; x < 3; x++)
			{
				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
				rambanks[x].flags = (x==0)?BF_CONTENDED:0;
				rambanks[x].bank_no = x;
			}
			for (x = 3; x < 8; x++)
				rambanks[x].memory = NULL;

			rombanks[0].memory = (unsigned char *)malloc(0x4000);
			rombanks[0].flags = BF_READONLY;
			sprintf(rompath, "%s%s", folder, rom_names[0]);
			f = fopen(rompath, "rb");
			assert(f);
			fread(rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
			rombanks[0].bank_no = 0;

			rombanks[1].memory=NULL;
			rombanks[2].memory=NULL;
			rombanks[3].memory=NULL;

			screen_start = 14336;//224*64 border lines
			first_scanline = 64;
			line_length  = 224;
			frame_length = 69888;
			scanlines    = 312;
			cpu_hz = 3500000;
			break;

		case SPEC_128K:
			for (x = 0; x < 8; x++)
			{
				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[1]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				rombanks[x].memory = (unsigned char *)malloc(0x4000);
				fread(rombanks[x].memory, 0x4000, 1, f);
				rombanks[x].flags = BF_READONLY;
				rombanks[x].bank_no = x;
			}
			fclose(f);
			rombanks[2].memory=NULL;
			rombanks[3].memory=NULL;

			screen_start = 14364;//228*63 border lines
			first_scanline = 63;
			line_length  = 228;
			frame_length = 70908;
			scanlines    = 311;
			cpu_hz = 3546900;
			break;

		case SPEC_PLUS2:
			for (x = 0; x < 8; x++)
			{
				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[2]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				rombanks[x].memory = (unsigned char *)malloc(0x4000);
				rombanks[x].flags = BF_READONLY;
				fread(rombanks[x].memory, 0x4000, 1, f);
				rombanks[x].bank_no = x;
			}
			fclose(f);
			rombanks[2].memory=NULL;
			rombanks[3].memory=NULL;

			screen_start = 14364;//228*63 border lines
			first_scanline = 63;
			line_length  = 228;                       
			frame_length = 70908;                     
			scanlines    = 311;                       
			cpu_hz = 3546900;
			break;

		case SPEC_PLUS2A:
		case SPEC_PLUS3:
			for (x = 0; x < 8; x++)
			{
				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[3]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 4; x++)
			{
				rombanks[x].memory = (unsigned char *)malloc(0x4000);
				rombanks[x].flags = BF_READONLY;
				fread(rombanks[x].memory, 0x4000, 1, f);
				rombanks[x].bank_no = x;
			}
			fclose(f);

			screen_start = 14364;//228*63 border lines
			first_scanline = 63;
			line_length  = 228;                       
			frame_length = 70908;                     
			scanlines    = 311;                       
			cpu_hz = 3546900;
			break;

		default:
			assert(0);
	}

	ear_cycle = cpu_hz/SOUND_RATE;
	ear_timer = 0;

	ay_timer = ay_countdown = 1000;

	frame_timer = 0;
	interrupt_timer = 0;
	cycle = 0;

	reset_machine();

}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::update_screen(void)
{
	screen->dirty_whole_screen();

	if (machine_id >= SPEC_128K)
	{
		if (shadow_screen)
			screen->convert_screen(first_scanline, scanlines, rambanks[7].memory, (cycle>>13)&1, borders);
		else
			screen->convert_screen(first_scanline, scanlines, rambanks[5].memory, (cycle>>13)&1, borders);
	}
	else
	{
		screen->convert_screen(first_scanline, scanlines, membank[1]->memory, (cycle>>13)&1, borders);
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::set_tape(TAPE *tap)
{
	tape = tap;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::eject_tape(void)
{
	if (tape) delete tape;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::machine_play_tape(bool motor)
{
	tape_playing = motor;
	if (motor)
		tape->start_tape();
	else
		tape->stop_tape();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char MACHINE::retrieve_tape_bits(int cycles_used)
{
	unsigned char bit;
	bit = tape->get_next_bit(cycles_used);
	ear = bit;
	mic = bit;
	return (unsigned char)(0xff&~(bit<<6));
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::machine_page_rom()
{
	int n_roms;
	int curr_rom;

	switch (machine_id)
	{
		case SPEC_128K:
		case SPEC_PLUS2:
			n_roms = 2;
			break;
		case SPEC_PLUS2A:
		case SPEC_PLUS3:
			n_roms = 4;
			break;
		default:
			n_roms = 1;
	}

	curr_rom = membank[0]->bank_no;
	curr_rom++;
	curr_rom %= n_roms;
	membank[0] = &rombanks[curr_rom];

	disassemble_plain();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::toggle_fastscreen(void)
{
	fast_screen ^= 1;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::load_ram(unsigned char *code)
{
	int x;

	for (x = 0x4000; x < 0x10000; x++)
		poke((unsigned short)x, code[x]);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::set_ram(unsigned short dest, unsigned char *src, unsigned int length)
{
	while (length--)
		poke_fast(dest++, *src++);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short MACHINE::emulate_start_game(START_REGS *start_regs)
{
//	init_parity();
	REG_PACK *sregs;

	sregs = get_regs();

	sregs->i = start_regs->I;
	sregs->exregs.hl = start_regs->HL_alt;
	sregs->exregs.de = start_regs->DE_alt;
	sregs->exregs.bc = start_regs->BC_alt;
	sregs->exregs.af = start_regs->AF_alt;

	sregs->w.hl = start_regs->HL;
	sregs->w.de = start_regs->DE;
	sregs->w.bc = start_regs->BC;
	sregs->w.af = start_regs->AF;

	sregs->ix[R_IX].i = start_regs->IX;
	sregs->ix[R_IY].i = start_regs->IY;

	setr(start_regs->R);

	sregs->sp = start_regs->SP;

	sregs->im = start_regs->interrupt_mode;

	sregs->iff1 = start_regs->interrupt&1;
	sregs->iff2 = (start_regs->interrupt>>1)&1;

	border = start_regs->border_colour;

//	retn();
	sregs->pc = start_regs->PC;

	sregs->r7 = start_regs->R7;

	cycle = 0;

	port_7FFD = start_regs->port_7ffd;
	out(0x7ffd, port_7FFD);

return sregs->pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short MACHINE::emulate_next(void)
{
	unsigned char i;
//	int scanline;
	REG_PACK *sregs;

	sregs = get_regs();

	incr();

	cycles_used = 0;

	pc_trace(sregs->pc);
	//i = get_imm8();
	i = peekc(sregs->pc++);

	do_stats(CS_NORMAL, i);

	execute(i);

	assert(cycles_used);

	//3.5MHz = 70000 cycles per 1/50th (ish)
	interrupt_timer -= cycles_used;
	if (interrupt_timer < 0 && !last_was_ei)
	{
		if (peek_fast(sregs->pc)==118)//halt
			sregs->pc++;
		interrupt();
		interrupt_timer = frame_length;
	}

	//process the audio
	if (!tape_playing)
	{
		ear_timer -= cycles_used;
		if (ear_timer < 0)
		{
			add_click(ear);
			ear_timer += ear_cycle;
		}
		if (machine_id >= SPEC_128K)
		{
			ay_timer -= cycles_used;
			if (ay_timer < 0)
			{
				ay_timer += ay_countdown;
				if (fast_screen == false)
					AY_update(ay_timer);
			}
		}
		
		ay_cycles += cycles_used;
		tape_cycles = 0;
	}
	else
	{
		tape_cycles += cycles_used;
		tape_cycles -= tape_cycles_adjust;
		tape_cycles_adjust = 0;
	}

	//process the screen
	if (fast_screen == true)
	{
		frame_timer -= cycles_used;
		if (frame_timer < 0)
		{
			unsigned int scanline;

			scanline = (cycle % frame_length) / line_length;
			borders[scanline] = border;

			if (scanline == scanlines-1)
			{
				if (machine_id >= SPEC_128K)
				{
					if (shadow_screen)
						screen->convert_screen(first_scanline, scanlines, rambanks[7].memory, (cycle>>13)&1, borders);
					else
						screen->convert_screen(first_scanline, scanlines, rambanks[5].memory, (cycle>>13)&1, borders);
				}
				else
				{
					screen->convert_screen(first_scanline, scanlines, membank[1]->memory, (cycle>>13)&1, borders);
				}
			}

			frame_timer += line_length;
		}
	}
	else
	{
		frame_timer -= cycles_used;
		if (frame_timer < 0)
		{
			unsigned int scanline;

			scanline = (cycle % frame_length) / line_length;
			borders[scanline] = border;

			if (machine_id >= SPEC_128K)
			{
				if (shadow_screen)
					screen->convert_scanline(first_scanline, scanline, rambanks[7].memory, (cycle>>13)&1, border);
				else
					screen->convert_scanline(first_scanline, scanline, rambanks[5].memory, (cycle>>13)&1, border);
			}
			else
			{
				screen->convert_scanline(first_scanline, scanline, membank[1]->memory, (cycle>>13)&1, border);
			}
			if (scanline == scanlines-1)
			{
				screen->repaint_screen(first_scanline);
			}
			
			frame_timer += line_length;
		}
	}

	last_was_ei = 0;

	cycle += cycles_used;
return sregs->pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char MACHINE::in(unsigned short p, unsigned char *d)
{
	//other devices have priority over ULA

	//AY register 11xx xxxx xxxx xx0x
//	if ((p&0xC002) == 0xC000)
//	{
//		return;
//	}
	//AY data 10xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x8000)
	{
		switch (machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				*d = AY_read_data();
				return *d;
		}
	}

	//FDC Data Port (Read/Write)
	if ((p&0xF002) == 0x3000)
	{
		switch (machine_id)
		{
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				return 0;
		}
	}

	//Kempston joysick
	if ((p&0xE0)==0)
	{
//		(000FUDLR, active high)
		return kempston_keys;
	}

	//if (tape_playing)
	//	*d &= ~((ear^1)<<6);
		//*d &= ~(ear<<6);
		//*d &= ~((ear^1)<<4);

	//ULA port xxxx-xxxx-xxxx-xxx0
	if ((p&0x0001)==0)
	{
		*d=191;
		if (tape_playing)
		{
			tape_cycles_adjust = 0;
			retrieve_tape_bits(tape_cycles+tape_cycles_adjust);
			if (ear) 
				*d |= 1<<6;
			else
				*d &= ~(1<<6);
		}
		tape_cycles = 0;

		if (!(p&0x8000))
			*d &= speckeys[7];
		if (!(p&0x4000))
			*d &= speckeys[5];
		if (!(p&0x2000))
			*d &= speckeys[3];
		if (!(p&0x1000))
			*d &= speckeys[1];
		if (!(p&0x0800))
			*d &= speckeys[0];
		if (!(p&0x0400))
			*d &= speckeys[2];
		if (!(p&0x0200))
			*d &= speckeys[4];
		if (!(p&0x0100))
			*d &= speckeys[6];
	}
	return *d;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::out(unsigned short p, unsigned char d)
{

	//AY register 11xx xxxx xxxx xx0x
	if ((p&0xC002) == 0xC000)
	{
		switch (machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				AY_reg(d);
				return;
		}
	}
	//AY data 10xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x8000)
	{
		switch (machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				AY_data(d);
				//AY_update(ay_cycles);
				//ay_cycles=0;
				return;
		}
	}
	//128k memory page 01xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x4000)
	{
		switch (machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2:
				if (port_7FFD & 0x20)
					break;
				membank[3] = &rambanks[d&0x7];
				shadow_screen = !!(d&0x8);

				membank[0] = &rombanks[!!(d&0x10)];
				port_7FFD = d;
				return;

			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				if (port_7FFD & 0x20)
					break;

				{
				int rom;
				membank[3] = &rambanks[d&0x7];
				shadow_screen = !!(d&0x8);

				rom = !!(d&0x10);
				rom += 2*(!!(port_1FFD&0x4));

				membank[0] = &rombanks[rom];
				port_7FFD = d;
				}
				return;
		}
	}
	//+3 memory page 0001 xxxx xxxx xx0x
	if ((p&0xF002) == 0x1000)
	{
		switch (machine_id)
		{
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				if (port_7FFD & 0x20)
					break;
				port_1FFD = d;
				if (d&1)
				{
					//special mode
					switch ((d>>1)&0x3)
					{
						case 0:
							membank[0] = &rambanks[0];
							membank[1] = &rambanks[1];
							membank[2] = &rambanks[2];
							membank[3] = &rambanks[3];
							break;
						case 1:
							membank[0] = &rambanks[4];
							membank[1] = &rambanks[5];
							membank[2] = &rambanks[6];
							membank[3] = &rambanks[7];
							break;
						case 2:
							membank[0] = &rambanks[4];
							membank[1] = &rambanks[5];
							membank[2] = &rambanks[6];
							membank[3] = &rambanks[3];
							break;
						case 3:
							membank[0] = &rambanks[4];
							membank[1] = &rambanks[7];
							membank[2] = &rambanks[6];
							membank[3] = &rambanks[3];
							break;
					}
				}
				else
				{
					int rom;
					membank[3] = &rambanks[port_7FFD&0x7];
					shadow_screen = !!(port_7FFD&0x8);

					rom = !!(port_7FFD&0x10);
					rom += 2*(!!(d&0x4));

					membank[0] = &rombanks[rom];
				}
				return;
		}
	}

	//+3 uPD765A Disk Controller Status Register (Read)
	if ((p&0xF002) == 0x2000)
	{
		switch (machine_id)
		{
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				return;
		}
	}

	//FDC Data Port (Read/Write)
	if ((p&0xF002) == 0x3000)
	{
		switch (machine_id)
		{
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				return;
		}
	}

	//ULA port xxxx-xxxx-xxxx-xxx0
	if ((p&0x0001)==0)
	{
		border = d&0x7;
		ear = (unsigned char)!!(d&0x10);
		mic = (unsigned char)!!(d&0x8);
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::paint_screen(HDC hdc)
{
	screen->paint_screen(hdc, first_scanline);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
MACHINE::MACHINE(int type)
{
	tape = NULL;
	machine_id = type;

	fast_screen = false;

	init_parity();
	screen = new ZXSCREEN;

	fast_screen = false;

	last_was_ei = false;

	init_machine();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::begin_emulation(void)
{
	emulator = _beginthreadex(NULL, 0, ::emulation, this, 0, &handle);
	emulating = EMU_RUN;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
MACHINE *CreateMachine(int type)
{
	MACHINE *machine;

	machine = new MACHINE(type);
	machine->begin_emulation();

	return machine;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static bool emu_run=true;
MACHINE::~MACHINE()
{
	emulating = EMU_QUIT;
	emu_run = false;
	while (emu_run == false)
		Sleep(1);

	delete screen;
}
	
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned int __stdcall emulation(void *mach)
{
	MACHINE *machine = (MACHINE *)mach;
	machine->emulation();
	emu_run = true;
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::emulation(void)
{
	do
	{
		if (emulating==EMU_RUN || emulating == EMU_STEP)
		{
			emulate_next();
			if (check_breakpoints())
			{
				emulating = EMU_STOP;
				update_display();
			}
		}
		else if (emulating==EMU_STEPINTO)
		{
			emulate_next();
			update_display();
			emulating = EMU_STOP;
		}
	} while (emu_run == true);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void MACHINE::set_emulating(int emu_state)
{
	emulating = emu_state;
}
