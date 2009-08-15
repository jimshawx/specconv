//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#include <windows.h>
// ^^^^--- only for message box

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <assert.h>

#include "files.h"
#include "zxgfx.h"
#include "emu.h"
#include "sound.h"
#include "dis.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char retrieve_tape_bits(int);
static void emulate_reset(void);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#define R_IX 0
#define R_IY 1
#define R_CBIY 2
#define R_CBIX 3

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static REG_PACK regs;

static unsigned char parity[256]=
{
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00,
	0x04, 0x00, 0x00, 0x04, 0x00, 0x04, 0x04, 0x00, 0x00, 0x04, 0x04, 0x00, 0x04, 0x00, 0x00, 0x04, 
};

static unsigned char ix_iy=R_IX;
static unsigned int cycles_used;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
enum
{
	CS_NORMAL,
	CS_CB,
	CS_ED,
	CS_FD,
	CS_DD,
	CS_FDCB,
	CS_DDCB,
};

int code_stats[7][256];
int coverage[65536];
unsigned short pc_track[512];
int pc_track_pos=0;

static void do_stats(int type, unsigned char i)
{
	code_stats[type][i]++;
}
void reset_coverage()
{
	memset(code_stats, 0, sizeof code_stats);
	memset(coverage, 0, sizeof coverage);
	pc_track_pos = 0;
}

#define MK_UNKN 0
#define MK_CODE 1
#define MK_DATA_RD 2
#define MK_DATA_WR 4

static void mark_type(unsigned short address, int type)
{
	coverage[address] |= type;
}

