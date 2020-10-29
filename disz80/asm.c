//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <assert.h>
#include <stdio.h>

#include "logger.h"
#include "dasm.h"

typedef union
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

typedef struct
{
	unsigned short address;
	char *label;
} ASM_LABEL;

typedef struct
{
	unsigned short address;
	char *fixupexpr;
	char size;
} ASM_FIXUP;

#define MAX_LABELS 65536
#define MAX_FIXUPS 65636

typedef struct
{
	//which line number are we working on? (starts at 0)
	int lineno;

	//decoder
	DECODER decode;

	//current address to assemble to
	unsigned short org;

	//error detail
	int error;
	int position;

	//the assembled instruction
	unsigned char asm[4];
	unsigned short n_bytes;

	//the full payload
	unsigned char program[65536];
	int n_program;

	//labels encountered
	ASM_LABEL labels[MAX_LABELS];
	int n_labels;
	
	//fixups encountered
	ASM_FIXUP fixups[MAX_FIXUPS];
	int n_fixups;

} ASTATE;

static char is_A(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'a' && reg[1] == '\0';
}

static char is_F(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'f' && reg[1] == '\0';
}

static unsigned char R8(char *reg)
{
	if (reg == NULL) return 0;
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
	return 0;
}

static char is_R(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'r' && reg[1] == '\0';
}

static char is_I(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'i' && reg[1] == '\0';
}

static char is_R8(char *reg)
{
	if (reg == NULL) return 0;
	return ((reg[0] >= 'a' && reg[0] <= 'e') || reg[0] == 'h' || reg[0] == 'l') && reg[1] == '\0';
}

static char is_IXL(char *reg)
{
	if (reg == NULL) return 0;
	return (reg[0] == 'i' && reg[1] == 'x' && reg[2] == 'l' && reg[3] == '\0');
}

static char is_IXH(char *reg)
{
	if (reg == NULL) return 0;
	return (reg[0] == 'i' && reg[1] == 'x' && reg[2] == 'h' && reg[3] == '\0');
}

static char is_IYL(char *reg)
{
	if (reg == NULL) return 0;
	return (reg[0] == 'i' && reg[1] == 'y' && reg[2] == 'l' && reg[3] == '\0');
}

static char is_IYH(char *reg)
{
	if (reg == NULL) return 0;
	return (reg[0] == 'i' && reg[1] == 'y' && reg[2] == 'h' && reg[3] == '\0');
}

