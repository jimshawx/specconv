//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <assert.h>

#include "logger.h"

typedef 	union
{
	char *bits[4];
	struct
	{
		char *ins;
		union
		{
			struct
			{
				char *dst;
				char *src;
				char *extra;
			};
			struct
			{
				char *cond;
				char *target;
			};
		};
	};
} DECODER;

static char is_A(char *reg)
{
	return reg[0] == 'a' && reg[1] == '\0';
}

static unsigned char R8(char *reg)
{
	if (reg[0] == 'b') return 0;
	if (reg[0] == 'c') return 1;
	if (reg[0] == 'd') return 2;
	if (reg[0] == 'e') return 3;
	if (reg[0] == 'h') return 4;
	if (reg[0] == 'l') return 5;
	if (reg[0] == 'a') return 7;

	if (reg[0] == 'i' && reg[1] == 'x' && reg[2] == 'h') return 4;
	if (reg[0] == 'i' && reg[1] == 'x' && reg[2] == 'l') return 5;

	if (reg[0] == 'i' && reg[1] == 'y' && reg[2] == 'h') return 4;
	if (reg[0] == 'i' && reg[1] == 'y' && reg[2] == 'l') return 5;

	assert(0);
}

static char is_R(char *reg)
{
	return reg[0] == 'r' && reg[1] == '\0';
}

static char is_I(char *reg)
{
	return reg[0] == 'i' && reg[1] == '\0';
}

static char is_R8(char *reg)
{
	return reg[0] >= 'a' && reg[0] <= 'l' && reg[1] == '\0';
}

static char is_iXL(char *reg)
{
	return (reg[0] == 'i' && reg[1] == 'x' && reg[2] == 'l' && reg[3] == '\0');
}

static char is_iYL(char *reg)
{
	return (reg[0] == 'i' && reg[1] == 'y' && reg[2] == 'l' && reg[3] == '\0');
}