static void pc_trace(unsigned short address)
{
	pc_track[pc_track_pos++] = address;
	pc_track_pos&=511;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#define BF_CONTENDED 1
#define BF_READONLY  2

typedef struct
{
	int bank_no;
	unsigned int flags;
	unsigned char *memory;
} BANK;

typedef struct
{
	int machine_id;
	unsigned char border;
	unsigned char mic;
	unsigned char ear;
	unsigned int  cycle;
	int shadow_screen;

	int cpu_hz;

	BANK *membank[4];
	BANK rambanks[8];
	BANK rombanks[4];

	unsigned int first_scanline;
	unsigned int screen_start;
	unsigned int line_length;
	unsigned int frame_length;
	unsigned int scanlines;
	unsigned int ear_cycle;

	unsigned char port_7FFD;

	int ear_timer;
	int interrupt_timer;

	int tape_playing;

	int rate_multiplier;

	int last_was_ei;

} MACHINE;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static MACHINE machine;

static const char *rom_names[4]=
{
	"roms\\48.rom",
	"roms\\128.rom",
	"roms\\plus2.rom",
	"roms\\plus3.rom",
};

static unsigned char borders[312];

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void page_ram(int bank)
{
	machine.membank[3] = &machine.rambanks[bank];
}

void init_parity(void)
{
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
}


void poke_fast(unsigned short a, unsigned char b)
{
	machine.membank[a>>14]->memory[a&0x3fff]=b;
}

void poke(unsigned short a, unsigned char b)
{
	int bank;

	mark_type(a, MK_DATA_WR);

	bank = a>>14;

	if (machine.membank[bank]->flags&BF_READONLY)
	{
		//write to ROM! (spectrum ROM does this in normal operation!)
	}
	else if (machine.membank[bank]->flags&BF_CONTENDED)
	{
		//contended write
		machine.membank[bank]->memory[a&0x3fff]=b;
	}
	else
	{
		//non-contended write
		machine.membank[bank]->memory[a&0x3fff]=b;
	}
}

unsigned char peek_fast(unsigned short a)
{
	return machine.membank[a>>14]->memory[a&0x3fff];
}

unsigned short peek_fastw(unsigned short a)
{
	return machine.membank[a>>14]->memory[a&0x3fff] + 256*machine.membank[(a+1)>>14]->memory[(a+1)&0x3fff];
}

unsigned char peek(unsigned short a)
{
	int bank;

	mark_type(a, MK_DATA_RD);

	bank = a>>14;
	if (bank==1 || (machine.membank[bank]->flags&BF_CONTENDED))
	{
		int scanline;
		int scanpixel;
		scanline = (machine.cycle%machine.frame_length) / machine.line_length;
		scanpixel = (machine.cycle%machine.frame_length) % machine.line_length;
		if (scanline >= (int)machine.first_scanline && scanline < (int)machine.first_scanline+192)
		{
			//we're on a visible scanline, check for borders
			if (scanpixel >= 47 && scanpixel < 47+128)
			{
				int contention;
				contention = (scanpixel-47)&7;
				if (machine.machine_id == SPEC_48K)
					cycles_used += max(0, contention-2);
				else
					cycles_used += max(0, contention-1);

			}
		}
		return machine.membank[bank]->memory[a&0x3fff];
	}
	else
	{
		//non-contended read
		return machine.membank[bank]->memory[a&0x3fff];
	}
}

unsigned char peekc(unsigned short a)
{
	int bank;

	mark_type(a, MK_CODE);

	bank = a>>14;
	if (bank==1 || (machine.membank[bank]->flags&BF_CONTENDED))
	{
		int scanline;
		int scanpixel;
		scanline = (machine.cycle%machine.frame_length) / machine.line_length;
		scanpixel = (machine.cycle%machine.frame_length) % machine.line_length;
		if (scanline >= (int)machine.first_scanline && scanline < (int)machine.first_scanline+192)
		{
			//we're on a visible scanline, check for borders
			if (scanpixel >= 47 && scanpixel < 47+128)
			{
				int contention;
				contention = (scanpixel-47)&7;
				if (machine.machine_id == SPEC_48K)
					cycles_used += max(0, contention-2);
				else
					cycles_used += max(0, contention-1);

			}
		}
		return machine.membank[bank]->memory[a&0x3fff];
	}
	else
	{
		//non-contended read
		return machine.membank[bank]->memory[a&0x3fff];
	}
}

unsigned char *peeka(unsigned short a)
{
	int bank;
	bank = a>>14;
	return &machine.membank[bank]->memory[a&0x3fff];
}

void pokew(unsigned short a, unsigned short b)
{
	poke(a, (unsigned char)b);
	poke(a+1, (unsigned char)(b>>8));
}

unsigned short peekw(unsigned short a)
{
	unsigned short p;
	p = peek(a);
	p |= (unsigned short)peek(a+1)<<8;
return p;
}

unsigned short peekwc(unsigned short a)
{
	unsigned short p;
	p = peekc(a);
	p |= (unsigned short)peekc(a+1)<<8;
return p;
}

void push(unsigned short a)
{
	regs.sp -= 2;
	pokew(regs.sp,a);
}

unsigned short pop()
{
	unsigned short t;
	t = peekw(regs.sp);
	regs.sp += 2;
return t;
}

void interrupt(void)
{
	if (!regs.iff1)
		return;
	switch (regs.im)
	{
		case 0:
		case 1:
			push(regs.pc);
			regs.iff1 = regs.iff2 = 0;
			regs.pc = 56;
			break;
		case 2:
			push(regs.pc);
			regs.iff1 = regs.iff2 = 0;
			regs.pc = peekw(((unsigned short)regs.i<<8)|0xff);
			break;
	}
}

//---------------------------------------------------------------------------------------
// rotates and shifts
//---------------------------------------------------------------------------------------
void rl(unsigned char *a)
{
	unsigned char b, c;
	c = *a&0x80;
	b = !!(regs.b.f&FLAGS_CF);
	*a<<=1;
	*a |= b;

	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (c)
		regs.b.f |= FLAGS_CF;
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	regs.b.f |= parity[*a];

return;
}

void rr(unsigned char *a)
{
	unsigned char b, c;
	c = *a&1;
	b = !!(regs.b.f&FLAGS_CF);
	*a>>=1;
	*a |= b<<7;

	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (c)
		regs.b.f |= FLAGS_CF;
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	regs.b.f |= parity[*a];

return;
}

void rlc(unsigned char *a)
{
	unsigned char c;

	c=!!(*a&0x80);
	*a<<=1;
	*a|=c;
	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	regs.b.f |= parity[*a];
	if(c)
		regs.b.f |= FLAGS_CF;
}

void rrc(unsigned char *a)
{
	unsigned char c;

	c=*a&1;
	*a>>=1;
	*a|=c<<7;
	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	regs.b.f |= parity[*a];
	if(c)
		regs.b.f |= FLAGS_CF;
}

void sla(unsigned char *a)
{
	unsigned char b;
	b = *a&0x80;
	*a <<= 1;

	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	regs.b.f |= parity[*a];
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	if (b)
		regs.b.f |= FLAGS_CF;
}

void sra(unsigned char *a)
{
	unsigned char b;
	unsigned char c;
	b = *a&0x80;
	c = *a&1;
	*a >>= 1;
	*a |= b;

	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	regs.b.f |= parity[*a];
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	if (c)
		regs.b.f |= FLAGS_CF;

}

void sll(unsigned char *a)
{
	unsigned char c;
	c = *a&0x80;
	*a <<= 1;
	*a |= 1;
	
	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	regs.b.f |= parity[*a];
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	if (c)
		regs.b.f |= FLAGS_CF;
}

void srl(unsigned char *a)
{
	unsigned char b;
	b = *a&1;
	*a >>= 1;

	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	regs.b.f |= parity[*a];
	if (!*a)
		regs.b.f |= FLAGS_ZF;
	if (b)
		regs.b.f |= FLAGS_CF;
}

//---------------------------------------------------------------------------------------
// arithmetic
//---------------------------------------------------------------------------------------
void adc(unsigned char b)
{
	unsigned int c;
	unsigned char d;

	d = !!(regs.b.f & FLAGS_CF);
	c = regs.b.a + b + d;

	regs.b.f = c&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (c&0x100)
		regs.b.f |= FLAGS_CF;
//	if ((regs.b.a ^ ~b)&(regs.b.a ^ c)&0x80)
	if (~(regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((regs.b.a & 0xf) + (b & 0xf) + d) & FLAGS_HF;

	regs.b.a = c;

	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void add(unsigned char b)
{
	unsigned int c;
	c = regs.b.a + b;

	regs.b.f = c&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (c&0x100)
		regs.b.f |= FLAGS_CF;
//	if ((regs.b.a ^ ~b)&(regs.b.a ^ c)&0x80)
	if (~(regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((regs.b.a & 0xf) + (b & 0xf)) & FLAGS_HF;

	regs.b.a = c;

	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void sbc(unsigned char b)
{
	unsigned int c;
	unsigned char d;

	d = !!(regs.b.f & FLAGS_CF);
	c = regs.b.a - b - d;

	regs.b.f = (c&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_NF;
	if (c&0x100)
		regs.b.f |= FLAGS_CF;
	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf) - d) & FLAGS_HF;
	
	regs.b.a = c;

	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void sub(unsigned char b)
{
	unsigned int c;

	c = regs.b.a - b;

	regs.b.f = (c&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_NF;
	if (c&0x100)
		regs.b.f |= FLAGS_CF;
	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf)) & FLAGS_HF;
	
	regs.b.a = c;

	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void cp(unsigned char b)
{
	unsigned int c;

	c = regs.b.a - b;

	regs.b.f = (c&FLAGS_SF)|FLAGS_NF;
	regs.b.f |= b&(FLAGS_XF|FLAGS_YF);

	if (c&0x100)
		regs.b.f |= FLAGS_CF;
	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf)) & FLAGS_HF;
	
	if (!(c&0xff))
		regs.b.f |= FLAGS_ZF;
}

void and(unsigned char b)
{
	regs.b.a &= b;
	regs.b.f = (regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_HF;
	regs.b.f |= parity[regs.b.a];
	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void or(unsigned char b)
{
	regs.b.a |= b;
	regs.b.f = regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	regs.b.f |= parity[regs.b.a];
	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void xor(unsigned char b)
{
	regs.b.a ^= b;
	regs.b.f = regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	regs.b.f |= parity[regs.b.a];
	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void neg()
{
	unsigned char c;
	c = regs.b.a;
	regs.b.a=0;
	sub(c);
}

//---------------------------------------------------------------------------------------
// port I/O
//---------------------------------------------------------------------------------------
extern unsigned char speckeys[8];
unsigned char in(unsigned short p, unsigned char *d)
{
#pragma message("in not correctly implemented")
	*d = 0xff;

	//other devices have priority over ULA

	//AY register 11xx xxxx xxxx xx0x
	if ((p&0xC002) == 0xC000)
	{
	}
	//AY data 10xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x8000)
	{
	}
	//128k memory page 01xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x4000)
	{
		*d = machine.port_7FFD;
	}
	//+3 memory page 0001 xxxx xxxx xx0x
	if ((p&0xF002) == 0x1000)
	{
	}
	//Kempston joysick
	if ((p&0xE0)==0)
	{
//		(000FUDLR, active high)
	}

	if (machine.tape_playing)
		//*d &= ~((machine.ear<<5)|(machine.ear<<6));
		*d &= ~(machine.ear<<6);

	//ULA port xxxx-xxxx-xxxx-xxx0
	if ((p&0x0001)==0)
	{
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

	regs.b.f &= FLAGS_CF;
	regs.b.f |= *d&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

return *d;
}

void out(unsigned short p, unsigned char *d)
{
#pragma message("out not correctly implemented")

	//AY register 11xx xxxx xxxx xx0x
	if ((p&0xC002) == 0xC000)
	{
		switch (machine.machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				return;
		}
	}
	//AY data 10xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x8000)
	{
		switch (machine.machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				return;
		}
	}
	//128k memory page 01xx xxxx xxxx xx0x
	if ((p&0xC002) == 0x4000)
	{
		switch (machine.machine_id)
		{
			case SPEC_128K:
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				if (machine.port_7FFD & 0x20)
					return;
				machine.membank[3] = &machine.rambanks[*d&0x7];
				machine.shadow_screen = !!(*d&0x8);
				machine.membank[0] = &machine.rombanks[!!(*d&0x10)];
				machine.port_7FFD = *d;
//				disassemble_plain();
				{
				char dd[10];
				sprintf(dd, "%d\n", *d);
				OutputDebugString(dd);
				}
				return;
		}
	}
	//+3 memory page 0001 xxxx xxxx xx0x
	if ((p&0xF002) == 0x1000)
	{
		switch (machine.machine_id)
		{
			case SPEC_PLUS2A:
			case SPEC_PLUS3:
				if (machine.port_7FFD & 0x20)
					return;
				if (*d&1)
				{
					//special mode
					switch ((*d>>1)&0x3)
					{
						case 0:
							machine.membank[0] = &machine.rambanks[0];
							machine.membank[1] = &machine.rambanks[1];
							machine.membank[2] = &machine.rambanks[2];
							machine.membank[3] = &machine.rambanks[3];
							break;
						case 1:
							machine.membank[0] = &machine.rambanks[4];
							machine.membank[1] = &machine.rambanks[5];
							machine.membank[2] = &machine.rambanks[6];
							machine.membank[3] = &machine.rambanks[7];
							break;
						case 2:
							machine.membank[0] = &machine.rambanks[4];
							machine.membank[1] = &machine.rambanks[5];
							machine.membank[2] = &machine.rambanks[6];
							machine.membank[3] = &machine.rambanks[3];
							break;
						case 3:
							machine.membank[0] = &machine.rambanks[4];
							machine.membank[1] = &machine.rambanks[7];
							machine.membank[2] = &machine.rambanks[6];
							machine.membank[3] = &machine.rambanks[3];
							break;
					}
//					disassemble_plain();
				}
				else
				{
					//normal mode
					machine.membank[3] = &machine.rambanks[*d&0x7];
					machine.shadow_screen = !!(*d&0x8);
					if (machine.port_7FFD&0x10)
					{
						if (*d&0x4)
							machine.membank[0] = &machine.rombanks[3];
						else
							machine.membank[0] = &machine.rombanks[1];
					}
					else
					{
						if (*d&0x4)
							machine.membank[0] = &machine.rombanks[2];
						else
							machine.membank[0] = &machine.rombanks[0];
					}
//					disassemble_plain();
				}
				return;
		}
	}
	//Kempston joysick
	if ((p&0xE0)==0)
	{
//		(000FUDLR, active high)
	}

	//ULA port xxxx-xxxx-xxxx-xxx0
	if ((p&0x0001)==0)
	{
		machine.border = *d&0x7;
		machine.ear = !!(*d&0x10);
		machine.mic = !!(*d&0x8);
	}

	regs.b.f &= FLAGS_CF;
}

//---------------------------------------------------------------------------------------
// interrupt handling
//---------------------------------------------------------------------------------------
void retn(void)
{
	regs.iff1 = regs.iff2;
	regs.pc = pop();
}

void reti(void)
{
	regs.pc = pop();
}

void im(int m)
{
	regs.im = m;
}

//---------------------------------------------------------------------------------------
// block move
//---------------------------------------------------------------------------------------
void ldi(void)
{
	unsigned char c;

	c = peek(regs.w.hl);
	poke(regs.w.de, c);
	regs.w.de++;
	regs.w.hl++;
	regs.w.bc--;

	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_CF;

	c += regs.b.a;
	if (regs.w.bc)
		regs.b.f |= FLAGS_PF;
	if (c&2)
		regs.b.f |= FLAGS_YF;
	regs.b.f |= FLAGS_XF&c;
}

void cpi(void)
{
	unsigned char c;
	c = regs.b.f & FLAGS_CF;
	cp(peek(regs.w.hl));
	regs.b.f &= ~(FLAGS_PF|FLAGS_CF);

	regs.w.hl++;
	regs.w.bc--;

	if (regs.w.bc)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= c;
#pragma message("cpi - flags not right")
}

void ini(void)
{
	unsigned char c;
	in(regs.w.bc, &c);
	poke(regs.w.hl, c);
	regs.b.b--;
	regs.w.hl++;
	regs.b.f = regs.b.b&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (((int)c + (int)(regs.b.c+1))&0x100)
		regs.b.f |= FLAGS_CF|FLAGS_HF;
	if (c&0x80)
		regs.b.f |= FLAGS_NF;
	if (!regs.b.b)
		regs.b.f |= FLAGS_ZF;
#pragma message("ini - parity flag not right")
}

void outi(void)
{
	unsigned char c;
	c = peek(regs.w.hl);
	regs.b.b--;
	out(regs.w.bc, &c);
	regs.w.hl++;
	regs.b.f =  regs.b.b&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (((int)c + (int)(regs.b.c+1))&0x100)
		regs.b.f |= FLAGS_CF|FLAGS_HF;
	if (c&0x80)
		regs.b.f |= FLAGS_NF;
	if (!regs.b.b)
		regs.b.f |= FLAGS_ZF;
#pragma message("outi - parity flag not right")
}

      
void ldd(void)
{
	unsigned char c;

	c = peek(regs.w.hl);
	poke(regs.w.de, c);
	regs.w.de--;
	regs.w.hl--;
	regs.w.bc--;

	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_CF;

	c += regs.b.a;
	if (regs.w.bc)
		regs.b.f |= FLAGS_PF;
	if (c&2)
		regs.b.f |= FLAGS_YF;
	regs.b.f |= FLAGS_XF&c;
}

void cpd(void)
{
	unsigned char c;
	c = regs.b.f & FLAGS_CF;
	cp(peek(regs.w.hl));
	regs.b.f &= ~(FLAGS_PF|FLAGS_CF);

	regs.w.hl--;
	regs.w.bc--;

	if (regs.w.bc)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= c;
#pragma message("cpd - flags not right")
}

void ind(void)
{
	unsigned char c;
	in(regs.w.bc, &c);
	poke(regs.w.hl, c);
	regs.b.b--;
	regs.w.hl--;
	regs.b.f = regs.b.b&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (((int)c + (int)(regs.b.c-1))&0x100)
		regs.b.f |= FLAGS_CF|FLAGS_HF;
	if (c&0x80)
		regs.b.f |= FLAGS_NF;
	if (!regs.b.b)
		regs.b.f |= FLAGS_ZF;
#pragma message("ind - parity flag not right")
}

void outd(void)
{
	unsigned char c;
	c = peek(regs.w.hl);
	regs.b.b--;
	out(regs.w.bc, &c);
	regs.w.hl--;
	regs.b.f =  regs.b.b&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
	if (((int)c + (int)(regs.b.c-1))&0x100)
		regs.b.f |= FLAGS_CF|FLAGS_HF;
	if (c&0x80)
		regs.b.f |= FLAGS_NF;
	if (!regs.b.b)
		regs.b.f |= FLAGS_ZF;
#pragma message("outd - parity flag not right")
}

//---------------------------------------------------------------------------------------
// inc/dec
//---------------------------------------------------------------------------------------
void inc8(unsigned char *r)
{
	regs.b.f &= FLAGS_CF;
	if (*r==0x7f)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((*r&0xf)+1)&FLAGS_HF;
	(*r)++;
	regs.b.f |= *r&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (!*r)
		regs.b.f |= FLAGS_ZF;
}

void dec8(unsigned char *r)
{
	regs.b.f &= FLAGS_CF;
	regs.b.f |= FLAGS_NF;
	if (*r==0x80)
		regs.b.f |= FLAGS_PF;
	regs.b.f |= ((*r&0xf)-1)&FLAGS_HF;
	(*r)--;
	regs.b.f |= *r&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (!*r)
		regs.b.f |= FLAGS_ZF;
}

//---------------------------------------------------------------------------------------
// 16 bit arithmetic
//---------------------------------------------------------------------------------------
void add16(unsigned short *d, unsigned short r)
{
	unsigned int v;

	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_CF|FLAGS_HF|FLAGS_NF|FLAGS_ZF);
	v = *d+r;
	if (v&0x10000)
		regs.b.f |= FLAGS_CF;
	if (((*d&0xfff)+(r&0xfff))&0x1000)
		regs.b.f |= FLAGS_HF;

	*d = v;
	regs.b.f |= (*d>>8)&(FLAGS_XF|FLAGS_YF);

#pragma message("setting ZF in add16")
	if (!*d)
		regs.b.f |= FLAGS_ZF;

}

void adc16(unsigned short *a, unsigned short *b)
{
	unsigned int v;
	unsigned char c;

	c = !!(regs.b.f&FLAGS_CF);
	v = *a + *b + c;

	regs.b.f = (v>>8)&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

	if (((*a&0xfff)+(*b&0xfff)+c)&0x1000)
		regs.b.f |= FLAGS_HF;

//	if ((*a^~*b)&(*a^v)&0x8000)
	if (~(*a^*b)&(*a^v)&0x8000)
		regs.b.f |= FLAGS_PF;

	*a = v;

	if (v & 0x10000)
		regs.b.f |= FLAGS_CF;
	if (!*a)
		regs.b.f |= FLAGS_ZF;

}

void sbc16(unsigned short *a, unsigned short *b)
{
	unsigned short c;
	unsigned int v;

	c = !!(regs.b.f&FLAGS_CF);
	v = *a - *b - c;

	regs.b.f = (v>>8)&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	regs.b.f |= FLAGS_NF;

	if (((*a&0xfff)-(*b&0xfff)-c)&0x1000)
		regs.b.f |= FLAGS_HF;

	if ((*a^*b)&(*a^v)&0x8000)
		regs.b.f |= FLAGS_PF;

	*a = v;

	if (v&0x10000)
		regs.b.f |= FLAGS_CF;
	if (!*a)
		regs.b.f |= FLAGS_ZF;

}

//---------------------------------------------------------------------------------------
// instruction decoding
//---------------------------------------------------------------------------------------
unsigned short get_imm16()
{
	unsigned short v;
	v = peekwc(regs.pc);
	regs.pc += 2;
return v;
}

unsigned char get_imm8()
{
return peekc(regs.pc++);
}

unsigned char getr(void)
{
return (regs.r&0x7f)|regs.r7;
}

void setr(unsigned char r)
{
	regs.r = r;
	regs.r7 = r&0x80;
}

void incr()
{
	unsigned char c;
	c = regs.r&0x80;
	regs.r++;
	regs.r&=0x7f;
	regs.r |= c;
}

//---------------------------------------------------------------------------------------
// unshifted op-codes
//---------------------------------------------------------------------------------------
void nop(void)
{
	cycles_used += 4;
}

void ld_bci16(void)
{
	cycles_used += 10;
	regs.w.bc = get_imm16();
}

void ld_bca(void)
{
	cycles_used += 7;
	poke(regs.w.bc, regs.b.a);
}

void inc_bc(void)
{
	cycles_used += 6;
	regs.w.bc++;
}

void inc_b(void)
{
	cycles_used += 4;
	inc8(&regs.b.b);
}

void dec_b(void)
{
	cycles_used += 4;
	dec8(&regs.b.b);
}

void ld_bi8(void)
{
	cycles_used += 7;
	regs.b.b = get_imm8();
}

void rlca(void)
{
	unsigned char b;
 
	cycles_used += 4;

	b = regs.b.a&0x80;

	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF|FLAGS_CF);
	if (b)
		regs.b.f |= FLAGS_CF;

	regs.b.a<<=1;
	regs.b.a |= !!b;
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
}

void exafaf(void)
{
	unsigned short t;

	cycles_used += 4;

	t = regs.w.af;
	regs.w.af = regs.exregs.af;
	regs.exregs.af = t;
}

void add_hlbc(void)
{
	cycles_used += 11;
	add16(&regs.w.hl, regs.w.bc);
}

void ld_abc(void)
{
	cycles_used += 7;
	regs.b.a = peek(regs.w.bc);
}

void dec_bc(void)
{
	cycles_used += 6;
	regs.w.bc--;
}

void inc_c(void)
{
	cycles_used += 4;
	inc8(&regs.b.c);
}

void dec_c(void)
{
	cycles_used += 4;
	dec8(&regs.b.c);
}

void ld_ci8(void)
{
	cycles_used += 7;
	regs.b.c = get_imm8();
}

void rrca(void)
{
	unsigned char b;
	
	cycles_used += 4;
	b = regs.b.a&0x1;
	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF|FLAGS_CF);
	if (b)
		regs.b.f |= FLAGS_CF;

	regs.b.a>>=1;
	regs.b.a |= b<<7;

	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
}

void djnz(void)
{
	regs.b.b--;
	if (regs.b.b)
	{
		cycles_used += 13;
		regs.pc += (signed char)get_imm8();
	}
	else
	{
		cycles_used += 8;
		regs.pc++;
	}
}

void ld_dei16(void)
{
	cycles_used += 10;
	regs.w.de = get_imm16();
}

void ld_dea(void)
{
	cycles_used += 7;
	poke(regs.w.de, regs.b.a);
}

void inc_de(void)
{
	cycles_used += 6;
	regs.w.de++;
}

void inc_d(void)
{
	cycles_used += 4;
	inc8(&regs.b.d);
}

void dec_d(void)
{
	cycles_used += 4;
	dec8(&regs.b.d);
}

void ld_di8(void)
{
	cycles_used += 7;
	regs.b.d = get_imm8();
}

void rla(void)
{
	unsigned char b;
	unsigned char c;

	cycles_used += 4;
	
	c = !!(regs.b.f&FLAGS_CF);

	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF|FLAGS_CF);

	b = regs.b.a&0x80;
	regs.b.a<<=1;
	regs.b.a |= c;

	if (b)
		regs.b.f |= FLAGS_CF;
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
}

void jr(void)
{
	cycles_used += 12;
	regs.pc += (signed char)get_imm8();
}

void add_hlde(void)
{
	cycles_used += 11;
	add16(&regs.w.hl, regs.w.de);
}

void ld_ade(void)
{
	cycles_used += 7;
	regs.b.a = peek(regs.w.de);
}

void dec_de(void)
{
	cycles_used += 6;
	regs.w.de--;
}

void inc_e(void)
{
	cycles_used += 4;
	inc8(&regs.b.e);
}

void dec_e(void)
{
	cycles_used += 4;
	dec8(&regs.b.e);
}

void ld_ei8(void)
{
	cycles_used += 7;
	regs.b.e = get_imm8();
}

void rra(void)
{
	unsigned char b;
	unsigned char c;

	cycles_used += 4;

	c = !!(regs.b.f & FLAGS_CF);

	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF|FLAGS_CF);

	b = regs.b.a&1;

	regs.b.a>>=1;
	regs.b.a |= c<<7;

	if (b)
		regs.b.f |= FLAGS_CF;
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
}

void jr_nz(void)
{
	if (!(regs.b.f & FLAGS_ZF))
	{
		cycles_used += 12;
		regs.pc += (signed char)get_imm8();
	}
	else
	{
		cycles_used += 7;
		regs.pc++;
	}
}

void ld_hli16(void)
{
	cycles_used += 10;
	regs.w.hl = get_imm16();
}

void ld_i16hl(void)
{
	cycles_used += 16;
	pokew(get_imm16(), regs.w.hl);
}

void inc_hl(void)
{
	cycles_used += 6;
	regs.w.hl++;
}

void inc_h(void)
{
	cycles_used += 4;
	inc8(&regs.b.h);
}

void dec_h(void)
{
	cycles_used += 4;
	dec8(&regs.b.h);
}

void ld_hi8(void)
{
	cycles_used += 7;
	regs.b.h = get_imm8();
}

void daa(void)
{
	cycles_used += 4;
	if (regs.b.f&FLAGS_NF)	// previous instruction was SUB
	{
		if (regs.b.f&FLAGS_HF) 		regs.b.a -= 0x06;
		if (regs.b.f&FLAGS_CF) 		regs.b.a -= 0x60;
	}
	else		// previous instruction was ADD
	{
		if ((regs.b.a&0x0F)>0x09)	regs.b.f |= FLAGS_HF;
		if (regs.b.f&FLAGS_HF) 		regs.b.a += 0x06;
		if (regs.b.a>0x99) 			regs.b.f |= FLAGS_CF;
		if (regs.b.f&FLAGS_CF)		regs.b.a += 0x60;
	}

	regs.b.f &= FLAGS_CF|FLAGS_NF;
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
	if (!regs.b.a)
		regs.b.f |= FLAGS_ZF;
}

void jr_z(void)
{
	if (regs.b.f & FLAGS_ZF)
	{
		cycles_used += 12;
		regs.pc += (signed char)get_imm8();
	}
	else
	{
		cycles_used += 7;
		regs.pc++;
	}
}

void add_hlhl(void)
{
	cycles_used += 11;
	add16(&regs.w.hl, regs.w.hl);
}

void ld_hlci16(void)
{
	cycles_used += 16;
	regs.w.hl = peekw(get_imm16());
}

void dec_hl(void)
{
	cycles_used += 6;
	regs.w.hl--;
}

void inc_l(void)
{
	cycles_used += 4;
	inc8(&regs.b.l);
}

void dec_l(void)
{
	cycles_used += 4;
	dec8(&regs.b.l);
}

void ld_li8(void)
{
	cycles_used += 7;
	regs.b.l = get_imm8();
}

void cpl(void)
{
	cycles_used += 4;
	regs.b.a ^= 0xff;
	regs.b.f &= ~(FLAGS_XF|FLAGS_YF);
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
	regs.b.f |= FLAGS_HF|FLAGS_NF;
}

void jr_nc(void)
{
	if (!(regs.b.f & FLAGS_CF))
	{
		cycles_used += 12;
		regs.pc += (signed char)get_imm8();
	}
	else
	{
		cycles_used += 7;
		regs.pc++;
	}
}

void ld_spi16(void)
{
	cycles_used += 10;
	regs.sp = get_imm16();
}

void ld_i16a(void)
{
	cycles_used += 13;
	poke(get_imm16(), regs.b.a);
}

void inc_sp(void)
{
	cycles_used += 6;
	regs.sp++;
}

void inc_chl(void)
{
	cycles_used += 11;
	inc8(peeka(regs.w.hl));
}

void dec_chl(void)
{
	cycles_used += 11;
	dec8(peeka(regs.w.hl));
}

void ld_hli8(void)
{
	cycles_used += 10;
	poke(regs.w.hl, get_imm8());
}

void scf(void)
{
	cycles_used += 4;
	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF);
	regs.b.f |= FLAGS_CF|(regs.b.a&(FLAGS_XF|FLAGS_YF));
}

void jr_c(void)
{
	if (regs.b.f & FLAGS_CF)
	{
		cycles_used += 12;
		regs.pc += (signed char)get_imm8();
	}
	else
	{
		cycles_used += 7;
		regs.pc++;
	}
}

void add_hlsp(void)
{
	cycles_used += 11;
	add16(&regs.w.hl, regs.sp);
}

void ld_ai16(void)
{
	cycles_used += 13;
	regs.b.a = peek(get_imm16());
}

void dec_sp(void)
{
	cycles_used += 6;
	regs.sp--;
}

void inc_a(void)
{
	cycles_used += 4;
	inc8(&regs.b.a);
}

void dec_a(void)
{
	cycles_used += 4;
	dec8(&regs.b.a);
}

void ld_ai8(void)
{
	cycles_used += 7;
	regs.b.a = get_imm8();
}

void ccf(void)
{
	unsigned char c;
	cycles_used += 4;
	c = regs.b.f&FLAGS_CF;
	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_CF|FLAGS_HF);
	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);
	if (c)
		regs.b.f |= FLAGS_HF;
	else
		regs.b.f |= FLAGS_CF;
}

void ld_bb(void)
{
	cycles_used += 4;
}

void ld_bc(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.c;
}
void ld_bd(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.d;
}

void ld_be(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.e;
}

void ld_bh(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.h;
}

void ld_bl(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.l;
}
void ld_bhl(void)
{
	cycles_used += 7;
	regs.b.b = peek(regs.w.hl);
}
void ld_ba(void)
{
	cycles_used += 4;
	regs.b.b = regs.b.a;
}

void ld_cb(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.b;
}
void ld_cc(void)
{
	cycles_used += 4;
}
void ld_cd(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.d;
}
void ld_ce(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.e;
}
void ld_ch(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.h;
}
void ld_cl(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.l;
}
void ld_chl(void)
{
	cycles_used += 7;
	regs.b.c = peek(regs.w.hl);
}
void ld_ca(void)
{
	cycles_used += 4;
	regs.b.c = regs.b.a;
}
void ld_db(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.b;
}
void ld_dc(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.c;
}
void ld_dd(void)
{
	cycles_used += 4;
}
void ld_de(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.e;
}
void ld_dh(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.h;
}
void ld_dl(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.l;
}
void ld_dhl(void)
{
	cycles_used += 7;
	regs.b.d = peek(regs.w.hl);
}
void ld_da(void)
{
	cycles_used += 4;
	regs.b.d = regs.b.a;
}
void ld_eb(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.b;
}
void ld_ec(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.c;
}
void ld_ed(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.d;
}
void ld_ee(void)
{
	cycles_used += 4;
}
void ld_eh(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.h;
}
void ld_el(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.l;
}
void ld_ehl(void)
{
	cycles_used += 7;
	regs.b.e = peek(regs.w.hl);
}
void ld_ea(void)
{
	cycles_used += 4;
	regs.b.e = regs.b.a;
}
void ld_hb(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.b;
}
void ld_hc(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.c;
}
void ld_hd(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.d;
}
void ld_he(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.e;
}
void ld_hh(void)
{
	cycles_used += 4;
}
void ld_hl(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.l;
}
void ld_hhl(void)
{
	cycles_used += 7;
	regs.b.h = peek(regs.w.hl);
}
void ld_ha(void)
{
	cycles_used += 4;
	regs.b.h = regs.b.a;
}
void ld_lb(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.b;
}
void ld_lc(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.c;
}
void ld_ld(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.d;
}
void ld_le(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.e;
}
void ld_lh(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.h;
}
void ld_ll(void)
{
	cycles_used += 4;
}
void ld_lhl(void)
{
	cycles_used += 7;
	regs.b.l = peek(regs.w.hl);
}
void ld_la(void)
{
	cycles_used += 4;
	regs.b.l = regs.b.a;
}
void ld_hlb(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.b);
}
void ld_hlc(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.c);
}
void ld_hld(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.d);
}
void ld_hle(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.e);
}
void ld_hlh(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.h);
}
void ld_hll(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.l);
}
void halt(void)
{
//	cycles_used += 4;
//	assert(0);
	nop();
	regs.pc-=1;
}

