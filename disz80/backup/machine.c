//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <assert.h>

#include "files.h"
#include "machine.h"
#include "emu.h"
#include "zxgfx.h"
#include "specem.h"
#include "sound.h"
#include "ay8912.h"
#include "stats.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char retrieve_tape_bits(int cycles_used);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static int fast_screen = 0;
MACHINE machine;
//extern REG_PACK regs;
extern int cycles_used;
extern int tape_cycles;
extern int ay_cycles;

static unsigned char borders[312];
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void kill_machine(void)
{
	int x;

	for (x = 0; x < 4; x++)
	{
		if (machine.rombanks[x].memory)
		{
			free(machine.rombanks[x].memory);
			machine.rombanks[x].memory=NULL;
		}
	}

	for (x = 0; x < 8; x++)
	{
		if (machine.rambanks[x].memory)
		{
			free(machine.rambanks[x].memory);
			machine.rambanks[x].memory=NULL;
		}
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void reset_machine(void)
{
	REG_PACK *sregs;

	machine.tape_playing = 0;
	machine.last_was_ei = 0;
	machine.rate_multiplier=0;

	switch (machine.machine_id)
	{
		case SPEC_16K:
			machine.membank[0] = &machine.rombanks[0];
			machine.membank[1] = &machine.rambanks[0];
			machine.membank[2] = &machine.nullbank;
			machine.membank[3] = &machine.nullbank;
			break;

		case SPEC_48K:
			machine.membank[0] = &machine.rombanks[0];
			machine.membank[1] = &machine.rambanks[0];
			machine.membank[2] = &machine.rambanks[1];
			machine.membank[3] = &machine.rambanks[2];
			break;

		case SPEC_128K:
			machine.membank[0] = &machine.rombanks[0];
			machine.membank[1] = &machine.rambanks[5];
			machine.membank[2] = &machine.rambanks[2];
			machine.membank[3] = &machine.rambanks[0];
			break;

		case SPEC_PLUS2:
			machine.membank[0] = &machine.rombanks[0];
			machine.membank[1] = &machine.rambanks[5];
			machine.membank[2] = &machine.rambanks[2];
			machine.membank[3] = &machine.rambanks[0];
			break;

		case SPEC_PLUS2A:
		case SPEC_PLUS3:
			machine.membank[0] = &machine.rombanks[0];
			machine.membank[1] = &machine.rambanks[5];
			machine.membank[2] = &machine.rambanks[2];
			machine.membank[3] = &machine.rambanks[0];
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
	machine.cycle=0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void init_machine(int machine_id)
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

	kill_machine();

	memset(&machine, 0, sizeof machine);

	set_rom_menu(machine_id);

	machine.machine_id = machine_id;

	switch (machine_id)
	{
		case SPEC_16K:
			for (x = 0; x < 1; x++)
			{
				machine.rambanks[x].memory = calloc(0x4000,1);
				machine.rambanks[x].flags = (x==0)?BF_CONTENDED:0;
				machine.rambanks[x].bank_no = x;
			}
			for (x = 1; x < 8; x++)
				machine.rambanks[x].memory = NULL;

			machine.rombanks[0].memory = malloc(0x4000);
			machine.rombanks[0].flags = BF_READONLY;
			sprintf(rompath, "%s%s", folder, rom_names[0]);
			f = fopen(rompath, "rb");
			assert(f);
			fread(machine.rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
			machine.rombanks[0].bank_no = 0;

			machine.rombanks[1].memory=NULL;
			machine.rombanks[2].memory=NULL;
			machine.rombanks[3].memory=NULL;

			machine.screen_start = 14336;//224*64 border lines
			machine.first_scanline = 64;
			machine.line_length  = 224;
			machine.frame_length = 69888;
			machine.scanlines    = 312;
			machine.cpu_hz = 3500000;

			machine.nullbank.memory = calloc(0x4000,1);
			machine.nullbank.bank_no = -1;
			machine.nullbank.flags = BF_READONLY;

			break;

		case SPEC_48K:
			for (x = 0; x < 3; x++)
			{
				machine.rambanks[x].memory = calloc(0x4000,1);
				machine.rambanks[x].flags = (x==0)?BF_CONTENDED:0;
				machine.rambanks[x].bank_no = x;
			}
			for (x = 3; x < 8; x++)
				machine.rambanks[x].memory = NULL;

			machine.rombanks[0].memory = malloc(0x4000);
			machine.rombanks[0].flags = BF_READONLY;
			sprintf(rompath, "%s%s", folder, rom_names[0]);
			f = fopen(rompath, "rb");
			assert(f);
			fread(machine.rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
			machine.rombanks[0].bank_no = 0;

			machine.rombanks[1].memory=NULL;
			machine.rombanks[2].memory=NULL;
			machine.rombanks[3].memory=NULL;

			machine.screen_start = 14336;//224*64 border lines
			machine.first_scanline = 64;
			machine.line_length  = 224;
			machine.frame_length = 69888;
			machine.scanlines    = 312;
			machine.cpu_hz = 3500000;
			break;

		case SPEC_128K:
			for (x = 0; x < 8; x++)
			{
				machine.rambanks[x].memory = calloc(0x4000,1);
				machine.rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				machine.rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[1]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				machine.rombanks[x].memory = malloc(0x4000);
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
				machine.rombanks[x].flags = BF_READONLY;
				machine.rombanks[x].bank_no = x;
			}
			fclose(f);
			machine.rombanks[2].memory=NULL;
			machine.rombanks[3].memory=NULL;

			machine.screen_start = 14364;//228*63 border lines
			machine.first_scanline = 63;
			machine.line_length  = 228;
			machine.frame_length = 70908;
			machine.scanlines    = 311;
			machine.cpu_hz = 3546900;
			break;

		case SPEC_PLUS2:
			for (x = 0; x < 8; x++)
			{
				machine.rambanks[x].memory = calloc(0x4000,1);
				machine.rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				machine.rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[2]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				machine.rombanks[x].memory = malloc(0x4000);
				machine.rombanks[x].flags = BF_READONLY;
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
				machine.rombanks[x].bank_no = x;
			}
			fclose(f);
			machine.rombanks[2].memory=NULL;
			machine.rombanks[3].memory=NULL;

			machine.screen_start = 14364;//228*63 border lines
			machine.first_scanline = 63;
			machine.line_length  = 228;                       
			machine.frame_length = 70908;                     
			machine.scanlines    = 311;                       
			machine.cpu_hz = 3546900;
			break;

		case SPEC_PLUS2A:
		case SPEC_PLUS3:
			for (x = 0; x < 8; x++)
			{
				machine.rambanks[x].memory = calloc(0x4000,1);
				machine.rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
				machine.rambanks[x].bank_no = x;
			}

			sprintf(rompath, "%s%s", folder, rom_names[3]);
			f = fopen(rompath, "rb");
			assert(f);
			for (x = 0; x < 4; x++)
			{
				machine.rombanks[x].memory = malloc(0x4000);
				machine.rombanks[x].flags = BF_READONLY;
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
				machine.rombanks[x].bank_no = x;
			}
			fclose(f);

			machine.screen_start = 14364;//228*63 border lines
			machine.first_scanline = 63;
			machine.line_length  = 228;                       
			machine.frame_length = 70908;                     
			machine.scanlines    = 311;                       
			machine.cpu_hz = 3546900;
			break;

		default:
			assert(0);
	}

	machine.ear_cycle = machine.cpu_hz/SOUND_RATE;
	machine.ear_timer = 0;

	machine.ay_timer = machine.ay_countdown = 1000;

	machine.frame_timer = 0;
	machine.interrupt_timer = 0;
	machine.cycle = 0;

	reset_machine();

}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void update_screen(void)
{
	dirty_whole_screen();

	if (machine.machine_id >= SPEC_128K)
	{
		if (machine.shadow_screen)
			convert_screen(machine.first_scanline, machine.scanlines, machine.rambanks[7].memory, (machine.cycle>>13)&1, borders);
		else
			convert_screen(machine.first_scanline, machine.scanlines, machine.rambanks[5].memory, (machine.cycle>>13)&1, borders);
	}
	else
	{
		convert_screen(machine.first_scanline, machine.scanlines, machine.membank[1]->memory, (machine.cycle>>13)&1, borders);
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void emulate_init(void)
{
	init_parity();
//	emulate_reset();
	create_screen();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void emulate_stop(void)
{
	kill_screen();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void machine_play_tape(int motor)
{
	machine.tape_playing = motor;
	if (motor)
		start_tape();
	else
		stop_tape();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char retrieve_tape_bits(int cycles_used)
{
	unsigned char bit;
	bit = get_next_bit(cycles_used);
	machine.ear = bit;
	machine.mic = bit;
	return (unsigned char)(0xff&~(bit<<6));
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_machine_rate(int mult)
{
	if (mult == -1)
		mult = 1000000;
	machine.rate_multiplier = mult;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void machine_page_rom()
{
	int n_roms;
	int curr_rom;

	switch (machine.machine_id)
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

	curr_rom = machine.membank[0]->bank_no;
	curr_rom++;
	curr_rom %= n_roms;
	machine.membank[0] = &machine.rombanks[curr_rom];

	disassemble_plain();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void toggle_fastscreen(void)
{
	fast_screen ^= 1;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void load_ram(unsigned char *code)
{
	int x;

	for (x = 0x4000; x < 0x10000; x++)
		poke((unsigned short)x, code[x]);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_ram(unsigned short dest, unsigned char *src, unsigned int length)
{
	while (length--)
		poke_fast(dest++, *src++);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short emulate_start_game(START_REGS *start_regs)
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

	machine.border = start_regs->border_colour;

//	retn();
	sregs->pc = start_regs->PC;

	sregs->r7 = start_regs->R7;

	machine.cycle = 0;

	machine.port_7FFD = start_regs->port_7ffd;
	out(0x7ffd, machine.port_7FFD);

return sregs->pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short emulate_next(void)
{
	unsigned char i;
//	int scanline;
	REG_PACK *sregs;

	sregs = get_regs();

	incr();

	cycles_used = 0;

	pc_trace(sregs->pc);
	i = get_imm8();

	do_stats(CS_NORMAL, i);

	execute(i);

	assert(cycles_used);

	//sample the border colour every scanline
//	scanline = (machine.cycle % machine.frame_length) / machine.line_length;
//	borders[scanline] = machine.border;

	//sample the ear bit every 3500000/11025
	machine.ear_timer -= cycles_used;//*machine.rate_multiplier;
	if (machine.ear_timer < 0)
	{
		add_click(machine.ear);
		machine.ear_timer += machine.ear_cycle;//*machine.rate_multiplier;
	}
	if (machine.tape_playing)
	{
		tape_cycles += cycles_used;
		//retrieve_tape_bits(cycles_used);
	}
	else
	{
		tape_cycles = 0;
	}

	//3.5MHz = 70000 cycles per 1/50th (ish)
	machine.interrupt_timer -= cycles_used;
	if (machine.interrupt_timer < 0 && !machine.last_was_ei)
	{
		if (peek_fast(sregs->pc)==118)//halt
			sregs->pc++;
		interrupt();
		machine.interrupt_timer = machine.frame_length;
	}

	if (fast_screen == 1)
	{
		machine.frame_timer -= cycles_used;
		if (machine.frame_timer < 0)
		{
			unsigned int scanline;

			scanline = (machine.cycle % machine.frame_length) / machine.line_length;
			borders[scanline] = machine.border;

			if (scanline == machine.scanlines-1)
			{
				if (machine.machine_id >= SPEC_128K)
				{
					if (machine.shadow_screen)
						convert_screen(machine.first_scanline, machine.scanlines, machine.rambanks[7].memory, (machine.cycle>>13)&1, borders);
					else
						convert_screen(machine.first_scanline, machine.scanlines, machine.rambanks[5].memory, (machine.cycle>>13)&1, borders);
				}
				else
				{
					convert_screen(machine.first_scanline, machine.scanlines, machine.membank[1]->memory, (machine.cycle>>13)&1, borders);
				}
			}

			machine.frame_timer += machine.line_length;
		}
	}
	else
	{
		machine.frame_timer -= cycles_used;
		if (machine.frame_timer < 0)
		{
			unsigned int scanline;

			scanline = (machine.cycle % machine.frame_length) / machine.line_length;
			borders[scanline] = machine.border;

			if (machine.machine_id >= SPEC_128K)
			{
				if (machine.shadow_screen)
					convert_scanline(machine.first_scanline, scanline, machine.rambanks[7].memory, (machine.cycle>>13)&1, machine.border);
				else
					convert_scanline(machine.first_scanline, scanline, machine.rambanks[5].memory, (machine.cycle>>13)&1, machine.border);
			}
			else
			{
				convert_scanline(machine.first_scanline, scanline, machine.membank[1]->memory, (machine.cycle>>13)&1, machine.border);
			}
			if (scanline == machine.scanlines-1)
			{
				repaint_screen(machine.first_scanline);
			}
			
			machine.frame_timer += machine.line_length;
		}
	}

	if (machine.machine_id >= SPEC_128K)
	{
		machine.ay_timer -= cycles_used;
		if (machine.ay_timer < 0)
		{
			machine.ay_timer += machine.ay_countdown;
			AY_update(machine.ay_timer);
		}
	}
	
	ay_cycles += cycles_used;

	machine.last_was_ei = 0;

	machine.cycle += cycles_used;
return sregs->pc;
}