static char is_R16(char *reg)
{
	return  (reg[0] == 'b' && reg[1] == 'c' && reg[2] == '\0') ||
			(reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0') ||
			(reg[0] == 'h' && reg[1] == 'l' && reg[2] == '\0') ||
			(reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0');
}

static unsigned char R16(char *reg)
{
	if (reg[0] == 'b' && reg[1] == 'c') return 0;
	if (reg[0] == 'd' && reg[1] == 'e') return 1;
	if (reg[0] == 'h' && reg[1] == 'l') return 2;
	if (reg[0] == 's' && reg[1] == 'p') return 3;
	assert(0);
}

static char is_HL(char *reg)
{
	return reg[0] == 'h' && reg[1] == 'l' && reg[2] == '\0';
}

static char is_SP(char *reg)
{
	return reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0';
}

static char is_IX(char *reg)
{
	return reg[0] == 'i' && reg[1] == 'x' && reg[2] == '\0';
}

static char is_IY(char *reg)
{
	return reg[0] == 'i' && reg[1] == 'y' && reg[2] == '\0';
}

static char is_imm8(char *mem)
{
	return isxdigit(mem[0]) && isxdigit(mem[1]) && mem[2] == 'h' && mem[3] == '\0';
}

static unsigned char imm8(char *mem)
{
	return (unsigned char)strtoul(mem, NULL, 16);
}

static char is_imm16(char *mem)
{
	return isxdigit(mem[0]) && isxdigit(mem[1]) && isxdigit(mem[2]) && isxdigit(mem[3]) && mem[4] == 'h' && mem[5] == '\0';
}

static unsigned char imm16(char *mem)
{
	return (unsigned char)strtoul(mem, NULL, 16);
}

static char is_refHL(char *ref)
{
	return strcmp(ref, "(hl)") == 0;
}

static char is_refBC(char *ref)
{
	return strcmp(ref, "(bc)") == 0;
}

static char is_refDE(char *ref)
{
	return strcmp(ref, "(de)") == 0;
}



#define EMIT(x) status->asm[status->n_bytes++] = x
#define EMIT16(x) { unsigned short t = x; EMIT(t&0xff); EMIT(t>>8); }

static void nop(DECODER *dec, STATUS *status) { EMIT(0x00); }
static void ld(DECODER *dec, STATUS *status){

	// 8-Bit Load Group
	if (is_R8(dec->dst) && is_R8(dec->src))
	{
		EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && is_IXL(dec->src))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && is_IYL(dec->src))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_IXL(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_IYL(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if (is_IXL(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0xDD); EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if (is_IYL(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0xFD); EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if (is_R8(dec->dst) && is_refHL(dec->src))
	{
		EMIT(0x46 + (R8(dec->dst) << 3));
	}
	//ld r,(ix+d)
	//ld r,(iy+d)
	else if (is_refHL(dec->dst) && is_R8(dec->src))
	{
		EMIT(0x70 + (R8(dec->dst) << 3));
	}
	//ld (ix+d),r
	//ld (iy+d),r
	else if (is_refHL(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0x36); EMIT(imm8(dec->src));
	}
	//ld (ix+d),n
	//ld (iy+d),n
	else if (is_A(dec->dst) && is_refBC(dec->src))
	{
		EMIT(0x0A);
	}
	else if (is_A(dec->dst) && is_refDE(dec->src))
	{
		EMIT(0x1A);
	}
	else if (is_A(dec->dst) && is_imm16(dec->src))
	{
		EMIT(0x3A); EMIT16(imm16(dec->src));
	}
	else if (is_refBC(dec->dst) && is_A(dec->src))
	{
		EMIT(0x02);
	}
	else if (is_refDE(dec->dst) && is_A(dec->src))
	{
		EMIT(0x12);
	}
	else if (is_imm16(dec->dst) && is_A(dec->src))
	{
		EMIT(0x32); EMIT16(imm16(dec->dst));
	}
	else if (is_A(dec->dst) && is_I(dec->src))
	{
		EMIT(0xED); EMIT(0x57);
	}
	else if (is_A(dec->dst) && is_R(dec->src))
	{
		EMIT(0xED); EMIT(0x5F);
	}
	else if (is_I(dec->dst) && is_A(dec->src))
	{
		EMIT(0xED); EMIT(0x47);
	}
	else if (is_R(dec->dst) && is_A(dec->src))
	{
		EMIT(0xED); EMIT(0x4F);
	}

	// 16-Bit Load Group
	else if (is_R16(dec->dst) && is_imm16(dec->src))
	{

	}
	else if (is_IX(dec->dst) && is_imm16(dec->src))
	{

	}
	else if (is_IY(dec->dst) && is_imm16(dec->src))
	{

	}
	//ld hl,(nn)
	//ld bc/de/sp,(nn)
	//ld ix,(nn)
	//ld iy,(nn)

	//ld (nn),hl
	//ld (nn),bc/de/sp
	//ld (nn),ix
	//ld (nn),iy
	else if (is_SP(dec->dst) && is_HL(dec->src))
	{
		EMIT(0xF9);
	}
	else if (is_SP(dec->dst) && is_IX(dec->src))
	{
		EMIT(0xDD); EMIT(0xF9);
	}
	else if (is_SP(dec->dst) && is_IY(dec->src))
	{
		EMIT(0xFD);  EMIT(0xF9);
	}
}

static void inc(DECODER *dec, STATUS *status){}
static void dec(DECODER *dec, STATUS *status){}
static void rlca(DECODER *dec, STATUS *status){}
static void ex(DECODER *dec, STATUS *status){}
static void rrca(DECODER *dec, STATUS *status){}
static void djnz(DECODER *dec, STATUS *status){}
static void rla(DECODER *dec, STATUS *status){}
static void rra(DECODER *dec, STATUS *status){}
static void jr(DECODER *dec, STATUS *status){}
static void daa(DECODER *dec, STATUS *status){}
static void cpl(DECODER *dec, STATUS *status) { EMIT(0x2F); }
static void scf(DECODER *dec, STATUS *status) { EMIT(0x37); }
static void ccf(DECODER *dec, STATUS *status) { EMIT(0x3F); }
static void halt(DECODER *dec, STATUS *status) { EMIT(0x76); }

static void add(DECODER *dec, STATUS *status){}
static void adc(DECODER *dec, STATUS *status)
{
	if (is_R8(dec->dst))
	{

	}
	else if (is_refHL(dec->dst))
	{

	}
	else if (is_iXL(dec->dst))
	{

	}
	else if (is_iYL(dec->dst))
	{

	}
	else if (is_IX(dec->dst))
	{

	}
	else if (is_IY(dec->dst))
	{

	}
	else if (is_imm8(dec->dst))
	{

	}
	else if (is_HL(dec->dst) && is_R16(dec->src))
	{

	}
}
static void sub(DECODER *dec, STATUS *status){}
static void sbc(DECODER *dec, STATUS *status){}
static void xor(DECODER *dec, STATUS *status){}
static void or(DECODER *dec, STATUS *status){}
static void cp(DECODER *dec, STATUS *status){}

static void ret(DECODER *dec, STATUS *status){}
static void pop(DECODER *dec, STATUS *status){}
static void jp(DECODER *dec, STATUS *status){}
static void call(DECODER *dec, STATUS *status){}
static void push(DECODER *dec, STATUS *status){}
static void rst(DECODER *dec, STATUS *status){}
static void in(DECODER *dec, STATUS *status){}
static void out(DECODER *dec, STATUS *status){}
static void di(DECODER *dec, STATUS *status) { EMIT(0xF3); }
static void ei(DECODER *dec, STATUS *status) { EMIT(0xFB); }
static void rlc(DECODER *dec, STATUS *status){}
static void rrc(DECODER *dec, STATUS *status){}
static void rl(DECODER *dec, STATUS *status){}
static void rr(DECODER *dec, STATUS *status){}
static void sla(DECODER *dec, STATUS *status){}
static void sra(DECODER *dec, STATUS *status){}
static void sll(DECODER *dec, STATUS *status){}
static void srl(DECODER *dec, STATUS *status){}
static void bit(DECODER *dec, STATUS *status){}
static void res(DECODER *dec, STATUS *status){}
static void set(DECODER *dec, STATUS *status){}
static void neg(DECODER *dec, STATUS *status) { EMIT(0xED); EMIT(0x44); }
static void reti(DECODER *dec, STATUS *status) { EMIT(0xED); EMIT(0x4D); }
static void retn(DECODER *dec, STATUS *status) { EMIT(0xED); EMIT(0x45); }
static void im(DECODER *dec, STATUS *status){}
static void ldi(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xA0); }
static void cpi(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xA1); }
static void ini(DECODER *dec, STATUS *status) { EMIT(0xED); EMIT(0xA2); }
static void outi(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xA3); }
static void ldd(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xA8); }
static void cpd(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xA9); }
static void ind(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xAA); }
static void outd(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xAB); }
static void ldir(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB0); }
static void cpir(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB1); }
static void inir(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB2); }
static void otir(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB3); }
static void lddr(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB8); }
static void cpdr(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xB9); }
static void indr(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xBA); }
static void otdr(DECODER *dec, STATUS *status){ EMIT(0xED); EMIT(0xBB); }