void ld_hla(void)
{
	cycles_used += 7;
	poke(regs.w.hl, regs.b.a);
}

void ld_ab(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.b;
}
void ld_ac(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.c;
}
void ld_ad(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.d;
}
void ld_ae(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.e;
}
void ld_ah(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.h;
}
void ld_al(void)
{
	cycles_used += 4;
	regs.b.a = regs.b.l;
}
void ld_ahl(void)
{
	cycles_used += 7;
	regs.b.a = peek(regs.w.hl);
}
void ld_aa(void)
{
	cycles_used += 4;
}

void add_b(void)
{
	cycles_used += 4;
	add(regs.b.b);
}
void add_c(void)
{
	cycles_used += 4;
	add(regs.b.c);
}
void add_d(void)
{
	cycles_used += 4;
	add(regs.b.d);
}
void add_e(void)
{
	cycles_used += 4;
	add(regs.b.e);
}
void add_h(void)
{
	cycles_used += 4;
	add(regs.b.h);
}
void add_l(void)
{
	cycles_used += 4;
	add(regs.b.l);
}
void add_hl(void)
{
	cycles_used += 7;
	add(peek(regs.w.hl));
}
void add_a(void)
{
	cycles_used += 4;
	add(regs.b.a);
} 
void adc_b(void)
{
	cycles_used += 4;
	adc(regs.b.b);
}
void adc_c(void)
{
	cycles_used += 4;
	adc(regs.b.c);
}
void adc_d(void)
{
	cycles_used += 4;
	adc(regs.b.d);
}
void adc_e(void)
{
	cycles_used += 4;
	adc(regs.b.e);
}
void adc_h(void)
{
	cycles_used += 4;
	adc(regs.b.h);
}
void adc_l(void)
{
	cycles_used += 4;
	adc(regs.b.l);
}
void adc_hl(void)
{
	cycles_used += 7;
	adc(peek(regs.w.hl));
}
void adc_a(void)
{
	cycles_used += 4;
	adc(regs.b.a);
} 
void sub_b(void)
{
	cycles_used += 4;
	sub(regs.b.b);
}
void sub_c(void)
{
	cycles_used += 4;
	sub(regs.b.c);
}
void sub_d(void)
{
	cycles_used += 4;
	sub(regs.b.d);
}
void sub_e(void)
{
	cycles_used += 4;
	sub(regs.b.e);
}
void sub_h(void)
{
	cycles_used += 4;
	sub(regs.b.h);
}
void sub_l(void)
{
	cycles_used += 4;
	sub(regs.b.l);
}
void sub_hl(void)
{
	cycles_used += 7;
	sub(peek(regs.w.hl));
}
void sub_a(void)
{
	cycles_used += 4;
	sub(regs.b.a);
} 

