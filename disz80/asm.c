//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <string.h>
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

static void  nop(DECODER *dec, STATUS *status){}
static void ld(DECODER *dec, STATUS *status){}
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
static void cpl(DECODER *dec, STATUS *status){}
static void scf(DECODER *dec, STATUS *status){}
static void ccf(DECODER *dec, STATUS *status){}
static void halt(DECODER *dec, STATUS *status){}
static void add(DECODER *dec, STATUS *status){}
static void adc(DECODER *dec, STATUS *status){}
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
static void di(DECODER *dec, STATUS *status){}
static void ei(DECODER *dec, STATUS *status){}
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
static void neg(DECODER *dec, STATUS *status){}
static void reti(DECODER *dec, STATUS *status){}
static void retn(DECODER *dec, STATUS *status){}
static void im(DECODER *dec, STATUS *status){}
static void ldi(DECODER *dec, STATUS *status){}
static void cpi(DECODER *dec, STATUS *status){}
static void ini(DECODER *dec, STATUS *status){}
static void outi(DECODER *dec, STATUS *status){}
static void ldd(DECODER *dec, STATUS *status){}
static void cpd(DECODER *dec, STATUS *status){}
static void ind(DECODER *dec, STATUS *status){}
static void outd(DECODER *dec, STATUS *status){}
static void ldir(DECODER *dec, STATUS *status){}
static void cpir(DECODER *dec, STATUS *status){}
static void inir(DECODER *dec, STATUS *status){}
static void otir(DECODER *dec, STATUS *status){}
static void lddr(DECODER *dec, STATUS *status){}
static void cpdr(DECODER *dec, STATUS *status){}
static void indr(DECODER *dec, STATUS *status){}
static void otdr(DECODER *dec, STATUS *status){}

typedef struct
{
	int error;
	int position;
	unsigned char asm[4];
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

	const char *sep = " ,;\t";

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
	}
	return 0;
}

void test_asm(void)
{
	asm("\tld a,(hl)");
	asm("ld a,(hl)");
	asm("ld a,(hl);this is a comment");
}
