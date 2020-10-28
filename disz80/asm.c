//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <assert.h>
#include <stdio.h>

#include "logger.h"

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
	int error;
	int position;

	unsigned char asm[4];
	int n_bytes;

	int fixup;
	char fixupname[100];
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
	return reg[0] >= 'a' && reg[0] <= 'l' && reg[1] == '\0';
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

static char is_imm8(char *mem)
{
	if (mem == NULL) return 0;
	size_t s = strlen(mem);
	char *end=NULL;
	if (mem[s-1] == 'h')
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

static unsigned char imm8(char *mem)
{
	return (unsigned char)strtol(mem, NULL, 16);
}

static char is_imm16(char *mem)
{
	if (mem == NULL) return 0;
	size_t s = strlen(mem);
	char *end = NULL;
	if (mem[s - 1] == 'h')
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

static unsigned short imm16(char *mem)
{
	return (unsigned short)strtol(mem, NULL, 16);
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
	size_t s = strlen(ref);
	if (strncmp(ref, "(ix", 3) == 0 && ref[s - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 3, s - 4);
		return is_imm8(tmp);
	}
	return 0;
}

static char is_refIYd(char *ref)
{
	if (ref == NULL) return 0;
	size_t s = strlen(ref);
	if (strncmp(ref, "(iy", 3) == 0 && ref[s - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 3, s - 4);
		return is_imm8(tmp);
	}
	return 0;
}

static char immd8(char *ref)
{
	size_t s = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 3, s - 4);
	return imm8(tmp);
}

static char is_refi8(char *ref)
{
	if (ref == NULL) return 0;
	size_t s = strlen(ref);
	if (ref[0] == '(' && ref[s - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 1, s - 2);
		return is_imm8(tmp);
	}
	return 0;
}

static unsigned char refi8(char *ref)
{
	size_t s = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 1, s - 2);
	return imm8(tmp);
}

static char is_refi16(char *ref)
{
	if (ref == NULL) return 0;
	size_t s = strlen(ref);
	if (ref[0] == '(' && ref[s - 1] == ')')
	{
		char tmp[10] = { 0 };
		strncpy_s(tmp, 10, ref + 1, s - 2);
		return is_imm16(tmp);
	}
	return 0;
}