void sbc_b(void)
{
	cycles_used += 4;
	sbc(regs.b.b);
}
void sbc_c(void)
{
	cycles_used += 4;
	sbc(regs.b.c);
}
void sbc_d(void)
{
	cycles_used += 4;
	sbc(regs.b.d);
}
void sbc_e(void)
{
	cycles_used += 4;
	sbc(regs.b.e);
}
void sbc_h(void)
{
	cycles_used += 4;
	sbc(regs.b.h);
}
void sbc_l(void)
{
	cycles_used += 4;
	sbc(regs.b.l);
}
void sbc_hl(void)
{
	cycles_used += 7;
	sbc(peek(regs.w.hl));
}
void sbc_a(void)
{
	cycles_used += 4;
	sbc(regs.b.a);
} 
void and_b(void)
{
	cycles_used += 4;
	and(regs.b.b);
}
void and_c(void)
{
	cycles_used += 4;
	and(regs.b.c);
}
void and_d(void)
{
	cycles_used += 4;
	and(regs.b.d);
}
void and_e(void)
{
	cycles_used += 4;
	and(regs.b.e);
}
void and_h(void)
{
	cycles_used += 4;
	and(regs.b.h);
}
void and_l(void)
{
	cycles_used += 4;
	and(regs.b.l);
}
void and_hl(void)
{
	cycles_used += 7;
	and(peek(regs.w.hl));
}
void and_a(void)
{
	cycles_used += 4;
	and(regs.b.a);
} 
void xor_b(void)
{
	cycles_used += 4;
	xor(regs.b.b);
}
void xor_c(void)
{
	cycles_used += 4;
	xor(regs.b.c);
}
void xor_d(void)
{
	cycles_used += 4;
	xor(regs.b.d);
}
void xor_e(void)
{
	cycles_used += 4;
	xor(regs.b.e);
}
void xor_h(void)
{
	cycles_used += 4;
	xor(regs.b.h);
}
void xor_l(void)
{
	cycles_used += 4;
	xor(regs.b.l);
}
void xor_hl(void)
{
	cycles_used += 7;
	xor(peek(regs.w.hl));
}
void xor_a(void)
{
	cycles_used += 4;
	xor(regs.b.a);
} 

