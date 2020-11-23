//--------------------------------------------------------------------------------------
// (C) Copyright 2004 James Shaw. All Rights Reserved.
//--------------------------------------------------------------------------------------
#include <Windows.h>

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <assert.h>

#include "dbgmem.h"
#include "logger.h"
#include "machine.h"
#include "dasm.h"
#include "daos.h"
#include "trace.h"
#include "coverage.h"
#include "labels.h"
#include "gfxview.h"
#include "basic.h"
#include "disview.h"

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
/*
char header[]=
{
	"//--------------------------------------------------------------------------------------\n"
	"// Auto-generated output from z80toC\n"
	"//--------------------------------------------------------------------------------------\n"
	"\n"
	"#include <windows.h>\n"
	"#include <assert.h>\n"
	"\n"
	"#include \"%s.h\"\n"
	"\n"
	"enum\n"
	"{\n"
	"\tFLAGS_CF=1,\n"
	"\tFLAGS_NF=2,\n"
	"\tFLAGS_PF=4,\n"
	"\tFLAGS_XF=8,\n"
	"\tFLAGS_HF=16,\n"
	"\tFLAGS_YF=32,\n"
	"\tFLAGS_ZF=64,\n"
	"\tFLAGS_SF=128,\n"
	"};\n"
	"\n"
	"\n"
	"unsigned char memory[65536];\n"
	"int z80_stack[2048];\n"
	"int *sp = z80_stack;\n"
	"\n"
	"#pragma pack(push,1)\n"
	"\n"
	"typedef struct\n"
	"{\n"
	"\tunion\n"
	"\t{\n"
	"\t\tunsigned char\tf,a,c,b,e,d,l,h;\n"
	"\t\tunsigned short\taf,bc,de,hl;\n"
	"\t};\n"
	"\tunsigned short sp;\n"
	"\tunsigned char i, r;\n"
	"} REG_PACK;\n"
	"\n"
	"typedef union\n"
	"{\n"
	"\tunsigned char ixl, ixh, iyl, iyh;\n"
	"\tunsigned short ix, iy;\n"
	"} IXIY_PACK;\n"
	"\n"
	"#pragma pack(pop)\n"
	"\n"
	"REG_PACK regs;\n"
	"REG_PACK exregs;\n"
	"IXIY_PACK ixiyregs;\n"
	"\n"
	"int main(void)\n"
	"{\n"
	"return 0;\n"
	"}\n"
	"\n"
	"void rol(unsigned char *a)\n"
	"{\n"
	"\tunsigned char b;\n"
	"\tb = *a&0x80;\n"
	"\t*a<<=1;\n"
	"\t*a |= b>>7;\n"
	"return;\n"
	"}\n"
	"\n"
	"void ror(unsigned char *a)\n"
	"{\n"
	"\tunsigned char b;\n"
	"\tb = *a&1;\n"
	"\t*a>>=1;\n"
	"\t*a |= b<<7;\n"
	"return;\n"
	"}\n"
	"\n"
	"void rolc(unsigned char *a)\n"
	"{\n"
	"\tunsigned char b;\n"
	"\tb = *a&0x80;\n"
	"\t*a<<=1;\n"
	"\t*a |= b>>7;\n"
	"\tif (b)\n"
	"\t\tregs.f |= FLAGS_CF;\n"
	"\telse\n"
	"\t\tregs.f &= ~FLAGS_CF;\n"
	"return;\n"
	"}\n"
	"\n"
	"void rorc(unsigned char *a)\n"
	"{\n"
	"\tunsigned char b;\n"
	"\tb = *a&1;\n"
	"\t*a>>=1;\n"
	"\t*a |= b<<7;\n"
	"\tif (b)\n"
	"\t\tregs.f |= FLAGS_CF;\n"
	"\telse\n"
	"\t\tregs.f &= ~FLAGS_CF;\n"
	"return;\n"
	"}\n"
	"\n"
	"void exx()\n"
	"{\n"
	"\tREG_PACK tmp;\n"
	"\ttmp = regs;\n"
	"\tregs = exregs;\n"
	"\texregs = tmp;\n"
	"return;\n"
	"}\n"
	"\n"
	"void push(int a)\n"
	"{\n"
	"\t*sp++ = a;\n"
	"return;\n"
	"}\n"
	"\n"
	"int pop()\n"
	"{\n"
	"return *--sp;\n"
	"}\n"
	"\n"
	"void get_flags()\n"
	"{\n"
	"\t__asm\n"
	"\t{\n"
	"\t\tlahf\n"
	"\t\tmov [regs.f],ah\n"
	"\t};\n"
	"return;\n"
	"}\n"
	"\n"
	"void set_flags(int v, int c)\n"
	"{\n"
	"\t__asm\n"
	"\t{\n"
	"\t\tmov	eax,v\n"
	"\t\tmov	ebx,c\n"
	"\t\tcmp	eax,ebx\n"
	"\t\tlahf\n"
	"\t\tmov [regs.f],ah\n"
	"\t};\n"
	"return;\n"
	"}\n"
	"\n"
};
*/