static char is_R16sp(char *reg)
{
	if (reg == NULL) return 0;
	return  (reg[0] == 'b' && reg[1] == 'c' && reg[2] == '\0') ||
			(reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0') ||
			(reg[0] == 'h' && reg[1] == 'l' && reg[2] == '\0') ||
			(reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0');
}

static char is_R16af(char *reg)
{
	if (reg == NULL) return 0;
	return  (reg[0] == 'b' && reg[1] == 'c' && reg[2] == '\0') ||
			(reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0') ||
			(reg[0] == 'h' && reg[1] == 'l' && reg[2] == '\0') ||
			(reg[0] == 'a' && reg[1] == 'f' && reg[2] == '\0');
}

static char is_R16ix(char *reg)
{
	if (reg == NULL) return 0;
	return  (reg[0] == 'b' && reg[1] == 'c' && reg[2] == '\0') ||
			(reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0') ||
			(reg[0] == 'i' && reg[1] == 'x' && reg[2] == '\0') ||
			(reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0');
}

static char is_R16iy(char *reg)
{
	if (reg == NULL) return 0;
	return  (reg[0] == 'b' && reg[1] == 'c' && reg[2] == '\0') ||
			(reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0') ||
			(reg[0] == 'i' && reg[1] == 'y' && reg[2] == '\0') ||
			(reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0');
}

static unsigned char R16(char *reg)
{
	if (reg[0] == 'b' && reg[1] == 'c') return 0;
	if (reg[0] == 'd' && reg[1] == 'e') return 1;
	if (reg[0] == 'h' && reg[1] == 'l') return 2;
	if (reg[0] == 'i' && reg[1] == 'x') return 2;
	if (reg[0] == 'i' && reg[1] == 'y') return 2;
	if (reg[0] == 's' && reg[1] == 'p') return 3;
	if (reg[0] == 'a' && reg[1] == 'f') return 3;
	assert(0);
	return 0;
}

static char is_DE(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'd' && reg[1] == 'e' && reg[2] == '\0';
}

static char is_HL(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'h' && reg[1] == 'l' && reg[2] == '\0';
}

static char is_SP(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 's' && reg[1] == 'p' && reg[2] == '\0';
}

static char is_IX(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'i' && reg[1] == 'x' && reg[2] == '\0';
}

static char is_IY(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'i' && reg[1] == 'y' && reg[2] == '\0';
}

static char is_AF(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'a' && reg[1] == 'f' && reg[2] == '\0';
}

static char is_AFalt(char *reg)
{
	if (reg == NULL) return 0;
	return reg[0] == 'a' && reg[1] == 'f' && reg[2] == '\'' && reg[3] == '\0';
}

static char is_expr(char *mem)
{
	//let's say any freeform text is an expression
	mem;
	return 1;
}

static void add_fixup(ASTATE *s, unsigned short address, char *expr, char size)
{
	if (s == NULL)
	{
		assert(0);
		return;
	}

	s->fixups[s->n_fixups].address = address;
	s->fixups[s->n_fixups].fixupexpr = _strdup(expr);
	s->fixups[s->n_fixups].size = size;
	s->n_fixups++;
}

static char is_numerici8(char *mem)
{
	size_t len = strlen(mem);
	char *end = NULL;
	if (mem[len - 1] == 'h')
	{
		int val = strtol(mem, &end, 16);
		if (val < -128 || val > 255) return 0;
		if (end != NULL && *end == 'h') return 1;
	}
	else
	{
		int val = strtol(mem, &end, 10);
		if (val < -128 || val > 255) return 0;
		if (end != NULL && *end == '\0') return 1;
	}
	return 0;
}

static char is_imm8(char *mem)
{
	if (mem == NULL) return 0;
	if (is_numerici8(mem)) return 1;
	if (is_expr(mem))
		return 1;
	return 0;
}

static unsigned char imm8(ASTATE *s, char *mem)
{
	size_t len = strlen(mem);
	char *end;
	unsigned char i8;
	if (mem[len - 1] == 'h')
		i8 = (unsigned char)strtol(mem, &end, 16);
	else	
		i8 = (unsigned char)strtol(mem, &end, 10);
	if (*end == '\0' || *end == 'h')
		return i8;
	
	add_fixup(s, s->org + s->n_bytes, mem, 8);
	return 0xff;
}

static char is_numerici16(char *mem)
{
	if (mem == NULL) return 0;
	size_t len = strlen(mem);
	char *end = NULL;
	if (mem[len - 1] == 'h')
	{
		int val = strtol(mem, &end, 16);
		if (val < -32768 || val > 65535) return 0;
		if (end != NULL && *end == 'h') return 1;
	}
	else
	{
		int val = strtol(mem, &end, 10);
		if (val < -32768 || val > 65535) return 0;
		if (end != NULL && *end == '\0') return 1;
	}
	return 0;
}

static char is_imm16(char *mem)
{
	if (is_numerici16(mem)) return 1;
	if (is_expr(mem))
		return 1;
	return 0;
}

static unsigned short imm16(ASTATE *s, char *mem)
{
	size_t len = strlen(mem);
	char *end;
	unsigned short i16;
	if (mem[len - 1] == 'h')
		i16 = (unsigned short)strtol(mem, &end, 16);
	else
		i16 = (unsigned short)strtol(mem, &end, 10);
	if (*end == '\0' || *end == 'h')
		return i16;

	add_fixup(s, s->org + s->n_bytes, mem, 16);
	return 0xffff;
}

static char is_refHL(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(hl)") == 0;
}

static char is_refBC(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(bc)") == 0;
}

static char is_refDE(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(de)") == 0;
}

static char is_refSP(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(sp)") == 0;
}

static char is_refIX(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(ix)") == 0;
}

static char is_refIY(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(iy)") == 0;
}

static char is_refC(char *ref)
{
	if (ref == NULL) return 0;
	return strcmp(ref, "(c)") == 0;
}

static char is_refIXd(char *ref)
{
	if (ref == NULL) return 0;
	size_t len = strlen(ref);
	if (strncmp(ref, "(ix", 3) == 0 && ref[len - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 3, len - 4);
		return is_imm8(tmp);
	}
	return 0;
}

static char is_refIYd(char *ref)
{
	if (ref == NULL) return 0;
	size_t len = strlen(ref);
	if (strncmp(ref, "(iy", 3) == 0 && ref[len - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 3, len - 4);
		return is_imm8(tmp);
	}
	return 0;
}

static char immd8(ASTATE *s, char *ref)
{
	size_t len = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 3, len - 4);
	return imm8(s, tmp);
}

static char is_refi8(char *ref)
{
	if (ref == NULL) return 0;
	size_t len = strlen(ref);
	if (ref[0] == '(' && ref[len - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 1, len - 2);
		return is_imm8(tmp);
	}
	return 0;
}

static unsigned char refi8(ASTATE *s, char *ref)
{
	size_t len = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 1, len - 2);
	return imm8(s, tmp);
}

static char is_refi16(char *ref)
{
	if (ref == NULL) return 0;
	size_t len = strlen(ref);
	if (ref[0] == '(' && ref[len - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 1, len - 2);
		return is_imm16(tmp);
	}
	return 0;
}

static unsigned short refi16(ASTATE *s, char *ref)
{
	size_t len = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 1, len - 2);
	return imm16(s, tmp);
}

static char is_callCC(char *cc)
{
	if (cc == NULL) return 0;
	return (cc[0] == 'n' && cc[1] == 'z' && cc[2] == '\0') ||
		(cc[0] == 'z' && cc[1] == '\0') ||
		(cc[0] == 'n' && cc[1] == 'c' && cc[2] == '\0') ||
		(cc[0] == 'c' && cc[1] == '\0') ||
		(cc[0] == 'p' && cc[1] == 'o' && cc[2] == '\0') ||
		(cc[0] == 'p' && cc[1] == 'e' && cc[2] == '\0') ||
		(cc[0] == 'p' && cc[1] == '\0') ||
		(cc[0] == 'm' && cc[1] == '\0');
}

static unsigned char callCC(char *cc)
{
	if (cc[0] == 'n' && cc[1] == 'z') return 0;
	if (cc[0] == 'z') return 1;
	if (cc[0] == 'n' && cc[1] == 'c') return 2;
	if (cc[0] == 'c') return 3;
	if (cc[0] == 'p' && cc[1] == 'o') return 4;
	if (cc[0] == 'p' && cc[1] == 'e') return 5;
	if (cc[0] == 'p') return 6;
	if (cc[0] == 'm') return 7;
	assert(0);
	return 0;
}

static char is_jrCC(char *cc)
{
	if (cc == NULL) return 0;
	return (cc[0] == 'n' && cc[1] == 'z' && cc[2] == '\0') ||
		(cc[0] == 'z' && cc[1] == '\0') ||
		(cc[0] == 'n' && cc[1] == 'c' && cc[2] == '\0') ||
		(cc[0] == 'c' && cc[1] == '\0');
}

static unsigned char jrCC(char *cc)
{
	if (cc[0] == 'n' && cc[1] == 'z') return 0;
	if (cc[0] == 'z') return 1;
	if (cc[0] == 'n' && cc[1] == 'c') return 2;
	if (cc[0] == 'c') return 3;
	assert(0);
	return 0;
}

static char is_rstN(char *rst)
{
	if (rst == NULL) return 0;
	if (!is_numerici8(rst)) return 0;

	unsigned char i8 = imm8(NULL, rst);
	return (i8 == 0x00 ||
		i8 == 0x08 ||
		i8 == 0x10 ||
		i8 == 0x18 ||
		i8 == 0x20 ||
		i8 == 0x28 ||
		i8 == 0x30 ||
		i8 == 0x38);
}

static unsigned char rstN(char *rst)
{
	unsigned char i8 = imm8(NULL, rst);
	if (i8 == 0x00) return 0;
	if (i8 == 0x08) return 1;
	if (i8 == 0x10) return 2;
	if (i8 == 0x18) return 3;
	if (i8 == 0x20) return 4;
	if (i8 == 0x28) return 5;
	if (i8 == 0x30) return 6;
	if (i8 == 0x38) return 7;
	assert(0);
	return 0;
}

static char is_bitN(char *bit)
{
	if (bit == NULL) return 0;
	return bit[0] >= '0' && bit[0] <= '7' && bit[1] == '\0';
}

static char bitN(char *bit)
{
	return bit[0] - '0';
}

#define EMIT(x) s->asm[s->n_bytes++] = x
#define EMIT16(x) { unsigned short t = x; EMIT(t&0xff); EMIT(t>>8); }

#pragma warning(push)
#pragma warning(disable: 4100)

static void nop(ASTATE *s) { EMIT(0x00); }
static void ld(ASTATE *s)
{
	// 8-Bit Load Group
	if (is_R8(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if (is_R8(s->decode.dst) && (is_IXL(s->decode.src) || is_IXH(s->decode.src)))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if (is_R8(s->decode.dst) && (is_IYL(s->decode.src) || is_IYH(s->decode.src)))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if ((is_IXL(s->decode.dst) || is_IXH(s->decode.dst)) && is_R8(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if ((is_IYL(s->decode.dst) || is_IYH(s->decode.dst)) && is_R8(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if ((is_IXL(s->decode.dst) || is_IXH(s->decode.dst)) && (is_IXL(s->decode.src) || is_IXH(s->decode.src)))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if ((is_IYL(s->decode.dst) || is_IYH(s->decode.dst)) && (is_IYL(s->decode.src) || is_IYH(s->decode.src)))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(s->decode.dst) << 3) + R8(s->decode.src));
	}
	else if (is_R8(s->decode.dst) && is_imm8(s->decode.src))
	{
		EMIT(0x06 + (R8(s->decode.dst) << 3)); EMIT(imm8(s, s->decode.src));
	}
	else if ((is_IXL(s->decode.dst) || is_IXH(s->decode.dst)) && is_imm8(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x06 + (R8(s->decode.dst) << 3)); EMIT(imm8(s, s->decode.src));
	}
	else if ((is_IYL(s->decode.dst) || is_IYH(s->decode.dst)) && is_imm8(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x06 + (R8(s->decode.dst) << 3)); EMIT(imm8(s, s->decode.src));
	}
	else if (is_R8(s->decode.dst) && is_refHL(s->decode.src))
	{
		EMIT(0x46 + (R8(s->decode.dst) << 3));
	}
	else if (is_R8(s->decode.dst) && is_refIXd(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x46+(R8(s->decode.dst)<<3)); EMIT(immd8(s, s->decode.src));
	}
	else if (is_R8(s->decode.dst) && is_refIYd(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x46 + (R8(s->decode.dst) << 3)); EMIT(immd8(s, s->decode.src));
	}
	else if (is_refHL(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0x70 + R8(s->decode.src));
	}
	else if (is_refIXd(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x70 + R8(s->decode.src)); EMIT(immd8(s, s->decode.dst));
	}
	else if (is_refIYd(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x70 + R8(s->decode.src)); EMIT(immd8(s, s->decode.dst));
	}
	else if (is_refHL(s->decode.dst) && is_imm8(s->decode.src))
	{
		EMIT(0x36); EMIT(imm8(s, s->decode.src));
	}
	else if (is_refIXd(s->decode.dst) && is_imm8(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x36); EMIT(immd8(s, s->decode.dst)); EMIT(imm8(s, s->decode.src));
	}
	else if (is_refIYd(s->decode.dst) && is_imm8(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x36); EMIT(immd8(s, s->decode.dst)); EMIT(imm8(s, s->decode.src));
	}
	else if (is_A(s->decode.dst) && is_refBC(s->decode.src))
	{
		EMIT(0x0A);
	}
	else if (is_A(s->decode.dst) && is_refDE(s->decode.src))
	{
		EMIT(0x1A);
	}
	else if (is_A(s->decode.dst) && is_refi16(s->decode.src))
	{
		EMIT(0x3A); EMIT16(refi16(s, s->decode.src));
	}
	else if (is_refBC(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0x02);
	}
	else if (is_refDE(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0x12);
	}
	else if (is_refi16(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0x32); EMIT16(refi16(s, s->decode.dst));
	}
	else if (is_A(s->decode.dst) && is_I(s->decode.src))
	{
		EMIT(0xED); EMIT(0x57);
	}
	else if (is_A(s->decode.dst) && is_R(s->decode.src))
	{
		EMIT(0xED); EMIT(0x5F);
	}
	else if (is_I(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0xED); EMIT(0x47);
	}
	else if (is_R(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0xED); EMIT(0x4F);
	}

	// 16-Bit Load Group
	else if (is_R16sp(s->decode.dst) && is_imm16(s->decode.src))
	{
		EMIT(0x01 + (R16(s->decode.dst)<<4)); EMIT16(imm16(s, s->decode.src));
	}
	else if (is_IX(s->decode.dst) && is_imm16(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x21); EMIT16(imm16(s, s->decode.src));
	}
	else if (is_IY(s->decode.dst) && is_imm16(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x21); EMIT16(imm16(s, s->decode.src));
	}
	else if (is_HL(s->decode.dst) && is_refi16(s->decode.src))
	{
		EMIT(0x2A); EMIT16(refi16(s, s->decode.src)); // also ED 6B n n
	}
	else if (is_R16sp(s->decode.dst) && is_refi16(s->decode.src))
	{
		EMIT(0xED); EMIT(0x4B + (R16(s->decode.dst) << 4)); EMIT16(refi16(s, s->decode.src));
	}
	else if (is_IX(s->decode.dst) && is_refi16(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x2A); EMIT16(refi16(s, s->decode.src));
	}
	else if (is_IY(s->decode.dst) && is_refi16(s->decode.src))
	{
		EMIT(0xFD); EMIT(0x2A); EMIT16(refi16(s, s->decode.src));
	}
	else if (is_refi16(s->decode.dst) && is_HL(s->decode.src))
	{
		EMIT(0x22); EMIT16(refi16(s, s->decode.dst)); // also ED 63 n n 
	}
	else if (is_refi16(s->decode.dst) && is_R16sp(s->decode.src))
	{
		EMIT(0xED); EMIT(0x43 + (R16(s->decode.src) << 4)); EMIT16(refi16(s, s->decode.dst))
	}
	else if (is_refi16(s->decode.dst) && is_IX(s->decode.src))
	{
		EMIT(0xDD); EMIT(0x22); EMIT16(refi16(s, s->decode.dst));
	}
	else if (is_refi16(s->decode.dst) && is_IY(s->decode.src))
	{
		EMIT(0xFD);  EMIT(0x22); EMIT16(refi16(s, s->decode.dst));
	}
	else if (is_SP(s->decode.dst) && is_HL(s->decode.src))
	{
		EMIT(0xF9);
	}
	else if (is_SP(s->decode.dst) && is_IX(s->decode.src))
	{
		EMIT(0xDD); EMIT(0xF9);
	}
	else if (is_SP(s->decode.dst) && is_IY(s->decode.src))
	{
		EMIT(0xFD); EMIT(0xF9);
	}
	else
	{
		s->error = 1;
	}
}
static char incdec(ASTATE *s, unsigned char op)
{
	if (is_R8(s->decode.dst))
	{
		EMIT(op + (R8(s->decode.dst) << 3));
	}
	else if (is_IXL(s->decode.dst) || is_IXH(s->decode.dst))
	{
		EMIT(0xDD); EMIT(op + (R8(s->decode.dst) << 3));
	}
	else if (is_IYL(s->decode.dst) || is_IYH(s->decode.dst))
	{
		EMIT(0xFD); EMIT(op + (R8(s->decode.dst) << 3));
	}
	else if (is_refHL(s->decode.dst))
	{
		EMIT(0x30 + op);
	}
	else if (is_refIXd(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0x30 + op); EMIT(immd8(s, s->decode.dst));
	}
	else if (is_refIYd(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0x30 + op); EMIT(immd8(s, s->decode.dst));
	}
	else
	{
		return 0;
	}
	return 1;
}
static void inc(ASTATE *s)
{
	if (!incdec(s, 0x04))
	{
		if (is_R16sp(s->decode.dst))
		{
			EMIT(0x03 + (R16(s->decode.dst)<<4));
		}
		else if (is_IX(s->decode.dst))
		{
			EMIT(0xDD); EMIT(0x23);
		}
		else if (is_IY(s->decode.dst))
		{
			EMIT(0xFD); EMIT(0x23);
		}
		else
		{
			s->error = 1;
		}
	}
}
static void decode(ASTATE *s)
{
	if (!incdec(s, 0x05))
	{
		if (is_R16sp(s->decode.dst))
		{
			EMIT(0x0B + (R16(s->decode.dst)<<4));
		}
		else if (is_IX(s->decode.dst))
		{
			EMIT(0xDD); EMIT(0x2B);
		}
		else if (is_IY(s->decode.dst))
		{
			EMIT(0xFD); EMIT(0x2B);
		}
		else
		{
			s->error = 1;
		}
	}
}
static void rlca(ASTATE *s) { EMIT(0x7); }
static void ex(ASTATE *s)
{
	if (is_DE(s->decode.dst) && is_HL(s->decode.src))
	{
		EMIT(0xEB);
	}
	else if (is_AF(s->decode.dst) && is_AFalt(s->decode.src))
	{
		EMIT(0x08);
	}
	else if (is_refSP(s->decode.dst) && is_HL(s->decode.src))
	{
		EMIT(0xE3);
	}
	else if (is_refSP(s->decode.dst) && is_IX(s->decode.src))
	{
		EMIT(0xDD); EMIT(0xE3);
	}
	else if (is_refSP(s->decode.dst) && is_IY(s->decode.src))
	{
		EMIT(0xFD); EMIT(0xE3);
	}
	else
	{
		s->error = 1;
	}
}
static void exx(ASTATE *s) { EMIT(0xD9); }
static void rrca(ASTATE *s) { EMIT(0x0F); }
static void djnz(ASTATE *s)
{
	if (is_imm8(s->decode.dst))
	{
		EMIT(0x10); EMIT(imm8(s, s->decode.dst));
	}
	else
	{
		s->error = 1;
	}
}
static void rla(ASTATE *s) { EMIT(0x17); }
static void rra(ASTATE *s) { EMIT(0x1F); }
static void jr(ASTATE *s)
{
	if (is_jrCC(s->decode.cond) && is_imm8(s->decode.target))
	{
		EMIT(0x20 + (jrCC(s->decode.cond) << 3)); EMIT(imm8(s, s->decode.target));
	}
	else if (is_imm8(s->decode.cond))
	{
		EMIT(0x18); EMIT(imm8(s, s->decode.cond));
	}
	else
	{
		s->error = 1;
	}
}
static void daa(ASTATE *s) { EMIT(0x27); }
static void cpl(ASTATE *s) { EMIT(0x2F); }
static void scf(ASTATE *s) { EMIT(0x37); }
static void ccf(ASTATE *s) { EMIT(0x3F); }
static void halt(ASTATE *s) { EMIT(0x76); }
static char alu8(ASTATE *s, unsigned char op)
{
	//remove explicit A dst
	if (is_A(s->decode.dst) && s->decode.src && (is_R8(s->decode.src) || is_imm8(s->decode.src) || is_refHL(s->decode.src) || is_refIXd(s->decode.src) || is_refIYd(s->decode.src)))
		s->decode.dst = s->decode.src;

	if (is_R8(s->decode.dst))
	{
		EMIT(0x80 + op + R8(s->decode.dst));
	}
	else if (is_refHL(s->decode.dst))
	{
		EMIT(0x86 + op);
	}
	else if (is_IXL(s->decode.dst) || is_IXH(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0x80+op + R8(s->decode.dst));
	}
	else if (is_IYL(s->decode.dst) || is_IYH(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0x80 + op + R8(s->decode.dst));
	}
	else if (is_imm8(s->decode.dst))
	{
		EMIT(0xC6 + op); EMIT(imm8(s, s->decode.dst));
	}
	else if (is_refIXd(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0x86 + op); EMIT(immd8(s, s->decode.dst));
	}
	else if (is_refIYd(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0x86 + op); EMIT(immd8(s, s->decode.dst));
	}
	else
	{
		return 0;
	}
	return 1;
}
static void add(ASTATE *s)
{
	if (!alu8(s, 0x0 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(s->decode.dst) && is_R16sp(s->decode.src))
		{
			EMIT(0x09 + (R16(s->decode.src)<<4));
		}
		else if (is_IX(s->decode.dst) && is_R16ix(s->decode.src))
		{
			EMIT(0xDD); EMIT(0x09 + (R16(s->decode.src) << 4));
		}
		else if (is_IY(s->decode.dst) && is_R16iy(s->decode.src))
		{
			EMIT(0xFD); EMIT(0x09 + (R16(s->decode.src) << 4));
		}
		else
		{
			s->error = 1;
		}
	}
}
static void adc(ASTATE *s)
{
	if (!alu8(s, 0x1 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(s->decode.dst) && is_R16sp(s->decode.src))
		{
			EMIT(0xED); EMIT(0x4A + (R16(s->decode.src) << 4));
		}
		else
		{
			s->error = 1;
		}
	}
}
static void sub(ASTATE *s)
{
	if (!alu8(s, 0x2 << 3))
		s->error = 1;
}
static void sbc(ASTATE *s)
{
	if (!alu8(s, 0x3 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(s->decode.dst) && is_R16sp(s->decode.src))
		{
			EMIT(0xED); EMIT(0x42 + (R16(s->decode.src) << 4));
		}
		else
		{
			s->error = 1;
		}
	}
}
static void and(ASTATE *s)
{
	if (!alu8(s, 0x4 << 3))
		s->error = 1;
}
static void xor(ASTATE *s)
{
	if (!alu8(s, 0x5 << 3))
		s->error = 1;
}
static void or(ASTATE * s)
{
	if (!alu8(s, 0x6 << 3))
		s->error = 1;
}
static void cp(ASTATE *s)
{
	if (!alu8(s, 0x7 << 3))
		s->error = 1;
}
static void ret(ASTATE *s)
{
	if (is_callCC(s->decode.cond))
	{
		EMIT(0xC0 + (callCC(s->decode.cond)<<3));
	}
	else
	{
		EMIT(0xC9);
	}
}
static void pop(ASTATE *s)
{
	if (is_R16af(s->decode.dst))
	{
		EMIT(0xC1 + (R16(s->decode.dst) << 4));
	}
	else if (is_IX(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0xE1);
	}
	else if (is_IY(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0xE1);
	}
	else
	{
		s->error = 1;
	}
}
static void jp(ASTATE *s)
{
	if (is_callCC(s->decode.cond) && is_imm16(s->decode.target))
	{
		EMIT(0xC2 + (callCC(s->decode.cond) << 3)); EMIT16(imm16(s, s->decode.target));
	}
	else if (is_imm16(s->decode.cond))
	{
		EMIT(0xC3); EMIT16(imm16(s, s->decode.cond));
	}
	else if (is_refHL(s->decode.cond))
	{
		EMIT(0xE9);
	}
	else if (is_refIX(s->decode.cond))
	{
		EMIT(0xDD);
		EMIT(0xE9);
	}
	else if (is_refIY(s->decode.cond))
	{
		EMIT(0xFD);
		EMIT(0xE9);
	}
	else
	{
		s->error = 1;
	}
}
static void call(ASTATE *s)
{
	if (is_callCC(s->decode.cond) && is_imm16(s->decode.target))
	{
		EMIT(0xC4 + (callCC(s->decode.cond) << 3)); EMIT16(imm16(s, s->decode.target));
	}
	else if (is_imm16(s->decode.cond))
	{
		EMIT(0xCD); EMIT16(imm16(s, s->decode.cond));
	}
	else
	{
		s->error = 1;
	}
}
static void push(ASTATE *s)
{
	if (is_R16af(s->decode.dst))
	{
		EMIT(0xC5 + (R16(s->decode.dst) << 4));
	}
	else if (is_IX(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0xE5);
	}
	else if (is_IY(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0xE5);
	}
	else
	{
		s->error = 1;
	}
}
static void rst(ASTATE *s)
{
	if (is_rstN(s->decode.dst))
	{
		EMIT(0xC7 + (rstN(s->decode.dst)<<3));
	}
	else
	{
		s->error = 1;
	}
}

static void in(ASTATE *s){
	
	if (is_A(s->decode.dst) && is_refi8(s->decode.src))
	{
		EMIT(0xDB); EMIT(refi8(s, s->decode.src));
	}
	else if (is_R8(s->decode.dst) && is_refC(s->decode.src))
	{
		EMIT(0xED); EMIT(0x40 + (R8(s->decode.dst) << 3));
	}
	else if (is_F(s->decode.dst) && is_refC(s->decode.src))
	{
		EMIT(0xED); EMIT(0x70);
	}
	else
	{
		s->error = 1;
	}
}

static void out(ASTATE *s)
{
	if (is_refi8(s->decode.dst) && is_A(s->decode.src))
	{
		EMIT(0xD3); EMIT(refi8(s, s->decode.dst));
	}
	else if (is_refC(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0xED); EMIT(0x41+(R8(s->decode.src)<<3));
	}
	else if (is_refC(s->decode.dst) && is_imm8(s->decode.src) && imm8(s, s->decode.src) == 0)
	{
		EMIT(0xED); EMIT(0x71);
	}
	else
	{
		s->error = 1;
	}
}
static void di(ASTATE *s) { EMIT(0xF3); }
static void ei(ASTATE *s) { EMIT(0xFB); }
static void alushift(ASTATE *s, unsigned char op)
{
	if (is_R8(s->decode.dst))
	{
		EMIT(0xCB); EMIT(0x00 + op + R8(s->decode.dst));
	}
	else if (is_refHL(s->decode.dst))
	{
		EMIT(0xCB); EMIT(0x06 + op);
	}
	else if (is_refIXd(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0xDD); EMIT(0xCB); EMIT(immd8(s, s->decode.dst)); EMIT(op+R8(s->decode.src));
	}
	else if (is_refIYd(s->decode.dst) && is_R8(s->decode.src))
	{
		EMIT(0xFD); EMIT(0xCB); EMIT(immd8(s, s->decode.dst)); EMIT(op+R8(s->decode.src));
	}
	else if (is_refIXd(s->decode.dst))
	{
		EMIT(0xDD); EMIT(0xCB); EMIT(immd8(s, s->decode.dst)); EMIT(0x06 + op);
	}
	else if (is_refIYd(s->decode.dst))
	{
		EMIT(0xFD); EMIT(0xCB); EMIT(immd8(s, s->decode.dst)); EMIT(0x06 + op);
	}
	else
	{
		s->error = 1;
	}
}
static void rlc(ASTATE *s) { alushift(s, 0 << 3); }
static void rl(ASTATE *s) { alushift(s, 2 << 3); }
static void rrc(ASTATE *s){ alushift(s, 1 << 3); }
static void rr(ASTATE *s){ alushift(s, 3 << 3); }
static void sla(ASTATE *s){ alushift(s, 4 << 3); }
static void sll(ASTATE *s) { alushift(s, 6 << 3); }
static void sra(ASTATE *s){ alushift(s, 5 << 3); }
static void srl(ASTATE *s){ alushift(s, 7 << 3); }
static void bit(ASTATE *s){

	if (is_bitN(s->decode.dst))
	{
		if (is_R8(s->decode.src))
		{
			EMIT(0xCB); EMIT(0x40 + (bitN(s->decode.dst) << 3) + R8(s->decode.src));
		}
		else if (is_refHL(s->decode.src))
		{
			EMIT(0xCB); EMIT(0x46 + (bitN(s->decode.dst) << 3));
		}
		//NB bit n,(ix+d),r doesn't exist
		else if (is_refIXd(s->decode.src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(0x46 + (bitN(s->decode.dst) << 3));
		}
		else if (is_refIYd(s->decode.src))
		{
			EMIT(0xFD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(0x46 + (bitN(s->decode.dst) << 3));
		}
		else
		{
			s->error = 1;
		}
	}
	else
	{
		s->error = 1;
	}
}
static void resset(ASTATE *s, unsigned char op)
{
	if (is_bitN(s->decode.dst))
	{
		if (is_R8(s->decode.src))
		{
			EMIT(0xCB); EMIT(op + (bitN(s->decode.dst) << 3) + R8(s->decode.src));
		}
		else if (is_refHL(s->decode.src))
		{
			EMIT(0xCB); EMIT(op + (bitN(s->decode.dst) << 3) + 6);
		}
		else if (is_refIXd(s->decode.src) && is_R8(s->decode.extra))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(op + (bitN(s->decode.dst) << 3) + R8(s->decode.extra));
		}
		else if (is_refIYd(s->decode.src) && is_R8(s->decode.extra))
		{
			EMIT(0xFD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(op + (bitN(s->decode.dst) << 3) + R8(s->decode.extra));
		}
		else if (is_refIXd(s->decode.src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(op + (bitN(s->decode.dst) << 3) + 0x06);
		}
		else if (is_refIYd(s->decode.src))
		{
			EMIT(0xFD); EMIT(0xCB); EMIT(immd8(s, s->decode.src)); EMIT(op + (bitN(s->decode.dst) << 3) + 0x06);
		}
		else
		{
			s->error = 1;
		}
	}
	else
	{
		s->error = 1;
	}
}
static void res(ASTATE *s) { resset(s, 0x2 << 6); }
static void set(ASTATE *s) { resset(s, 0x3 << 6); }
static void neg(ASTATE *s) { EMIT(0xED); EMIT(0x44); }
static void reti(ASTATE *s) { EMIT(0xED); EMIT(0x4D); }
static void retn(ASTATE *s) { EMIT(0xED); EMIT(0x45); }
static void im(ASTATE *s)
{
	if (is_imm8(s->decode.dst) && imm8(s, s->decode.dst)<3)
	{
		EMIT(0xED);
		unsigned char i8 = imm8(s, s->decode.dst);
		if (i8 == 0) EMIT(0x46);
		else if (i8 == 1) EMIT(0x56);
		else if (i8 == 2) EMIT(0x5E);
	}
	else
	{
		s->error = 1;
	}
}
static void ldi(ASTATE *s){ EMIT(0xED); EMIT(0xA0); }
static void cpi(ASTATE *s){ EMIT(0xED); EMIT(0xA1); }
static void ini(ASTATE *s) { EMIT(0xED); EMIT(0xA2); }
static void outi(ASTATE *s){ EMIT(0xED); EMIT(0xA3); }
static void ldd(ASTATE *s){ EMIT(0xED); EMIT(0xA8); }
static void cpd(ASTATE *s){ EMIT(0xED); EMIT(0xA9); }
static void ind(ASTATE *s){ EMIT(0xED); EMIT(0xAA); }
static void outd(ASTATE *s){ EMIT(0xED); EMIT(0xAB); }
static void ldir(ASTATE *s){ EMIT(0xED); EMIT(0xB0); }
static void cpir(ASTATE *s){ EMIT(0xED); EMIT(0xB1); }
static void inir(ASTATE *s){ EMIT(0xED); EMIT(0xB2); }
static void otir(ASTATE *s){ EMIT(0xED); EMIT(0xB3); }
static void lddr(ASTATE *s){ EMIT(0xED); EMIT(0xB8); }
static void cpdr(ASTATE *s){ EMIT(0xED); EMIT(0xB9); }
static void indr(ASTATE *s){ EMIT(0xED); EMIT(0xBA); }
static void otdr(ASTATE *s){ EMIT(0xED); EMIT(0xBB); }
static void rld(ASTATE *s) { EMIT(0xED); EMIT(0x6F); }
static void rrd(ASTATE *s) { EMIT(0xED); EMIT(0x67); }
static void defb(ASTATE *s)
{
	if (is_imm8(s->decode.dst))
	{
		EMIT(imm8(s, s->decode.dst));
	}
	else
	{
		s->error = 1;
	}
}
static void defw(ASTATE *s)
{
	if (is_imm16(s->decode.dst))
	{
		EMIT16(imm16(s, s->decode.dst));
	}
	else
	{
		s->error = 1;
	}
}
static void org(ASTATE *s) {

	if (is_imm16(s->decode.dst))
		s->org = imm16(s, s->decode.dst);
	else
		s->error = 1;
}

typedef struct
{
	const char *op;
	void (*fn)(ASTATE *);
} PARSER;

//todo: reorder these so common instructions are first.
static const PARSER parsers[] =
{
	{"nop",nop},
	{"ld",ld},
	{"inc",inc},
	{"dec",decode},
	{"rlca",rlca},
	{"rld", rld},
	{"rrd", rrd},
	{"ex",ex},
	{"exx",exx},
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
	{"and",and},
	{"adc",adc},
	{"sub",sub},
	{"sbc",sbc},
	{"xor", xor},
	{"or", or},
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
	{"defb", defb},
	{"defw", defw},
	{"org", org},
	{NULL,NULL}
};

static int asm(char *line, ASTATE *status)
{
	//nothing to see here
	if (line[0] == ';' || line[0] == '\0' || line[0] == '\r' || line[0] == '\n')
		return 0;

	//copy other the useful bit of the line
	char ins[100];
	char *c = strchr(line, ';');
	if (c == NULL)
	{
		if (strlen(line) >= 100)
		{
			status->error = 2;
			return -1;
		}

		strcpy_s(ins, 100, line);
	}
	else
	{
		if (c - line >= 100)
		{
			status->error = 2;
			return -1;
		}

		strncpy_s(ins, 100, line, c - line);
		ins[c - line] = '\0';
	}

	char *ctx=NULL;

	memset(&status->decode, 0, sizeof status->decode);

	const char *sep = " ,;\t\r\n";

	char *bits = strtok_s(ins, sep, &ctx);
	if (bits == NULL)
		return 0;

	//first character on line is a letter. make it a label.
	if (isalpha(ins[0]))
	{
		status->labels[status->n_labels].address = status->org;
		status->labels[status->n_labels].label = _strdup(bits);
		bits = strtok_s(NULL, sep, &ctx);
	}

	int bitidx = 0;
	while (bits != NULL && bitidx < 4)
	{
		status->decode.bits[bitidx++] = bits;
		bits = strtok_s(NULL,sep, &ctx);
	}

	const PARSER *p = parsers;
	while (p->fn != NULL)
	{
		if (_stricmp(p->op, status->decode.ins) == 0)
		{
			p->fn(status);
			break;
		}
		p++;
	}
	if (p->fn == NULL)
	{
		elog("error, unknown op %s\n", ins);
		return -1;
	}
	else if (status->error)
	{
		elog("############# error %d\n", status->error, status->position);
		return -1;
	}
	return 0;
}

static void run_fixups(ASTATE *s);

void assemble(char *originalsrc)
{
	const char *sep = "\r\n";
	char *context = NULL;
	char *src = NULL;
	ASTATE *status = NULL;

	src = _strdup(originalsrc);
	if (src == NULL) goto xit;

	status = calloc(1, sizeof * status);
	if (status == NULL) goto xit;

	char *ins = strtok_s(src, sep, &context);
	
	while (ins != NULL)
	{
		status->lineno++;

		asm(ins, status);
		if (status->error) break;

		//maintain the entire assembly
		memcpy(status->program + status->n_program, status->asm, status->n_bytes);
		status->n_program += status->n_bytes;
		
		ins = strtok_s(NULL, sep, &context);
	}

	if (status->error)
	{
		elog("error %d at line %d\n", status->error, status->lineno+1);
		goto xit;
	}

	run_fixups(status);

xit:
	if (status != NULL)
	{
#pragma warning(push)
#pragma warning(disable: 6001)
		for (int i = 0; i < status->n_labels; i++)
			free(status->labels[i].label);
		for (int i = 0; i < status->n_fixups; i++)
			free(status->fixups[i].fixupexpr);
#pragma warning(pop)
		free(status);
	}

	if (src != NULL) free(src);
}

typedef struct
{
	char *expr;
	ASM_LABEL *labels;
	int n_labels;
	int error;
} EXPR_STATE;

static void whitespace(EXPR_STATE *state)
{
	while (isspace(*state->expr))
		state->expr++;
}

//letter followed by letters, numbers, _
static char is_label(char *s, size_t *len)
{
	if (s == NULL) return 0;
	if (s[0] == '\0') return 0;
	if (!isalpha(*s)) return 0;
	char *start = ++s;
	while (isalnum(*s) || *s == '_') s++;
	*len = s - start;
	return 1;
}

static int labelv(EXPR_STATE *state, size_t len)
{
	for (int i = 0; i < state->n_labels; i++)
	{
		if (strncmp(state->expr, state->labels[i].label, len) == 0)
			return state->labels[i].address;
	}
	state->error = 1;
	return 0;
}

static char is_numeric(char *mem, size_t *len)
{
	if (mem == NULL) return 0;
	char *end = NULL;
	int val;
	val = strtol(mem, &end, 16);
	if (end != NULL && *end == 'h')
	{
		*len = end - mem;
		return 1;
	}
	val = strtol(mem, &end, 10);
	if (end != NULL && end != mem)
	{
		*len = end - mem;
		return 1;
	}
	return 0;
}

static int number(ASTATE *s, char *mem, size_t len)
{
	char *end;
	int number;
	if (mem[len - 1] == 'h')
		number = strtol(mem, &end, 16);
	else
		number = strtol(mem, &end, 10);
	assert(end - mem == (ptrdiff_t)len);
	return number;
}

//valid tokens are +-() hexnumber decnumber label
static int process_expr(EXPR_STATE *state, size_t len)
{
	whitespace(state);

	int value = 0;
	if (is_label(state->expr, &len)) value = labelv(state, len);
	else if (is_numeric(state->expr, &len)) value = number(NULL, state->expr, len);
	else if (*state->expr == '(')
	{
		state->expr++;
		len = 0;
		while (*state->expr != ')' && *state->expr == '\0')
			len++;
		if (*state->expr == '\0')
			state->error = 2;
		else
			value = process_expr(state, len - 1);
	}
	else if (*state->expr == '-')
	{
		state->expr++;
		len = 0;
		while (*state->expr != ')' && *state->expr != '+' && *state->expr != '-' && *state->expr == '\0')
			len++;
		if (*state->expr == '\0')
			state->error = 2;
		else
			value = value - process_expr(state, len - 1);
	}
	else if (*state->expr == '+')
	{
		state->expr++;
		len = 0;
		while (*state->expr != ')' && *state->expr != '+' && *state->expr != '-' && *state->expr == '\0')
			len++;
		if (*state->expr == '\0')
			state->error = 2;
		else
			value = value + process_expr(state, len - 1);
	}
	else if (*state->expr == ')')
	{
		;//the end
	}
	else
	{
		state->error = 3;
	}
	return value;
}

static void fixupexpr(ASM_FIXUP *fixup, EXPR_STATE *state)
{
	state->expr = fixup->fixupexpr;
	process_expr(state, strlen(state->expr));
}

static void run_fixups(ASTATE *s)
{
	//todo: should add database labels

	//strip the ':' off any labels
	for (int i = 0; i < s->n_labels; i++)
	{
		size_t len = strlen(s->labels[i].label);
		if (s->labels[i].label[len - 1] == ':')
			s->labels[i].label[len - 1] = '\0';
	}

	EXPR_STATE state = { 0 };

	state.labels = s->labels;
	state.n_labels = s->n_labels;

	for (int i = 0; i < s->n_fixups; i++)
		fixupexpr(&s->fixups[i], &state);
}

//---------------------------------------------------------------------------------------
// Test Cases
//---------------------------------------------------------------------------------------
static void asm1(char *ins)
{
	ASTATE *status = calloc(1, sizeof * status);
	if (status == NULL) return;

	int err = asm(ins, status);
	if (err != 0)
		return;

	for (int i = 0; i < status->n_bytes; i++)
		elog("%02X ", status->asm[i]);
	for (int i = status->n_bytes; i < 4; i++)
		elog("   ");
	DASM_RES res = { 0 };
	DAsmExMem(status->asm, 0, &res);
	elog("%-20s", res.instr);
	elog("\n");
	free(status);
}

extern const char *const mnemonics[256];
extern const char *const mnemonicsCB[256];
extern const char *const mnemonicsED[256];
// DD/FD prefix (IX/IY instead of HL)
extern const char *const mnemonicsXX[256];
// DD CB / FD CB prefix
extern const char *const mnemonicsXXCB[256];

static void num1(char *dst, unsigned char num)
{
	char tmp[3] = { 0 };
	sprintf_s(tmp, 3, "%02X", num);
	dst[0] = tmp[0];
	dst[1] = tmp[1];
}

static void num1dec(char *dst, unsigned char num)
{
	char tmp[4] = { 0 };
	sprintf_s(tmp, 4, "%3d", num);
	dst[0] = tmp[0];
	dst[1] = tmp[1];
	dst[2] = tmp[2];
}

static void num2(char *dst, unsigned short num)
{
	char tmp[5] = { 0 };
	sprintf_s(tmp, 5, "%04X", num);
	dst[0] = tmp[0];
	dst[1] = tmp[1];
	dst[2] = tmp[2];
	dst[3] = tmp[3];
}

static char xy = 'x';

static char *pad(const char *m)
{
// % - IX or IY
// * - immediate byte
// @ - immediate byte offset
// # - immediate word (load)
// & - immediate word (call/jump)
// ^ - immediate byte offset from IX/IY
	static char mnem[100];
	mnem[0] = '\t';
	strcpy_s(mnem+1, 99, m);
	
	char *pc = strchr(mnem, '%');
	char *star = strchr(mnem, '*');
	char *at = strchr(mnem, '@');
	char *hash = strchr(mnem, '#');
	char *and = strchr(mnem, '&');
	char *caret = strchr(mnem, '^');

	if (pc)
		*pc = xy;
	pc = strchr(mnem, '%');
	if (pc)
		*pc = xy;

	if (star)
	{
		if (rand() & 1)
		{
			memmove(star + 2, star, strlen(mnem));
			num1(star, (unsigned char)rand());
			*(star + 2) = 'h';
		}
		else
		{
			memmove(star + 2, star, strlen(mnem));
			num1dec(star, (unsigned char)rand());
		}
	}
	if (at)
	{
		memmove(at + 3, at, strlen(mnem));
		*at = (rand() & 1) ? '+' : '-';
		num1(at + 1, (unsigned char)(rand() % 127));
		*(at + 3) = 'h';
	}
	if (hash)
	{
		memmove(hash + 4, hash, strlen(mnem));
		num2(hash, (unsigned short)rand());
		*(hash + 4) = 'h';
	}
	if (and)
	{
		memmove(and + 4, and, strlen(mnem));
		num2(and, (unsigned short)rand());
		*(and + 4) = 'h';
	}
	if (caret)
	{
		memmove(caret + 3, caret, strlen(mnem));
		*caret = (rand() & 1) ? '+' : '-';
		num1(caret + 1, (unsigned char)(rand() % 127));
		*(caret + 3) = 'h';
	}
	return mnem;
}

static char *sample = {
"	ORG FEFEh\r\n"\
"	; no need to di, Z80 does this automatically\r\n"\
"	push af ; save carry flag\r\n"\
"	push bc ; save bc register\r\n"\
"\r\n"\
";set border to blue\r\n"\
"\r\n"\
"	ld a,01h; blue border\r\n"\
"	out (FEh),a; change color\r\n"\
"\r\n"\
";and wait a multiple of 48 + 176 = 224 T - States[2]\r\n"\
"\r\n"\
"	ld bc,6408h\r\n"\
"wait: nop ; 4T\r\n"\
"	nop ; 4T\r\n"\
"	nop ; 4T\r\n"\
"	dec bc ; 6T\r\n"\
"	jp nc, wait ; 10T\r\n"\
"	; 28T for each loop, so 8 iterations gets you down one scan line\r\n"\
"\r\n"\
";then change the border color to black\r\n"\
"\r\n"\
"	ld a,00h; black border\r\n"\
"		out (FEh),a; change color\r\n"\
"\r\n"\
"; restore the registers andreturn from the interrupt handler\r\n"\
"\r\n"\
"	pop bc; restore bc\r\n"\
"	pop af; restore af\r\n"\
"	ei; re - enable interrupts\r\n"\
"	reti; return\r\n"\
};

static void test_sample(void)
{
	assemble(sample);
}

int asm_tests_enabled = 1;
void test_asm(void)
{
	if (!asm_tests_enabled)
		return;

	asm1("\tld a,(hl)");
	asm1(" ld a,(hl)");
	asm1("\t \tld a,(hl);this is a comment");

	elog("[TEST] Unextended\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonics[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	elog("[TEST] CB\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsCB[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	elog("[TEST] ED\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsED[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	xy = 'x';
	elog("[TEST] DD\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsXX[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	xy = 'y';
	elog("[TEST] FD\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsXX[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	xy = 'x';
	elog("[TEST] DD CB\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsXXCB[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	xy = 'y';
	elog("[TEST] FD CB\n");
	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonicsXXCB[i]);
		elog("%-20s", mnem);
		asm1(mnem);
	}

	test_sample();
}