void or_b(void)
{
	cycles_used += 4;
	or(regs.b.b);
}
void or_c(void)
{
	cycles_used += 4;
	or(regs.b.c);
}
void or_d(void)
{
	cycles_used += 4;
	or(regs.b.d);
}
void or_e(void)
{
	cycles_used += 4;
	or(regs.b.e);
}
void or_h(void)
{
	cycles_used += 4;
	or(regs.b.h);
}
void or_l(void)
{
	cycles_used += 4;
	or(regs.b.l);
}
void or_hl(void)
{
	cycles_used += 7;
	or(peek(regs.w.hl));
}
void or_a(void)
{
	cycles_used += 4;
	or(regs.b.a);
} 
void cp_b(void)
{
	cycles_used += 4;
	cp(regs.b.b);
}
void cp_c(void)
{
	cycles_used += 4;
	cp(regs.b.c);
}
void cp_d(void)
{
	cycles_used += 4;
	cp(regs.b.d);
}
void cp_e(void)
{
	cycles_used += 4;
	cp(regs.b.e);
}
void cp_h(void)
{
	cycles_used += 4;
	cp(regs.b.h);
}
void cp_l(void)
{
	cycles_used += 4;
	cp(regs.b.l);
}
void cp_hl(void)
{
	cycles_used += 7;
	cp(peek(regs.w.hl));
}
void cp_a(void)
{
	cycles_used += 4;
	cp(regs.b.a);
} 

void retnz(void)
{
	if (!(regs.b.f & FLAGS_ZF))
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void pop_bc(void)
{
	cycles_used += 10;
	regs.w.bc = pop();
}

void jp_nzi16(void)
{
	cycles_used += 10;
	if (!(regs.b.f & FLAGS_ZF))
		regs.pc = get_imm16();
	else
		regs.pc+=2;
}

void jp_i16(void)
{
	cycles_used += 10;
	regs.pc = get_imm16();
}

void call_nzi16(void)
{
	if (!(regs.b.f & FLAGS_ZF))
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc += 2;
	}
}

void push_bc(void)
{
	cycles_used += 11;
	push(regs.w.bc);
}

void add_i8(void)
{
	cycles_used += 7;
	add(get_imm8());
}

void rst_00h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0;
} 