static unsigned short refi16(char *ref)
{
	size_t s = strlen(ref);
	char tmp[10] = { 0 };
	strncpy_s(tmp, 10, ref + 1, s - 2);
	return imm16(tmp);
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
	unsigned char i8 = imm8(rst);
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
	unsigned char i8 = imm8(rst);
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

#define EMIT(x) status->asm[status->n_bytes++] = x
#define EMIT16(x) { unsigned short t = x; EMIT(t&0xff); EMIT(t>>8); }

#pragma warning(push)
#pragma warning(disable: 4100)

static void nop(DECODER *dec, ASTATE *status) { EMIT(0x00); }
static void ld(DECODER *dec, ASTATE *status)
{
	// 8-Bit Load Group
	if (is_R8(dec->dst) && is_R8(dec->src))
	{
		EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && (is_IXL(dec->src) || is_IXH(dec->src)))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && (is_IYL(dec->src) || is_IYH(dec->src)))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if ((is_IXL(dec->dst) || is_IXH(dec->dst)) && is_R8(dec->src))
	{
		EMIT(0xDD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if ((is_IXL(dec->dst) || is_IXH(dec->dst)) && is_R8(dec->src))
	{
		EMIT(0xFD); EMIT(0x40 + (R8(dec->dst) << 3) + R8(dec->src));
	}
	else if (is_R8(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if ((is_IXL(dec->dst) || is_IXH(dec->dst)) && is_imm8(dec->src))
	{
		EMIT(0xDD); EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if ((is_IYL(dec->dst) || is_IYH(dec->dst)) && is_imm8(dec->src))
	{
		EMIT(0xFD); EMIT(0x06 + (R8(dec->dst) << 3)); EMIT(imm8(dec->src));
	}
	else if (is_R8(dec->dst) && is_refHL(dec->src))
	{
		EMIT(0x46 + (R8(dec->dst) << 3));
	}
	else if (is_R8(dec->dst) && is_refIXd(dec->src))
	{
		EMIT(0xDD); EMIT(0x46+(R8(dec->dst)<<3)); EMIT(immd8(dec->dst));
	}
	else if (is_R8(dec->dst) && is_refIYd(dec->src))
	{
		EMIT(0xFD); EMIT(0x46 + (R8(dec->dst) << 3)); EMIT(immd8(dec->dst));
	}
	else if (is_refHL(dec->dst) && is_R8(dec->src))
	{
		EMIT(0x70 + R8(dec->src));
	}
	else if (is_refIXd(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xDD); EMIT(0x70 + (R8(dec->src) << 3)); EMIT(immd8(dec->src));
	}
	else if (is_refIYd(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xFD); EMIT(0x70 + (R8(dec->src) << 3)); EMIT(immd8(dec->src));
	}
	else if (is_refHL(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0x36); EMIT(imm8(dec->src));
	}
	else if (is_refIXd(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0xDD); EMIT(0x36); EMIT(immd8(dec->dst)); EMIT(imm8(dec->src));
	}
	else if (is_refIYd(dec->dst) && is_imm8(dec->src))
	{
		EMIT(0xFD); EMIT(0x36); EMIT(immd8(dec->dst)); EMIT(imm8(dec->src));
	}
	else if (is_A(dec->dst) && is_refBC(dec->src))
	{
		EMIT(0x0A);
	}
	else if (is_A(dec->dst) && is_refDE(dec->src))
	{
		EMIT(0x1A);
	}
	else if (is_A(dec->dst) && is_refi16(dec->src))
	{
		EMIT(0x3A); EMIT16(refi16(dec->src));
	}
	else if (is_refBC(dec->dst) && is_A(dec->src))
	{
		EMIT(0x02);
	}
	else if (is_refDE(dec->dst) && is_A(dec->src))
	{
		EMIT(0x12);
	}
	else if (is_refi16(dec->dst) && is_A(dec->src))
	{
		EMIT(0x32); EMIT16(refi16(dec->dst));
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
	else if (is_R16sp(dec->dst) && is_imm16(dec->src))
	{
		EMIT(0x01 + (R16(dec->dst)<<4)); EMIT16(imm16(dec->src));
	}
	else if (is_IX(dec->dst) && is_imm16(dec->src))
	{
		EMIT(0xDD); EMIT(0x21); EMIT16(imm16(dec->src));
	}
	else if (is_IY(dec->dst) && is_imm16(dec->src))
	{
		EMIT(0xFD); EMIT(0x21); EMIT16(imm16(dec->src));
	}
	else if (is_HL(dec->dst) && is_refi16(dec->src))
	{
		EMIT(0x2A); EMIT16(refi16(dec->src));
	}
	else if (is_R16sp(dec->dst) && is_refi16(dec->src))
	{
		EMIT(0xED); EMIT(0x4B + (R16(dec->dst) << 4)); EMIT16(refi16(dec->src));
	}
	else if (is_IX(dec->dst) && is_refi16(dec->src))
	{
		EMIT(0xDD); EMIT(0x2A); EMIT16(refi16(dec->src));
	}
	else if (is_IY(dec->dst) && is_refi16(dec->src))
	{
		EMIT(0xFD); EMIT(0x2A); EMIT16(refi16(dec->src));
	}
	else if (is_refi16(dec->dst) && is_HL(dec->src))
	{
		EMIT(0x22); EMIT16(refi16(dec->dst));
	}
	else if (is_refi16(dec->dst) && is_R16sp(dec->src))
	{
		EMIT(0xED); EMIT(0x43 + (R16(dec->src) << 4)); EMIT16(refi16(dec->dst))
	}
	else if (is_refi16(dec->dst) && is_IX(dec->src))
	{
		EMIT(0xDD); EMIT(0x22); EMIT16(refi16(dec->dst));
	}
	else if (is_refi16(dec->dst) && is_IY(dec->src))
	{
		EMIT(0xFD);  EMIT(0x22); EMIT16(refi16(dec->dst));
	}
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
		EMIT(0xFD); EMIT(0xF9);
	}
	else
	{
		status->error = 1;
	}
}
static char incdec(DECODER *dec, ASTATE *status, unsigned char op)
{
	if (is_R8(dec->dst))
	{
		EMIT(op + (R8(dec->dst) << 3));
	}
	else if (is_IXL(dec->dst) || is_IXH(dec->dst))
	{
		EMIT(0xDD); EMIT(op + (R8(dec->dst) << 3));
	}
	else if (is_IYL(dec->dst) || is_IYH(dec->dst))
	{
		EMIT(0xFD); EMIT(op + (R8(dec->dst) << 3));
	}
	else if (is_refHL(dec->dst))
	{
		EMIT(0x30 + op);
	}
	else if (is_refIXd(dec->dst))
	{
		EMIT(0xDD); EMIT(0x30 + op); EMIT(immd8(dec->dst));
	}
	else if (is_refIYd(dec->dst))
	{
		EMIT(0xDD); EMIT(0x30 + op); EMIT(immd8(dec->dst));
	}
	else
	{
		return 0;
	}
	return 1;
}
static void inc(DECODER *dec, ASTATE *status)
{
	if (!incdec(dec, status, 0x04))
	{
		if (is_R16sp(dec->dst))
		{
			EMIT(0x03 + (R16(dec->dst)<<4));
		}
		else if (is_IX(dec->dst))
		{
			EMIT(0xDD); EMIT(0x23);
		}
		else if (is_IY(dec->dst))
		{
			EMIT(0xFD); EMIT(0x23);
		}
		else
		{
			status->error = 1;
		}
	}
}
static void dec(DECODER *dec, ASTATE *status)
{
	if (!incdec(dec, status, 0x05))
	{
		if (is_R16sp(dec->dst))
		{
			EMIT(0x0B + (R16(dec->dst)<<4));
		}
		else if (is_IX(dec->dst))
		{
			EMIT(0xDD); EMIT(0x2B);
		}
		else if (is_IY(dec->dst))
		{
			EMIT(0xFD); EMIT(0x2B);
		}
		else
		{
			status->error = 1;
		}
	}
}
static void rlca(DECODER *dec, ASTATE *status) { EMIT(0x7); }
static void ex(DECODER *dec, ASTATE *status)
{
	if (is_DE(dec->dst) && is_HL(dec->src))
	{
		EMIT(0xEB);
	}
	else if (is_AF(dec->dst) && is_AFalt(dec->src))
	{
		EMIT(0x08);
	}
	else if (is_refSP(dec->dst) && is_HL(dec->src))
	{
		EMIT(0xE3);
	}
	else if (is_refSP(dec->dst) && is_IX(dec->src))
	{
		EMIT(0xDD); EMIT(0xE3);
	}
	else if (is_refSP(dec->dst) && is_IY(dec->src))
	{
		EMIT(0xFD); EMIT(0xE3);
	}
	else
	{
		status->error = 1;
	}
}
static void exx(DECODER *dec, ASTATE *status) { EMIT(0xD9); }
static void rrca(DECODER *dec, ASTATE *status) { EMIT(0x0F); }
static void djnz(DECODER *dec, ASTATE *status)
{
	if (is_imm8(dec->dst))
	{
		EMIT(0x10); EMIT(imm8(dec->dst));
	}
	else
	{
		status->error = 1;
	}
}
static void rla(DECODER *dec, ASTATE *status) { EMIT(0x17); }
static void rra(DECODER *dec, ASTATE *status) { EMIT(0x1F); }
static void jr(DECODER *dec, ASTATE *status)
{
	if (is_jrCC(dec->cond) && is_imm8(dec->target))
	{
		EMIT(0x20 + (jrCC(dec->cond) << 3)); EMIT16(imm8(dec->target));
	}
	else if (is_imm8(dec->cond))
	{
		EMIT(0x18); EMIT16(imm8(dec->cond));
	}
	else
	{
		status->error = 1;
	}
}
static void daa(DECODER *dec, ASTATE *status) { EMIT(0x27); }
static void cpl(DECODER *dec, ASTATE *status) { EMIT(0x2F); }
static void scf(DECODER *dec, ASTATE *status) { EMIT(0x37); }
static void ccf(DECODER *dec, ASTATE *status) { EMIT(0x3F); }
static void halt(DECODER *dec, ASTATE *status) { EMIT(0x76); }
static char alu8(DECODER *dec, ASTATE *status, unsigned char op)
{
	//remove explicit A dst
	if (is_A(dec->dst) && dec->src && (is_R8(dec->src) || is_imm8(dec->src) || is_refHL(dec->src) || is_refIXd(dec->src) || is_refIYd(dec->src)))
		dec->dst = dec->src;

	if (is_R8(dec->dst))
	{
		EMIT(0x80 + op + R8(dec->dst));
	}
	else if (is_refHL(dec->dst))
	{
		EMIT(0x86 + op);
	}
	else if (is_IX(dec->dst))
	{
		EMIT(0xDD); EMIT(op + R8(dec->dst));
	}
	else if (is_IY(dec->dst))
	{
		EMIT(0xFD); EMIT(op + R8(dec->dst));
	}
	else if (is_imm8(dec->dst))
	{
		EMIT(0xC6 + op); EMIT(imm8(dec->dst));
	}
	else if (is_refIXd(dec->dst))
	{
		EMIT(0xDD); EMIT(0x86 + op); EMIT(immd8(dec->dst));
	}
	else if (is_refIYd(dec->dst))
	{
		EMIT(0xFD); EMIT(0x86 + op); EMIT(immd8(dec->dst));
	}
	else
	{
		return 0;
	}
	return 1;
}
static void add(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x0 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(dec->dst) && is_R16sp(dec->src))
		{
			EMIT(0x09 + (R16(dec->src)<<4));
		}
		else if (is_IX(dec->dst) && is_R16ix(dec->src))
		{
			EMIT(0xDD); EMIT(0x09 + (R16(dec->src) << 4));
		}
		else if (is_IY(dec->dst) && is_R16iy(dec->src))
		{
			EMIT(0xFD); EMIT(0x09 + (R16(dec->src) << 4));
		}
		else
		{
			status->error = 1;
		}
	}
}
static void adc(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x1 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(dec->dst) && is_R16sp(dec->src))
		{
			EMIT(0xED); EMIT(0x4A + (R16(dec->src) << 4));
		}
		else
		{
			status->error = 1;
		}
	}
}
static void sub(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x2 << 3))
		status->error = 1;
}
static void sbc(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x3 << 3))
	{
		// 16-Bit Arithmetic Group
		if (is_HL(dec->dst) && is_R16sp(dec->src))
		{
			EMIT(0xED); EMIT(0x42 + (R16(dec->src) << 4));
		}
		else
		{
			status->error = 1;
		}
	}
}
static void and(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x4 << 3))
		status->error = 1;
}
static void xor(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x5 << 3))
		status->error = 1;
}
static void or(DECODER * dec, ASTATE * status)
{
	if (!alu8(dec, status, 0x6 << 3))
		status->error = 1;
}
static void cp(DECODER *dec, ASTATE *status)
{
	if (!alu8(dec, status, 0x7 << 3))
		status->error = 1;
}
static void ret(DECODER *dec, ASTATE *status)
{
	if (is_callCC(dec->cond))
	{
		EMIT(0xC0 + (callCC(dec->cond)<<3));
	}
	else
	{
		EMIT(0xC9);
	}
}
static void pop(DECODER *dec, ASTATE *status)
{
	if (is_R16af(dec->dst))
	{
		EMIT(0xC1 + (R16(dec->dst) << 4));
	}
	else if (is_IX(dec->dst))
	{
		EMIT(0xDD); EMIT(0xE1);
	}
	else if (is_IY(dec->dst))
	{
		EMIT(0xFD); EMIT(0xE1);
	}
	else
	{
		status->error = 1;
	}
}
static void jp(DECODER *dec, ASTATE *status)
{
	if (is_callCC(dec->cond) && is_imm16(dec->target))
	{
		EMIT(0xC2 + (callCC(dec->cond) << 3)); EMIT16(imm16(dec->target));
	}
	else if (is_imm16(dec->cond))
	{
		EMIT(0xC3); EMIT16(imm16(dec->cond));
	}
	else if (is_refHL(dec->cond))
	{
		EMIT(0xE9);
	}
	else if (is_refIX(dec->cond))
	{
		EMIT(0xDD);
		EMIT(0xE9);
	}
	else if (is_refIY(dec->cond))
	{
		EMIT(0xFD);
		EMIT(0xE9);
	}
	else
	{
		status->error = 1;
	}
}
static void call(DECODER *dec, ASTATE *status)
{
	if (is_callCC(dec->cond) && is_imm16(dec->target))
	{
		EMIT(0xC4 + (callCC(dec->cond) << 3)); EMIT16(imm16(dec->target));
	}
	else if (is_imm16(dec->cond))
	{
		EMIT(0xCD); EMIT16(imm16(dec->cond));
	}
	else
	{
		status->error = 1;
	}
}
static void push(DECODER *dec, ASTATE *status)
{
	if (is_R16af(dec->dst))
	{
		EMIT(0xC5 + (R16(dec->dst) << 4));
	}
	else if (is_IX(dec->dst))
	{
		EMIT(0xDD); EMIT(0xE5);
	}
	else if (is_IY(dec->dst))
	{
		EMIT(0xFD); EMIT(0xE5);
	}
	else
	{
		status->error = 1;
	}
}
static void rst(DECODER *dec, ASTATE *status)
{
	if (is_rstN(dec->dst))
	{
		EMIT(0xC7 + (rstN(dec->dst)<<3));
	}
	else
	{
		status->error = 1;
	}
}