void preamble(FILE *f)
{
	fputs(
		"\
#include <windows.h>\n\
#include <process.h>\n\
\n\
static unsigned char memory[65536];\n\
static unsigned short *memoryw = (unsigned short *)memory;\n\
static unsigned short bc,de,hl,sp,ix,iy;\n\
static unsigned char a,f;\n\
static unsigned short bc_,de_,hl_;\n\
static unsigned char _a,_f;\n\
static char Z,C,S;\n\
static unsigned char im,iff1,iff2;\n\
volatile char hlt;\n\
\n\
#define b *((unsigned char *)&bc+1)\n\
#define c *(unsigned char *)&bc\n\
#define d *((unsigned char *)&de+1)\n\
#define e *(unsigned char *)&de\n\
#define h *((unsigned char *)&hl+1)\n\
#define l *(unsigned char *)&hl\n\
#define ixh *((unsigned char *)&ix+1)\n\
#define ixl *(unsigned char *)&ix\n\
#define iyh *((unsigned char *)&iy+1)\n\
#define iyl *(unsigned char *)&iy\n\
\n\
static void exx_af_af_(void){unsigned char tmp=a;a=_a;_a=tmp;tmp=f;f=_f;_f=tmp;}\n\
static void exx_sp_hl(void){unsigned short tmp=memoryw[sp];memoryw[sp]=hl;hl=tmp;\n\
static void exx_sp_ix(void){unsigned short tmp=memoryw[sp];memoryw[sp]=ix;ix=tmp;\n\
static void exx_sp_iy(void){unsigned short tmp=memoryw[sp];memoryw[sp]=iy;iy=tmp;\n\
static void exx_de_hl(void){unsigned short tmp=de;de=hl;hl=tmp;}\n\
static void exx(void){unsigned short tmp=bc;bc_=bc;_bc=tmp;tmp=de;de_=de;_de=tmp;tmp=hl;hl_=hl;_hl=tmp;}\n\
static void push(unsigned short p){sp-=2;memoryw[sp]=p;}\n\
static unsigned short pop(void){unsigned short tmp=memory[sp];sp+=2;return tmp;}\n\
static unsigned char rlc(unsigned char v){C=v>>7;return (v<<1)|C;}\n\
static unsigned char rrc(unsigned char v){C=v&1; return (v>>1)|(C<<7);}\n\
static unsigned char rla(unsigned char v){char OC=C;C=v>>7;return (v<<1)|OC;}\n\
static unsigned char rra(unsigned char v){char OC=C;C=v&1;return (v>>1)|(OC<<7);}\n\
static unsigned char sla(unsigned char v){C=v>>7;return v<<1;}\n\
static unsigned char sra(unsigned char v){C=v&1;return (v>>1)|(v&0x80);}\n\
static unsigned char sll(unsigned char v){C=v>>7;return (v<<1)|1;}\n\
static unsigned char srl(unsigned char v){C=v&1;return v>>1;}\n\
static unsigned char daa(unsigned char v){return v;}\n\
static void im(char m){im=m;}\n\
static void di(void){iff1=iff2=0;}\n\
static void ei(void){iff1=iff2=1;}\n\
static void reti(void){/*iff1=iff2;*/}\n\
static void retn(void){iff1=iff2;}\n\
static void halt(void){hlt=1;while(hlt);}\n\
static unsigned char in(unsigned char p){p;return 0xFF;}\n\
static void out(unsigned char p, unsigned char v){p;v;}\n\
\n\
static void updatescreen(void){}\n\
static void init_memory(void);\n\
static void run(void *);\n\
int main(void)\n\
{\n\
	init_memory();\n\
	_beginthread(run,0,NULL);\n\
	for (;;) {\n\
		Sleep(50);\n\
		if (regs.iff1) {\n\
		iff1 = iff2 = 0;\n\
		if (im == 0 || im == 1) _0x0038();\n\
		else memoryw[(i<<8)|0xff]();\n\
		hlt=0; }\n\
	}\n\
	return 0;\n\
}\n\n\
", f);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------

char *Csafe(char *name)
{
	static char csafe[1000];

	strcpy_s(csafe, 1000, name);

	if (isdigit((unsigned char)csafe[0])) csafe[0] = '_';

	for (int i = 0; i < strlen(csafe); i++)
	{
		if (ispunct((unsigned char)csafe[i])) csafe[i] = '_';
	}

	return csafe;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------

void GetC2(DB_RES *labelres, DB_RES *typeres)
{
	ZX_LABEL *label = (ZX_LABEL *)labelres->rows;
	ZX_LABEL *finallabel = label + labelres->count;

	static char code[10000000];
	static char data[10000000];
	code[0] = '\0';
	data[0] = '\0';
	char *tc = code;
	char *td = data;

	td += sprintf_s(td, 1000, "static void init_memory(void)\n{\n");
	tc += sprintf_s(tc, 1000, "static void run(void *p)\n{\n\tp;\n");

	int pc = 0;

	struct
	{
		unsigned short address;
		ZX_LABEL *label;
		char *asm;
		char *xrefs;
		char *comment;
		char *autocomment;
	} row = { 0 };

	static ZX_TYPE *types[65536];
	memset(types, 0, sizeof types);
	{
		//todo: optimise this
		ZX_TYPE *type = (ZX_TYPE *)typeres->rows;

		static ZX_TYPE builtin_code_type = { 0 };
		builtin_code_type.address = 0;
		builtin_code_type.size = 16384;
		builtin_code_type.type = CODE;
		builtin_code_type.source = SR_BUILTIN;

		static ZX_TYPE builtin_default_type = { 0 };
		builtin_default_type.address = 16384;
		builtin_default_type.size = 49152;
		builtin_default_type.type = DEFB;
		builtin_default_type.source = SR_BUILTIN;

		for (int i = 0; i < 16384; i++)
			types[i] = &builtin_code_type;
		for (int i = 16384; i < 65536; i++)
			types[i] = &builtin_default_type;

		int count = typeres->count;
		while (count--)
		{
			for (unsigned int i = type->address; i < min(65536, type->address + type->size); i++)
				types[i] = type;
			type++;
		}
	}

	pc = 0;
	char in_sub = 0;
	while (pc < 65536)
	{
		//address
		row.address = (unsigned short)pc;

		int size = 0;

		//comment
		row.comment = NULL;

		if (types[pc]->type == CODE)
		{
			DASM_RES comment;
			DASM_RES asm;

			DAsmEx((unsigned short)pc, &comment);
			size = DCEx((unsigned short)pc, &asm);
			row.asm = asm.instr;

			//autocomment
			row.autocomment = asm.autocomment[0] != '\0' ? asm.autocomment : NULL;
			row.comment = comment.instr;
		}
		else if (types[pc]->type == DEFB || types[pc]->type == DEFM || types[pc]->type == STRUCT)
		{
			//asm
			static char defb[100];
			unsigned char b = peek_fast((unsigned short)pc);
			sprintf_s(defb, 100, "memory[0x%04X]=0x%02X;", pc, b);
			row.asm = defb;

			//autocomment
			static char autoc[100];
			if (b >= 32 && b <= 127)
			{
				sprintf_s(autoc, 100, "%c", b);
				row.autocomment = autoc;
			}
			else if (b >= 165)
			{
				row.autocomment = (char *)get_keyword_txt(b);
			}
			else
			{
				row.autocomment = NULL;
			}

			size = 1;
		}
		else if (types[pc]->type == DEFN)
		{
			//asm
			static char defn[500];
			unsigned char bytes[5];
			for (int i = 0; i < 5; i++)
				bytes[i] = peek_fast((unsigned short)(pc + i));
			sprintf_s(defn, 500, "memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X;", pc, bytes[0], pc + 1, bytes[1], pc + 2, bytes[2], pc + 3, bytes[3], pc + 4, bytes[4]);
			row.asm = defn;

			//autocomment
			static char number[100];
			sprintf_s(number, 100, "%g", decodeFP(bytes));
			row.autocomment = number;

			size = 5;
		}
		else if (types[pc]->type == DEFFPSTK)
		{
			//first byte / 0x40 + 1 is how many bytes follow

			//asm
			static char defn[500];
			unsigned char bytes[6] = { 0 };
			bytes[0] = peek_fast((unsigned short)pc);
			unsigned char extrabytes = (bytes[0] >> 6) + 1;
			for (int i = 1; i < extrabytes; i++)
				bytes[i] = peek_fast((unsigned short)(pc + i));
			switch (extrabytes)
			{
				case 1: sprintf_s(defn, 500, "memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X;", pc, bytes[0], pc + 1, bytes[1]);
				case 2: sprintf_s(defn, 500, "memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X;", pc, bytes[0], pc + 1, bytes[1], pc + 2, bytes[2]);
				case 3: sprintf_s(defn, 500, "memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X;", pc, bytes[0], pc + 1, bytes[1], pc + 2, bytes[2], pc + 3, bytes[3]);
				case 4: sprintf_s(defn, 500, "memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X; memory[0x%04X]=0x%02X;", pc, bytes[0], pc + 1, bytes[1], pc + 2, bytes[2], pc + 3, bytes[3], pc + 4, bytes[4]);
			}
			row.asm = defn;
			size = (bytes[0] >> 6) + 2;

			//autocomment
			static char number[100];
			if ((bytes[0] & 0x3F) == 0)
			{
				bytes[1] += 0x50;
				sprintf_s(number, 100, "%g", decodeFP(bytes + 1));
			}
			else
			{
				bytes[0] &= 0x3F;
				bytes[0] += 0x50;
				sprintf_s(number, 100, "%g", decodeFP(bytes));
			}
			row.autocomment = number;
		}
		else if (types[pc]->type == DEFC)
		{
			//asm
			static char defb[100];
			unsigned char b = peek_fast((unsigned short)pc);
			sprintf_s(defb, 100, "memory[0x%04X]=0x%02X;", pc, b);
			row.asm = defb;

			//autocomment
			row.autocomment = (char *)get_calculator_label(b);

			size = 1;
		}
		else if (types[pc]->type == DEFW)
		{
			//asm
			static char defw[100];
			unsigned short b = peek_fastw((unsigned short)pc);
			sprintf_s(defw, 100, "memoryw[0x%04X]=0x%04X;", pc, b);
			row.asm = defw;

			//autocomment
			row.autocomment = pc_to_label(b, 0, 0, 0);

			size = 2;
		}
		else if (types[pc]->type == DEFS)
		{
			ZX_TYPE *curr_type = types[pc];
			int defb = pc;
			while (defb < 65536 && types[defb++] == curr_type)
				size++;

			//asm
			static char defs[100];
			sprintf_s(defs, 100, "//defs %d", size);
			row.asm = defs;

			//autocomment
			row.autocomment = NULL;
		}
		else if (types[pc]->type == GFX)
		{
			ZX_TYPE *curr_type = types[pc];

			size = get_gfx_size(curr_type->gfxtype, curr_type->gfxwidth, curr_type->gfxheight);

			//asm
			static char defs[100];
			sprintf_s(defs, 100, "//gfx %d x %d %s (%d bytes) ", curr_type->gfxwidth, curr_type->gfxheight, get_gfx_type(curr_type->gfxtype), size);
			row.asm = defs;

			//autocomment
			row.autocomment = NULL;
		}
		else
		{
			assert(0);
		}

		//label
		//step through the labels as we step through the code, rather than looking from the start.
		while (label != NULL && pc > label->address)
		{
			label++;
			if (label == finallabel)
			{
				label = NULL;
				break;
			}
		}

		if (label != NULL)
		{
			if (pc == label->address)
				row.label = label;
			else
				row.label = NULL;
		}
		else
		{
			row.label = NULL;
		}

		if (types[pc]->type == CODE)
		{
			if (!in_sub && row.label != NULL && row.label->address == pc && (row.label->type == LT_SUB || row.label->type == LT_JUMP))
			{
				tc += sprintf_s(tc, 1000, "void %s(void)\n{\n", Csafe(row.label->name));
				in_sub = 1;
			}
			else
			{
				if (row.label != NULL && row.label->address == pc)
					tc += sprintf_s(tc, 1000, "%s:\n", Csafe(row.label->name));
			}
			//tc += sprintf_s(tc, 1000, "_0x%04X:\n", row.address);

			tc += sprintf_s(tc, 1000, "\t%s\t\t//0x%04X %s %s", row.asm, row.address, row.autocomment ? row.autocomment : "", row.comment ? row.comment : "");
			tc += sprintf_s(tc, 1000, "\n");

			if (in_sub && (strcmp(row.asm, "return;") == 0 || strncmp(row.asm, "goto ",5) == 0))
			{
				tc += sprintf_s(tc, 1000, "}\n\n");
				in_sub = 0;
			}
		}
		else
		{
			if (row.label != NULL && row.label->address == pc)// && row.label->type == LT_DATA)
				td += sprintf_s(td, 1000, "#define %s memory[0x%04X]\n", Csafe(row.label->name), row.address);

			td += sprintf_s(td, 1000, "%s\t\t//0x%04X %s %s", row.asm, row.address, row.autocomment ? row.autocomment : "", row.comment ? row.comment : "");
			td += sprintf_s(td, 1000, "\n");
			in_sub = 0;
		}

		pc += size;
	}

	td += sprintf_s(td, 1000, "}\n\n");
	tc += sprintf_s(tc, 1000, "}\n\n");

	FILE *f;
	fopen_s(&f, "quazatron.c", "w");
	if (f != NULL)
	{
		preamble(f);
		fputs(data, f);
		fputs(code, f);
		fclose(f);
		ShellExecute(NULL, "open", "code.exe", "quazatron.c", NULL, SW_SHOW);
	}
}