void retz(void)
{
	if (regs.b.f & FLAGS_ZF)
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void ret(void)
{
	cycles_used += 10;
	regs.pc = pop();
}

void jp_zi16(void)
{
	cycles_used += 10;
	if (regs.b.f & FLAGS_ZF)
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void pfx_cb(void)
{
	unsigned char i;
	unsigned char *r, *r2;
	unsigned char v;
	signed char o;

	incr();

	if (ix_iy == R_CBIX || ix_iy == R_CBIY)
	{
		o = get_imm8();
	}

	i = get_imm8();

	if (ix_iy != R_CBIX && ix_iy != R_CBIY)
	{
		do_stats(CS_CB, i);
	}

	if (ix_iy == R_CBIX)
	{
		r = peeka(regs.ix[R_IX].i + o);
		//undocumented
		switch (i&7)
		{
			case 0: r2 = &regs.b.b; break;
			case 1: r2 = &regs.b.c; break;
			case 2: r2 = &regs.b.d; break;
			case 3: r2 = &regs.b.e; break;
			case 4: r2 = &regs.b.h; break;
			case 5: r2 = &regs.b.l; break;
			case 6:	r2 = NULL; break;
			case 7: r2 = &regs.b.a; break;
		}
	}
	else if (ix_iy == R_CBIY)
	{
		r = peeka(regs.ix[R_IY].i + o);
		//undocumented
		switch (i&7)
		{
			case 0: r2 = &regs.b.b; break;
			case 1: r2 = &regs.b.c; break;
			case 2: r2 = &regs.b.d; break;
			case 3: r2 = &regs.b.e; break;
			case 4: r2 = &regs.b.h; break;
			case 5: r2 = &regs.b.l; break;
			case 6:	r2 = NULL; break;
			case 7: r2 = &regs.b.a; break;
		}
	}
	else
	{
		switch (i&7)
		{
			case 0: r = &regs.b.b; break;
			case 1: r = &regs.b.c; break;
			case 2: r = &regs.b.d; break;
			case 3: r = &regs.b.e; break;
			case 4: r = &regs.b.h; break;
			case 5: r = &regs.b.l; break;
			case 6:	r = peeka(regs.w.hl);break;
			case 7: r = &regs.b.a; break;
		}
		r2 = NULL;
	}

	switch (i>>6)
	{
		case 0://rlc etc
			switch (i>>3)
			{
				case 0:	rlc(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 1:	rrc(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 2:	rl(r);  /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 3:	rr(r);  /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 4:	sla(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 5:	sra(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 6: sll(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				case 7: srl(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
				default:
					assert(0);
			}
			if ((i&7)==6)
				cycles_used += 15;
			else
				cycles_used += 8;
			break;
		case 1://bit
			if ((i&7)==6)
				cycles_used += 12;
			else
				cycles_used += 8;

			i -= 64;
			i >>= 3;
			assert(i>=0&&i<8);
			v = *r & (1<<i);

			regs.b.f &= FLAGS_CF;
			regs.b.f |= (v&(FLAGS_XF|FLAGS_YF|FLAGS_SF))|FLAGS_HF;
			if (!v)
				regs.b.f |= FLAGS_ZF|FLAGS_PF;
			break;

		case 2://res
#pragma message("res needs to generate write cycles when (hl) is target")
			if ((i&7)==6)
				cycles_used += 15;
			else
				cycles_used += 8;

			i -= 128;
			i >>= 3;
			assert(i>=0&&i<8);
			*r &= ~(1<<i);
			if (r2)//undocumented
				*r2 = *r;
			break;

		case 3://set
#pragma message("set needs to generate write cycles when (hl) is target")
			if ((i&7)==6)
				cycles_used += 15;
			else
				cycles_used += 8;

			i -= 192;
			i >>= 3;
			assert(i>=0&&i<8);
			*r |= 1<<i;
			if (r2)//undocumented
				*r2 = *r;
			break;
	}
}

void call_zi16(void)
{
	if (regs.b.f & FLAGS_ZF)
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc += 2;
	}
}

void call_i16(void)
{
	unsigned short t;
	cycles_used += 17;
	t = get_imm16();
	push(regs.pc);
	regs.pc = t;
}

void adc_i8(void)
{
	cycles_used += 7;
	adc(get_imm8());
}

void rst_08h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 8;
} 

void retnc(void)
{
	if (!(regs.b.f & FLAGS_CF))
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void pop_de(void)
{
	cycles_used += 10;
	regs.w.de=pop();
}

void jp_nci16(void)
{
	cycles_used += 10;
	if (!(regs.b.f & FLAGS_CF))
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void outai8(void)
{
	cycles_used += 11;
	out((unsigned short)get_imm8(), &regs.b.a);
}

void call_nci16(void)
{
	if (!(regs.b.f & FLAGS_CF))
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc += 2;
	}
}

void push_de(void)
{
	cycles_used += 11;
	push(regs.w.de);
}

void sub_i8(void)
{
	cycles_used += 7;
	sub(get_imm8());
}

void rst_10h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x10;
} 

void retc(void)
{
	if (regs.b.f & FLAGS_CF)
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void exx(void)
{
	unsigned short t;

	cycles_used += 4;

	t = regs.w.bc;
	regs.w.bc = regs.exregs.bc;
	regs.exregs.bc = t;

	t = regs.w.de;
	regs.w.de = regs.exregs.de;
	regs.exregs.de = t;

	t = regs.w.hl;
	regs.w.hl = regs.exregs.hl;
	regs.exregs.hl = t;
}

void jp_ci16(void)
{
	cycles_used += 10;
	if (regs.b.f & FLAGS_CF)
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void inai8(void)
{
	cycles_used += 11;
	regs.b.a = in(((unsigned short)regs.b.a<<8)|get_imm8(), &regs.b.a);
}

void call_ci16(void)
{
	if (regs.b.f & FLAGS_CF)
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc += 2;
	}
}

//0xDD

void sbc_i8(void)
{
	cycles_used += 7;
	sbc(get_imm8());
}

void rst_18h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x18;
} 

void retpo(void)
{
	if (!(regs.b.f & FLAGS_PF))
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void pop_hl(void)
{
	cycles_used += 11;
	regs.w.hl = pop();
}

void jp_poi16(void)
{
	cycles_used += 10;
	if (!(regs.b.f & FLAGS_PF))
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void exhlsp(void)
{
	unsigned short hl;
	cycles_used += 19;
	hl = regs.w.hl;
	regs.w.hl = peekw(regs.sp);
	pokew(regs.sp, hl);
}

void call_poi16(void)
{
	if (!(regs.b.f & FLAGS_PF))
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc+=2;
	}
}

void push_hl(void)
{
	cycles_used += 11;
	push(regs.w.hl);
}

void and_i8(void)
{
	cycles_used += 7;
	and(get_imm8());
}

void rst_20h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x20;
} 

void retpe(void)
{
	if (regs.b.f & FLAGS_PF)
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void ld_pchl(void)//aka jp (hl) - It's not indirect though!
{
	cycles_used += 4;
	regs.pc = regs.w.hl;
}

void jp_pei16(void)
{
	cycles_used += 10;
	if (regs.b.f & FLAGS_PF)
		regs.pc = get_imm16();
	else
		regs.pc+=2;
}

void exdehl(void)
{
	unsigned short t;
	cycles_used += 4;
	t = regs.w.de;
	regs.w.de = regs.w.hl;
	regs.w.hl = t;
}

void call_pei16(void)
{
	if (regs.b.f & FLAGS_PF)
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc += 2;
	}
}

void pfx_ed(void)
{
	unsigned char i;
	unsigned char *r;
	unsigned short *rr;

	i = get_imm8();

	do_stats(CS_ED, i);

	if (i >= 64 && i < 128)
	{
		i-=64;
		switch (i&7)
		{
			case 0:	//in R,(c)
				{
				unsigned char zero;
				switch (i>>3)
				{
					case 0:	r = &regs.b.b; break;
					case 1:	r = &regs.b.c; break;
					case 2:	r = &regs.b.d; break;
					case 3:	r = &regs.b.e; break;
					case 4:	r = &regs.b.h; break;
					case 5:	r = &regs.b.l; break;
					case 6:	r = &zero;//&regs.b.f; break;
					case 7:	r = &regs.b.a; break;
				}
				cycles_used += 12;
				in(regs.w.bc, r);
				}
				break;
			case 1: //out (c),R
				{
				unsigned char zero=0;
				switch (i>>3)
				{
					case 0:	r = &regs.b.b; break;
					case 1:	r = &regs.b.c; break;
					case 2:	r = &regs.b.d; break;
					case 3:	r = &regs.b.e; break;
					case 4:	r = &regs.b.h; break;
					case 5:	r = &regs.b.l; break;
					case 6:	r = &zero;//&regs.b.f; break;
					case 7:	r = &regs.b.a; break;
				}
				cycles_used += 12;
				out(regs.w.bc, r);
				}
				break;
			case 2: //sbc hl,RR
				switch (i>>3)
				{
					case 0:
					case 1:	rr = &regs.w.bc; break;
					case 2:
					case 3:	rr = &regs.w.de; break;
					case 4:
					case 5:	rr = &regs.w.hl; break;
					case 6:
					case 7:	rr = &regs.sp; break;
				}
				cycles_used += 15;
				if (((i-2)>>3)&1)
					adc16(&regs.w.hl, rr);
				else
					sbc16(&regs.w.hl, rr);
				break;

			case 3: //ld RR,(i16) or ld (i16),RR
				
				switch (i>>3)
				{
					case 0:
					case 1:
						cycles_used += 20;
						rr = &regs.w.bc;
						break;
					case 2:
					case 3:
						cycles_used += 20;
						rr = &regs.w.de;
						break;
					case 4:
					case 5:
						cycles_used += 16;
						rr = &regs.w.hl;
						break;
					case 6:
					case 7:
						cycles_used += 20;
						rr = &regs.sp;
						break;
				}
				if (((i-3)>>3)&1)
				{
					*rr = peekw(get_imm16());
				}
				else
				{
					pokew(get_imm16(), *rr);
				}
				break;

			case 4: //neg
				cycles_used += 8;
				if (((i-4)>>3) == 0)
					neg(&regs.b.a);
				else
				{
					neg(&regs.b.a);//undocumented
				}
				break;
			case 5: //retX
				cycles_used += 14;
				if (((i-5)>>3) == 0)
					retn();
				else if (((i-5)>>3) == 1)
					reti();
				else
				{
					//undocumented
					if (((i-5)>>3)&1)
						reti();
					else
						retn();
				}
				break;
			case 6: //im N
				cycles_used += 8;
				if (((i-6)>>3) == 0)
					im(0);
				else if (((i-5)>>3) == 2)
					im(1);
				else if (((i-5)>>3) == 3)
					im(2);
				else
					assert(0);
				break;
			case 7: //ld R,R
				switch ((i-7)>>3)
				{
					case 0:
						cycles_used += 9;
						regs.i = regs.b.a;
						break;
					case 1:
						cycles_used += 9;
						setr(regs.b.a);
						break;
					case 2://ld a,i
						cycles_used += 9;
						regs.b.a = regs.i;
						regs.b.f &= FLAGS_CF;
						regs.b.f = regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
						if (!regs.b.a)
							regs.b.f |= FLAGS_ZF;
						if (regs.iff2)
							regs.b.f |= FLAGS_PF;
						break;
					case 3://ld a,r
						cycles_used += 9;
						regs.b.a = getr();
						regs.b.f &= FLAGS_CF;
						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
						if (!regs.b.a)
							regs.b.f |= FLAGS_ZF;
						if (regs.iff2)
							regs.b.f |= FLAGS_PF;
						break;
					case 4:
						//rrd
						{
						unsigned char c;
						unsigned char v;

						cycles_used += 18;
						regs.b.f &= FLAGS_CF;

						c = peek(regs.w.hl);
						v = (c>>4)|(regs.b.a<<4);
						regs.b.a = (regs.b.a&0xf0)|(c&0xf);

						poke(regs.w.hl, v);

						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
						if (!regs.b.a)
							regs.b.f |= FLAGS_ZF;
						if (regs.iff2)
							regs.b.f |= FLAGS_PF;
						}
						break;
					case 5:
						//rld
						{
						unsigned char c;
						unsigned char v;

						cycles_used += 18;
						regs.b.f &= FLAGS_CF;

						c = peek(regs.w.hl);
						v = (c<<4)|(regs.b.a &0xf);
						regs.b.a = (regs.b.a & 0xf0)|(c>>4);

						poke(regs.w.hl, v);

						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
						if (!regs.b.a)
							regs.b.f |= FLAGS_ZF;
						if (regs.iff2)
							regs.b.f |= FLAGS_PF;
						}
						break;
					default:
						//possibly 6==ld i,i   7==ld r,r
						assert(0);
						nop();
				}
		}
	}
	else
	{
		switch (i)
		{
			case 160: cycles_used += 16; ldi(); break;
			case 161: cycles_used += 16; cpi(); break;
			case 162: cycles_used += 16; ini(); break;
			case 163: cycles_used += 16; outi(); break;

			case 168: cycles_used += 16; ldd(); break;
			case 169: cycles_used += 16; cpd(); break;
			case 170: cycles_used += 16; ind(); break;
			case 171: cycles_used += 16; outd(); break;

			case 176: cycles_used += 16; ldi(); if (regs.w.bc) { cycles_used+=5; regs.pc -= 2;} break;
			case 177: cycles_used += 16; cpi(); if ((regs.b.f&(FLAGS_ZF|FLAGS_PF))==FLAGS_PF) { cycles_used+=5; regs.pc -= 2;} break;
			case 178: cycles_used += 16; ini(); if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
			case 179: cycles_used += 16; outi();if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
				    
			case 184: cycles_used += 16; ldd(); if (regs.w.bc) { cycles_used+=5; regs.pc -= 2;} break;
			case 185: cycles_used += 16; cpd(); if ((regs.b.f&(FLAGS_ZF|FLAGS_PF))==FLAGS_PF) { cycles_used+=5; regs.pc -= 2;} break;
			case 186: cycles_used += 16; ind(); if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
			case 187: cycles_used += 16; outd();if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;

			default:
//				assert(0);
				nop();
		}
	}
}

void xor_i8(void)
{
	cycles_used += 7;
	xor(get_imm8());
}

void rst_28h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x28;
} 

void retp(void)
{
	if (!(regs.b.f & FLAGS_SF))
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void pop_af(void)
{
	cycles_used += 10;
	regs.w.af = pop();
}

void jp_pi16(void)
{
	cycles_used += 10;
	if (!(regs.b.f & FLAGS_SF))
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void di(void)
{
	cycles_used += 4;
	regs.iff1=regs.iff2=0;
}

void call_pi16(void)
{
	if (!(regs.b.f & FLAGS_SF))
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc+=2;
	}
}

void push_af(void)
{
	cycles_used += 11;
	push(regs.w.af);
}

void or_i8(void)
{
	cycles_used += 7;
	or(get_imm8());
}

void rst_30h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x30;
} 

void retm(void)
{
	if (regs.b.f & FLAGS_SF)
	{
		cycles_used += 11;
		regs.pc = pop();
	}
	else
	{
		cycles_used += 5;
	}
}

void ld_sphl(void)
{
	cycles_used += 6;
	regs.sp = regs.w.hl;
}

void jp_mi16(void)
{
	cycles_used += 10;
	if (regs.b.f & FLAGS_SF)
		regs.pc = get_imm16();
	else
		regs.pc += 2;
}

void ei(void)
{
	cycles_used += 4;
	regs.iff1=regs.iff2=1;
	machine.last_was_ei = 1;
}

void call_mi16(void)
{
	if (regs.b.f & FLAGS_SF)
	{
		unsigned short t;
		cycles_used += 17;
		t = get_imm16();
		push(regs.pc);
		regs.pc = t;
	}
	else
	{
		cycles_used += 10;
		regs.pc+=2;
	}
}

//0xFD

void cp_i8(void)
{
	cycles_used += 7;
	cp(get_imm8());
}

void rst_38h(void)
{
	cycles_used += 11;
	push(regs.pc);
	regs.pc = 0x38;
} 

//---------------------------------------------------------------------------------------
// IX/IY (0xDD 0xCB, 0xFD 0xCB)
//---------------------------------------------------------------------------------------

typedef signed char offset_type;

void add_ixbc(void)
{
	cycles_used += 15;
	add16(&regs.ix[ix_iy].i, regs.w.bc);
}

void add_ixde(void)
{
	cycles_used += 15;
	add16(&regs.ix[ix_iy].i, regs.w.de);
}

void ld_ixi16(void)
{
	cycles_used += 14;
	regs.ix[ix_iy].i = get_imm16();
}

void ld_i16ix(void)
{
	cycles_used += 20;
	pokew(get_imm16(), regs.ix[ix_iy].i);
}

void inc_ix(void)
{
	cycles_used += 10;
	regs.ix[ix_iy].i++;
}

void inc_ixh(void)
{
	cycles_used += 8;
	inc8(&regs.ix[ix_iy].b.h);
}

void dec_ixh(void)
{
	cycles_used += 8;
	dec8(&regs.ix[ix_iy].b.h);
}

void ld_ixhi8(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = get_imm8();
}

void add_ixix(void)
{
	cycles_used += 15;
	add16(&regs.ix[ix_iy].i, regs.ix[ix_iy].i);
}

void ld_ixci16(void)
{
	cycles_used += 20;
	regs.ix[ix_iy].i = peekw(get_imm16());
}

void dec_ix(void)
{
	cycles_used += 10;
	regs.ix[ix_iy].i--;
}

void inc_ixl(void)
{
	cycles_used += 8;
	inc8(&regs.ix[ix_iy].b.h);
}

void dec_ixl(void)
{
	cycles_used += 8;
	dec8(&regs.ix[ix_iy].b.h);
}

void ld_ixli8(void)
{
	cycles_used += 11;
	regs.ix[ix_iy].b.l = get_imm8();
}

void inc_cix(void)
{
	cycles_used += 23;
	inc8(peeka(regs.ix[ix_iy].i + (offset_type)get_imm8()));
}

void dec_cix(void)
{
	cycles_used += 23;
	dec8(peeka(regs.ix[ix_iy].i + (offset_type)get_imm8()));
}

void ld_ixi8(void)
{
	offset_type o;
	cycles_used += 19;
	o = get_imm8();
	poke(regs.ix[ix_iy].i + o, get_imm8());
}

void add_ixsp(void)
{
	cycles_used += 15;
	add16(&regs.ix[ix_iy].i, regs.sp);
}

void ld_bixh(void)
{
	cycles_used += 8;
	regs.b.b = regs.ix[ix_iy].b.h;
}
void ld_bixl(void)
{
	cycles_used += 8;
	regs.b.b = regs.ix[ix_iy].b.l;
}
void ld_bix(void)
{
	cycles_used += 19;
	regs.b.b = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}

void ld_cixh(void)
{
	cycles_used += 8;
	regs.b.c = regs.ix[ix_iy].b.h;
}
void ld_cixl(void)
{
	cycles_used += 8;
	regs.b.c = regs.ix[ix_iy].b.l;
}
void ld_cix(void)
{
	cycles_used += 19;
	regs.b.c = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}

void ld_dixh(void)
{
	cycles_used += 8;
	regs.b.d = regs.ix[ix_iy].b.h;
}
void ld_dixl(void)
{
	cycles_used += 8;
	regs.b.d = regs.ix[ix_iy].b.l;
}
void ld_dix(void)
{
	cycles_used += 19;
	regs.b.d = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}

void ld_eixh(void)
{
	cycles_used += 8;
	regs.b.e = regs.ix[ix_iy].b.h;
}
void ld_eixl(void)
{
	cycles_used += 8;
	regs.b.e = regs.ix[ix_iy].b.l;
}
void ld_eix(void)
{
	cycles_used += 19;
	regs.b.e = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}

void ld_ixhb(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.b.b;
}       
void ld_ixhc(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.b.c;
}       
void ld_ixhd(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.b.d;
}       
void ld_ixhe(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.b.e;
}       
void ld_ixhixh(void)
{
	cycles_used += 8;
}       
void ld_ixhixl(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.ix[ix_iy].b.l;
}       
void ld_hix(void)
{
	cycles_used += 19;
	regs.b.h = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}
void ld_ixha(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.h = regs.b.a;
}       

void ld_ixlb(void)
{
	cycles_used += 9;
	regs.ix[ix_iy].b.l = regs.b.b;
}       
void ld_ixlc(void)
{
	cycles_used += 9;
	regs.ix[ix_iy].b.l = regs.b.c;
}       
void ld_ixld(void)
{
	cycles_used += 9;
	regs.ix[ix_iy].b.l = regs.b.d;
}       
void ld_ixle(void)
{
	cycles_used += 9;
	regs.ix[ix_iy].b.l = regs.b.e;
}       
void ld_ixlixh(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.l = regs.ix[ix_iy].b.h;
}       
void ld_ixlixl(void)
{
	cycles_used += 8;
}       
void ld_lix(void)
{
	cycles_used += 19;
	regs.b.l = peek(regs.ix[ix_iy].i+ (offset_type)get_imm8());
}
void ld_ixla(void)
{
	cycles_used += 8;
	regs.ix[ix_iy].b.l = regs.b.a;
}       

void ld_ixb(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.b);
}    
void ld_ixc(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.c);
}    
void ld_ixd(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.d);
}    
void ld_ixe(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.e);
}    
void ld_ixh(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.h);
}    
void ld_ixl(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.l);
}    
void ld_ixa(void)
{
	cycles_used += 19;
	poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.a);
}