static void in(DECODER *dec, ASTATE *status){
	
	if (is_A(dec->dst) && is_refi8(dec->src))
	{
		EMIT(0xDB); EMIT(refi8(dec->src));
	}
	else if (is_R8(dec->dst) && is_refC(dec->src))
	{
		EMIT(0xED); EMIT(0x40 + (R8(dec->dst) << 3));
	}
	else if (is_F(dec->dst) && is_refi8(dec->dst))
	{
		EMIT(0xED); EMIT(0x70);
	}
	else
	{
		status->error = 1;
	}
}

static void out(DECODER *dec, ASTATE *status)
{
	if (is_refi8(dec->dst) && is_A(dec->src))
	{
		EMIT(0xD3); EMIT(refi8(dec->dst));
	}
	else if (is_refC(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xED); EMIT(0x41+(R8(dec->src)<<3));
	}
	else if (is_refC(dec->dst) && is_imm8(dec->src) && imm8(dec->src) == 0)
	{
		EMIT(0xED); EMIT(0x71);
	}
	else
	{
		status->error = 1;
	}
}
static void di(DECODER *dec, ASTATE *status) { EMIT(0xF3); }
static void ei(DECODER *dec, ASTATE *status) { EMIT(0xFB); }
static void alushift(DECODER *dec, ASTATE *status, unsigned char op)
{
	if (is_R8(dec->dst))
	{
		EMIT(0xCB); EMIT(0x00 + op + R8(dec->dst));
	}
	else if (is_refHL(dec->dst))
	{
		EMIT(0xCB); EMIT(0x06 + op + R8(dec->dst));
	}
	else if (is_refIXd(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->dst)); EMIT(op+R8(dec->src));
	}
	else if (is_refIYd(dec->dst) && is_R8(dec->src))
	{
		EMIT(0xFD); EMIT(0xCB); EMIT(immd8(dec->dst)); EMIT(op+R8(dec->src));
	}
	else if (is_refIXd(dec->dst))
	{
		EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->dst)); EMIT(0x06 + op);
	}
	else if (is_refIYd(dec->dst))
	{
		EMIT(0xFD); EMIT(0xCB); EMIT(immd8(dec->dst)); EMIT(0x06 + op);
	}
	else
	{
		status->error = 1;
	}
}
static void rlc(DECODER *dec, ASTATE *status) { alushift(dec, status, 0 << 3); }
static void rl(DECODER *dec, ASTATE *status) { alushift(dec, status, 2 << 3); }
static void rrc(DECODER *dec, ASTATE *status){ alushift(dec, status, 1 << 3); }
static void rr(DECODER *dec, ASTATE *status){ alushift(dec, status, 3 << 3); }
static void sla(DECODER *dec, ASTATE *status){ alushift(dec, status, 4 << 3); }
static void sll(DECODER *dec, ASTATE *status) { alushift(dec, status, 6 << 3); }
static void sra(DECODER *dec, ASTATE *status){ alushift(dec, status, 5 << 3); }
static void srl(DECODER *dec, ASTATE *status){ alushift(dec, status, 7 << 3); }
static void bit(DECODER *dec, ASTATE *status){

	if (is_bitN(dec->dst))
	{
		if (is_R8(dec->src))
		{
			EMIT(0xCB); EMIT(0x40 + (bitN(dec->dst) << 3) + R8(dec->src));
		}
		else if (is_refHL(dec->src))
		{
			EMIT(0xCB); EMIT(0x46 + (bitN(dec->dst) << 3));
		}
		else if (is_refIXd(dec->src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(0x46 + (bitN(dec->dst) << 3));
		}
		else if (is_refIYd(dec->src))
		{
			EMIT(0xFD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(0x46 + (bitN(dec->dst) << 3));
		}
		else
		{
			status->error = 1;
		}
	}
	else
	{
		status->error = 1;
	}
}
static void resset(DECODER *dec, ASTATE *status, unsigned char op)
{
	if (is_bitN(dec->dst))
	{
		if (is_R8(dec->src))
		{
			EMIT(0xCB); EMIT(op + (bitN(dec->dst) << 3) + R8(dec->src));
		}
		else if (is_refHL(dec->src))
		{
			EMIT(0xCB); EMIT(op + (bitN(dec->dst) << 3) + 6);
		}
		else if (is_refIXd(dec->src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(op + (bitN(dec->dst) << 3) + R8(dec->extra));
		}
		else if (is_refIYd(dec->src) && is_R8(dec->extra))
		{
			EMIT(0xFD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(op + (bitN(dec->dst) << 3) + R8(dec->extra));
		}
		else if (is_refIXd(dec->src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(op + (bitN(dec->dst) << 3) + 0x06);
		}
		else if (is_refIYd(dec->src))
		{
			EMIT(0xDD); EMIT(0xCB); EMIT(immd8(dec->src)); EMIT(op + (bitN(dec->dst) << 3) + 0x06);
		}
		else
		{
			status->error = 1;
		}
	}
	else
	{
		status->error = 1;
	}
}
static void res(DECODER *dec, ASTATE *status) { resset(dec, status, 0x2 << 6); }
static void set(DECODER *dec, ASTATE *status) { resset(dec, status, 0x3 << 6); }
static void neg(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0x44); }
static void reti(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0x4D); }
static void retn(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0x45); }
static void im(DECODER *dec, ASTATE *status)
{
	if (is_imm8(dec->dst) && imm8(dec->dst)<3)
	{
		EMIT(0xED);
		unsigned char i8 = imm8(dec->dst);
		if (i8 == 0) EMIT(0x46);
		else if (i8 == 1) EMIT(0x56);
		else if (i8 == 2) EMIT(0x5E);
	}
	else
	{
		status->error = 1;
	}
}
static void ldi(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xA0); }
static void cpi(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xA1); }
static void ini(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0xA2); }
static void outi(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xA3); }
static void ldd(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xA8); }
static void cpd(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xA9); }
static void ind(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xAA); }
static void outd(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xAB); }
static void ldir(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB0); }
static void cpir(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB1); }
static void inir(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB2); }
static void otir(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB3); }
static void lddr(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB8); }
static void cpdr(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xB9); }
static void indr(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xBA); }
static void otdr(DECODER *dec, ASTATE *status){ EMIT(0xED); EMIT(0xBB); }
static void rld(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0x6F); }
static void rrd(DECODER *dec, ASTATE *status) { EMIT(0xED); EMIT(0x67); }
static void defb(DECODER *dec, ASTATE *status)
{
	if (is_imm8(dec->dst))
	{
		EMIT(imm8(dec->dst));
	}
	else
	{
		status->error = 1;
	}
}
static void defw(DECODER *dec, ASTATE *status)
{
	if (is_imm16(dec->dst))
	{
		EMIT16(imm16(dec->dst));
	}
	else
	{
		status->error = 1;
	}
}
static void org(DECODER *dec, ASTATE *status) {}
#pragma warning (pop)