typedef struct
{
	int error;
	int position;

	unsigned char asm[4];
	int n_bytes;

	int fixup;
	char fixupname[100];
} STATUS;

typedef struct
{
	const char *op;
	void (*fn)(DECODER *, STATUS *);
} PARSER;

static const PARSER parsers[] =
{
	{"nop",nop},
	{"ld",ld},
	{"inc",inc},
	{"dec",dec},
	{"rlca",rlca},
	{"ex",ex},
	{"rrca",rrca},
	{"djnz",djnz},
	{"rla",rla},
	{"rra",rra},
	{"jr",jr},
	{"daa",daa},
	{"cpl",cpl},
	{"scf",scf},
	{"ccf",ccf},
	{"halt", halt},
	{"add",add},
	{"adc",adc},
	{"sub",sub},
	{"sbc",sbc},
	{"xor", xor},
	{"or", or },
	{"cp",cp},
	{"ret",ret},
	{"pop",pop},
	{"jp",jp},
	{"call",call},
	{"push",push },
	{"rst",rst},
	{"in",in},
	{"out",out},
	{"di",di},
	{"ei",ei},
	{"rlc",rlc},
	{"rrc",rrc},
	{"rl",rl},
	{"rr",rr},
	{"sla",sla},
	{"sra",sra},
	{"sll",sll},
	{"srl",srl},
	{"bit",bit},
	{"res",res},
	{"set",set},
	{"neg",neg},
	{"reti",reti},
	{"retn",retn},
	{"im",im},
	{"ldi",ldi},
	{"cpi",cpi},
	{"ini",ini},
	{"outi",outi},
	{"ldd",ldd},
	{"cpd",cpd},
	{"ind",ind},
	{"outd",outd},
	{"ldir",ldir},
	{"cpir",cpir},
	{"inir",inir},
	{"otir",otir},
	{"lddr",lddr},
	{"cpdr",cpdr},
	{"indr",indr},
	{"otdr",otdr},
	{NULL,NULL}
};

static void asm(char *ins)
{
	char tmp[100];
	char *ctx=NULL;
	strcpy_s(tmp, 100, ins);
	char *c = strchr(tmp, ';');
	if (c) *c = '\0';

	DECODER decode;

	const char *sep = " ,;\t\r\n";

	char *bits = strtok_s(tmp, sep, &ctx);

	int bitidx = 0;
	elog("input: %s\n", ins);
	while (bits != NULL && bitidx < 4)
	{
		decode.bits[bitidx++] = bits;

		elog("%s\n", bits);
		bits = strtok_s(NULL,sep, &ctx);
	}
	elog("\n\n");

	STATUS status = { 0 };
	PARSER *p = parsers;
	while (p->fn != NULL)
	{
		if (strcmp(p->op, decode.ins) == 0)
		{
			p->fn(&decode, &status);
			break;
		}
	}
	if (p->fn == NULL)
	{
		elog("error, unknown op %s\n", ins);
		return 1;
	}
	else if (status.error)
	{
		elog("error % %d\n", status.error, status.position);
		return 1;
	}
	else
	{
		for (int i = 0; i < status.n_bytes; i++)
			elog("%02X ", status.asm[i]);
		elog("\n");
	}
	return 0;
}

void test_asm(void)
{
	asm("\tld a,(hl)");
	asm("ld a,(hl)");
	asm("ld a,(hl);this is a comment");
}