void ld_aixh(void)
{
	cycles_used += 8;
	regs.b.a = regs.ix[ix_iy].b.h;
}
void ld_aixl(void)
{
	cycles_used += 8;
	regs.b.a = regs.ix[ix_iy].b.l;
}
void ld_aix(void)
{
	cycles_used += 19;
	regs.b.a = peek(regs.ix[ix_iy].i + (offset_type)get_imm8());
}

void add_ix(void)
{
	cycles_used += 19;
	add(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void add_ixl(void)
{
	cycles_used += 8;
	add(regs.ix[ix_iy].b.l);
}
void add_ixh(void)
{
	cycles_used += 8;
	add(regs.ix[ix_iy].b.h);
}

void adc_ix(void)
{
	cycles_used += 19;
	adc(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void adc_ixl(void)
{
	cycles_used += 8;
	adc(regs.ix[ix_iy].b.l);
}
void adc_ixh(void)
{
	cycles_used += 8;
	adc(regs.ix[ix_iy].b.h);
}

void sub_ix(void)
{
	cycles_used += 19;
	sub(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void sub_ixl(void)
{
	cycles_used += 8;
	sub(regs.ix[ix_iy].b.l);
}
void sub_ixh(void)
{
	cycles_used += 8;
	sub(regs.ix[ix_iy].b.h);
}

void sbc_ix(void)
{
	cycles_used += 19;
	sbc(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void sbc_ixl(void)
{
	cycles_used += 8;
	sbc(regs.ix[ix_iy].b.l);
}
void sbc_ixh(void)
{
	cycles_used += 8;
	sbc(regs.ix[ix_iy].b.h);
}

void and_ix(void)
{
	cycles_used += 19;
	and(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void and_ixl(void)
{
	cycles_used += 8;
	and(regs.ix[ix_iy].b.l);
}
void and_ixh(void)
{
	cycles_used += 8;
	and(regs.ix[ix_iy].b.h);
}

void xor_ix(void)
{
	cycles_used += 19;
	xor(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void xor_ixl(void)
{
	cycles_used += 8;
	xor(regs.ix[ix_iy].b.l);
}
void xor_ixh(void)
{
	cycles_used += 8;
	xor(regs.ix[ix_iy].b.h);
}

void or_ix(void)
{
	cycles_used += 19;
	or(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void or_ixl(void)
{
	cycles_used += 8;
	or(regs.ix[ix_iy].b.l);
}
void or_ixh(void)
{
	cycles_used += 8;
	or(regs.ix[ix_iy].b.h);
}

void cp_ix(void)
{
	cycles_used += 19;
	cp(peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));
}
void cp_ixl(void)
{
	cycles_used += 8;
	cp(regs.ix[ix_iy].b.l);
}
void cp_ixh(void)
{
	cycles_used += 8;
	cp(regs.ix[ix_iy].b.h);
}


void pop_ix(void)
{
	cycles_used += 14;
	regs.ix[ix_iy].i = pop();
}

void ex_ixsp(void)
{
	unsigned short hl;
	cycles_used += 23;
	hl = regs.ix[ix_iy].i;
	regs.ix[ix_iy].i = peekw(regs.sp);
	pokew(regs.sp, hl);
}

void push_ix(void)
{
	cycles_used += 15;
	push(regs.ix[ix_iy].i);
}

void ld_pcix(void)//aka jp (ix)
{
	cycles_used += 8;
	regs.pc = regs.ix[ix_iy].i;
}

void ex_deix(void)
{
	unsigned short t;
	cycles_used += 8;//guessed
	t = regs.w.de;
	regs.w.de = regs.ix[ix_iy].i;
	regs.ix[ix_iy].i=t;
}

void ld_spix(void)
{
	cycles_used += 10;
	regs.sp = regs.ix[ix_iy].i;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

void pfx_fd(void);
void pfx_dd(void);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

#include "ins.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

void pfx_dd(void)
{
	unsigned char i;

	i = get_imm8();
	if (i != 0xcb)
	{
		incr();
		//IX
		ix_iy = R_IX;
		do_stats(CS_DD, i);
		ixiyjump_tab[i]();
	}
	else
	{
		//r gets incremented in pfx_cb
		ix_iy=R_CBIX;
		pfx_cb();
		ix_iy=R_IX;
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

void pfx_fd(void)
{
	unsigned char i;
	i = get_imm8();
	if (i != 0xcb)
	{
		incr();
		//IY
		ix_iy = R_IY;
		do_stats(CS_FD, i);
		ixiyjump_tab[i]();
	}
	else
	{
		//r gets incremented in pfx_cb
		ix_iy=R_CBIY;
		pfx_cb();
		ix_iy=R_IX;
	}
	
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void kill_machine(void)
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
	machine.tape_playing = 0;
	machine.last_was_ei = 0;
	machine.rate_multiplier=0;

	switch (machine.machine_id)
	{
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
	}
	emulate_reset();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void init_machine(int machine_id)
{
	FILE *f;
	int x;

	kill_machine();

	machine.machine_id = machine_id;

	switch (machine_id)
	{
		case SPEC_16K:
			for (x = 0; x < 1; x++)
			{
				machine.rambanks[x].memory = calloc(1,0x4000);
				machine.rambanks[x].flags = (x==0)?BF_CONTENDED:0;
			}
			for (x = 1; x < 8; x++)
				machine.rambanks[x].memory = NULL;

			machine.rombanks[0].memory = calloc(1,0x4000);
			machine.rombanks[0].flags = BF_READONLY;
			f = fopen(rom_names[0], "rb");
			assert(f);
			fread(machine.rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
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

		case SPEC_48K:
			for (x = 0; x < 3; x++)
			{
				machine.rambanks[x].memory = calloc(1,0x4000);
				machine.rambanks[x].flags = (x==0)?BF_CONTENDED:0;
			}
			for (x = 3; x < 8; x++)
				machine.rambanks[x].memory = NULL;

			machine.rombanks[0].memory = calloc(1,0x4000);
			machine.rombanks[0].flags = BF_READONLY;
			f = fopen(rom_names[0], "rb");
			assert(f);
			fread(machine.rombanks[0].memory, 0x4000, 1, f);
			fclose(f);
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
				machine.rambanks[x].memory = calloc(1,0x4000);
				machine.rambanks[x].flags = (x>=4)?BF_CONTENDED:0;
			}

			f = fopen(rom_names[1], "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				machine.rombanks[x].memory = calloc(1,0x4000);
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
				machine.rombanks[x].flags = BF_READONLY;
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
				machine.rambanks[x].memory = calloc(1,0x4000);
				machine.rambanks[x].flags = (x>=4)?BF_CONTENDED:0;
			}

			f = fopen(rom_names[2], "rb");
			assert(f);
			for (x = 0; x < 2; x++)
			{
				machine.rombanks[x].memory = calloc(1,0x4000);
				machine.rombanks[x].flags = BF_READONLY;
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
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
				machine.rambanks[x].memory = calloc(1,0x4000);
				machine.rambanks[x].flags = (x>=4)?BF_CONTENDED:0;
			}

			f = fopen(rom_names[3], "rb");
			assert(f);
			for (x = 0; x < 4; x++)
			{
				machine.rombanks[x].memory = calloc(1,0x4000);
				machine.rombanks[x].flags = BF_READONLY;
				fread(machine.rombanks[x].memory, 0x4000, 1, f);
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

	machine.interrupt_timer = 0;
	machine.cycle = 0;

	reset_machine();

}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void load_ram(unsigned char *code)
{
	int x;

	for (x = 0x4000; x < 0x10000; x++)
		poke(x, code[x]);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_ram(unsigned short dest, unsigned char *src, unsigned int length)
{
	unsigned int x;
	for (x = 0; x < length; x++)
		poke_fast(dest++, *src++);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void emulate_reset(void)
{
	memset(&regs, 0, sizeof(REG_PACK));
	regs.sp--;
	regs.r=0x80;
	machine.cycle=0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short emulate_start_game(START_REGS *start_regs)
{
//	init_parity();

	regs.i = start_regs->I;
	regs.exregs.hl = start_regs->HL_alt;
	regs.exregs.de = start_regs->DE_alt;
	regs.exregs.bc = start_regs->BC_alt;
	regs.exregs.af = start_regs->AF_alt;

	regs.w.hl = start_regs->HL;
	regs.w.de = start_regs->DE;
	regs.w.bc = start_regs->BC;
	regs.w.af = start_regs->AF;

	regs.ix[R_IX].i = start_regs->IX;
	regs.ix[R_IY].i = start_regs->IY;

	setr(start_regs->R);

	regs.sp = start_regs->SP;

	regs.im = start_regs->interrupt_mode;

	regs.iff1 = start_regs->interrupt&1;
	regs.iff2 = (start_regs->interrupt>>1)&1;

	machine.border = start_regs->border_colour;

//	retn();
	regs.pc = start_regs->PC;

	machine.cycle = 0;

return regs.pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short emulate_next(void)
{
	unsigned char i;
	int scanline;

	incr();

	cycles_used = 0;

	pc_trace(regs.pc);
	i = get_imm8();

	do_stats(CS_NORMAL, i);

	jump_tab[i]();

	//sample the border colour every scanline
	scanline = (machine.cycle % machine.frame_length) / machine.line_length;
	borders[scanline] = machine.border;

	//sample the ear bit every 3500000/11025
	machine.ear_timer -= cycles_used*machine.rate_multiplier;
	if (machine.ear_timer < 0)
	{
		add_click(machine.ear);
		machine.ear_timer = machine.ear_cycle;
	}
	if (machine.tape_playing)
		retrieve_tape_bits(cycles_used);

	//3.5MHz = 70000 cycles per 1/50th (ish)
	machine.interrupt_timer -= cycles_used;
	if (machine.interrupt_timer < 0 && !machine.last_was_ei)
	{
		if (peek_fast(regs.pc)==118)//halt
			regs.pc++;
		interrupt();
		convert_screen(borders, machine.membank[1]->memory, NULL, (machine.cycle>>6)&1);
		machine.interrupt_timer = machine.frame_length;
	}
	machine.last_was_ei = 0;

	machine.cycle += cycles_used;
return regs.pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void update_screen(void)
{
	convert_screen(borders, machine.membank[1]->memory, NULL, (machine.cycle>>6)&1);
}


//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void emulate_init(void)
{
	init_parity();
	emulate_reset();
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
REG_PACK *get_regs(void)
{
return &regs;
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
	//chuck some random bits out the tape (ear/mic port)
//	return (unsigned char)(0xff&~(rand(void)&((1<<5)|(1<<6))));
//	return (unsigned char)(0xff&~(get_next_bit(machine.cycle)<<6));
	int bit = get_next_bit(cycles_used);
	machine.ear = bit;
	machine.mic = bit;
//	return (unsigned char)(0xff&~((bit<<6)|(bit<<5)));
	return (unsigned char)(0xff&~(bit<<6));
}