typedef struct
{
	const char *op;
	void (*fn)(DECODER *, ASTATE *);
} PARSER;

static const PARSER parsers[] =
{
	{"nop",nop},
	{"ld",ld},
	{"inc",inc},
	{"dec",dec},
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
	{"defb", defb},
	{"defw", defw},
	{"org", org},
	{NULL,NULL}
};

static int asm(char *ins)
{
	char tmp[100];
	char *ctx=NULL;
	strcpy_s(tmp, 100, ins);
	char *c = strchr(tmp, ';');
	if (c) *c = '\0';

	DECODER decode = { 0 };

	const char *sep = " ,;\t\r\n";

	char *bits = strtok_s(tmp, sep, &ctx);

	int bitidx = 0;
	//elog("input: %s\n", ins);
	while (bits != NULL && bitidx < 4)
	{
		decode.bits[bitidx++] = bits;

		//elog("%s\n", bits);
		bits = strtok_s(NULL,sep, &ctx);
	}
	//elog("\n\n");

	ASTATE status = { 0 };
	const PARSER *p = parsers;
	while (p->fn != NULL)
	{
		if (decode.ins && strcmp(p->op, decode.ins) == 0)
		{
			p->fn(&decode, &status);
			break;
		}
		p++;
	}
	if (p->fn == NULL)
	{
		elog("error, unknown op %s\n", ins);
		return 1;
	}
	else if (status.error)
	{
		elog("############# error %d\n", status.error, status.position);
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

static const char *const mnemonics[256] =
{
	"nop", "ld bc,#", "ld (bc),a", "inc bc", "inc b", "dec b", "ld b,*", "rlca",
	"ex af,af'", "add hl,bc", "ld a,(bc)", "dec bc", "inc c", "dec c", "ld c,*", "rrca",
	"djnz @", "ld de,#", "ld (de),a", "inc de", "inc d", "dec d", "ld d,*", "rla",
	"jr @", "add hl,de", "ld a,(de)", "dec de", "inc e", "dec e", "ld e,*", "rra",
	"jr nz,@", "ld hl,#", "ld (#),hl", "inc hl", "inc h", "dec h", "ld h,*", "daa",
	"jr z,@", "add hl,hl", "ld hl,(#)", "dec hl", "inc l", "dec l", "ld l,*", "cpl",
	"jr nc,@", "ld sp,#", "ld (#),a", "inc sp", "inc (hl)", "dec (hl)", "ld (hl),*", "scf",
	"jr c,@", "add hl,sp", "ld a,(#)", "dec sp", "inc a", "dec a", "ld a,*", "ccf",
	"ld b,b", "ld b,c", "ld b,d", "ld b,e", "ld b,h", "ld b,l", "ld b,(hl)", "ld b,a",
	"ld c,b", "ld c,c", "ld c,d", "ld c,e", "ld c,h", "ld c,l", "ld c,(hl)", "ld c,a",
	"ld d,b", "ld d,c", "ld d,d", "ld d,e", "ld d,h", "ld d,l", "ld d,(hl)", "ld d,a",
	"ld e,b", "ld e,c", "ld e,d", "ld e,e", "ld e,h", "ld e,l", "ld e,(hl)", "ld e,a",
	"ld h,b", "ld h,c", "ld h,d", "ld h,e", "ld h,h", "ld h,l", "ld h,(hl)", "ld h,a",
	"ld l,b", "ld l,c", "ld l,d", "ld l,e", "ld l,h", "ld l,l", "ld l,(hl)", "ld l,a",
	"ld (hl),b", "ld (hl),c", "ld (hl),d", "ld (hl),e", "ld (hl),h", "ld (hl),l", "halt", "ld (hl),a",
	"ld a,b", "ld a,c", "ld a,d", "ld a,e", "ld a,h", "ld a,l", "ld a,(hl)", "ld a,a",
	"add b", "add c", "add d", "add e", "add h", "add l", "add (hl)", "add a",
	"adc b", "adc c", "adc d", "adc e", "adc h", "adc l", "adc (hl)", "adc a",
	"sub b", "sub c", "sub d", "sub e", "sub h", "sub l", "sub (hl)", "sub a",
	"sbc b", "sbc c", "sbc d", "sbc e", "sbc h", "sbc l", "sbc (hl)", "sbc a",
	"and b", "and c", "and d", "and e", "and h", "and l", "and (hl)", "and a",
	"xor b", "xor c", "xor d", "xor e", "xor h", "xor l", "xor (hl)", "xor a",
	"or b", "or c", "or d", "or e", "or h", "or l", "or (hl)", "or a",
	"cp b", "cp c", "cp d", "cp e", "cp h", "cp l", "cp (hl)", "cp a",
	"ret nz", "pop bc", "jp nz,&", "jp &",      "call nz,&", "push bc", "add *", "rst 00h",
	"ret z",  "ret",    "jp z,&",  "pfx_cb",    "call z,&", "call &", "adc *", "rst 08h",
	"ret nc", "pop de", "jp nc,&", "out (*),a", "call nc,&", "push de", "sub *", "rst 10h",
	"ret c",  "exx",    "jp c,&",  "in a,(*)",  "call c,&", "pfx_dd", "sbc *", "rst 18h",
	"ret po", "pop hl", "jp po,&", "ex (sp),hl","call po,&", "push hl", "and *", "rst 20h",
	"ret pe", "jp (hl)","jp pe,&", "ex de,hl",  "call pe,&", "pfx_ed", "xor *", "rst 28h",
	"ret p",  "pop af",  "jp p,&", "di",        "call p,&", "push af", "or *", "rst 30h",
	"ret m",  "ld sp,hl","jp m,&", "ei",        "call m,&", "pfx_fd", "cp *", "rst 38h"
};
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

static char *pad(const char *m)
{
// % - IX or IY
// * - immediate byte
// @ - immediate byte offset
// # - immediate word (load)
// & - immediate word (call/jump)
// ^ - immediate byte offset from IX/IY
	static char mnem[100];
	strcpy_s(mnem, 100, m);
	
	char *pc = strchr(mnem, '%');
	char *star = strchr(mnem, '*');
	char *at = strchr(mnem, '@');
	char *hash = strchr(mnem, '#');
	char *and = strchr(mnem, '&');
	char *caret = strchr(mnem, '^');

	if (pc)
		*pc = (rand()&1)?'x':'y';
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

void test_asm(void)
{
	asm("\tld a,(hl)");
	asm("ld a,(hl)");
	asm("ld a,(hl);this is a comment");

	for (int i = 0; i < 256; i++)
	{
		char *mnem = pad(mnemonics[i]);
		elog("%-20s", mnem);
		asm(mnem);
	}
}
