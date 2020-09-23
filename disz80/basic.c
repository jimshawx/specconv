//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <windows.h>

#include <stdio.h>
#include <assert.h>

#include "basic.h"
#include "machine.h"

static void decodeFP(unsigned char *q);

static char basic[200000];
extern MACHINE machine;

const char *const keywords[255 - 165 + 1] = {
"RND",
"INKEY$",
"PI",
"FN",
"POINT",
"SCREEN$",
"ATTR",
"AT",
"TAB",
"VAL$",
"CODE",
"VAL",
"LEN",
"SIN",
"COS",
"TAN",
"ASN",
"ACS",
"ATN",
"LN",
"EXP",
"INT",
"SOR",
"SGN",
"ABS",
"PEEK",
"IN",
"USR",
"STR$",
"CHR$",
"NOT",
"BIN",
"OR",
"AND",
"<=",
">=",
"<>",
"LINE",
"THEN",
"TO",
"STEP",
"DEF FN",
"CAT",
"FORMAT",
"MOVE",
"ERASE",
"OPEN #",
"CLOSE #",
"MERGE",
"VERIFY",
"BEEP",
"CIRCLE",
"INK",
"PAPER",
"FLASH",
"BRIGHT",
"INVERSE",
"OVER",
"OUT",
"LPRINT",
"LLIST",
"STOP",
"READ",
"DATA",
"RESTORE",
"NEW",
"BORDER",
"CONTINUE",
"DIM",
"REM",
"FOR",
"GO TO",
"GO SUB",
"INPUT",
"LOAD",
"LIST",
"LET",
"PAUSE",
"NEXT",
"POKE",
"PRINT",
"PLOT",
"RUN",
"SAVE",
"RANDOMIZE",
"IF",
"CLS",
"DRAW",
"CLEAR",
"RETURN",
"COPY"
};

char *update_basic(void)
{
	unsigned short PROG = peek_fastw(23635);
	unsigned short VARS = peek_fastw(23627);
	unsigned char *program = peeka_fast(PROG);
	unsigned char *variables = peeka_fast(VARS);

	if (program == NULL || variables == NULL || variables <= program)
	{
		basic[0] = '\0';
		return basic;
	}

	//2bytes line number (Big Endian)
	//2bytes length of text (Little Endian) (including Enter)
	//text
	//Enter

	unsigned char *p = program;
	char *t = basic;
	while (p < variables)
	{
		unsigned char *q = p + 4;

		int line = p[0] * 256 + p[1];
		int length = p[2] + p[3] * 256;
		p += length + 4;

		t += sprintf_s(t, 7 , "%4d ", line);

		while (--length>0)
		{
			unsigned char c = *q++;
			if (c == 0x0E)//FP number follows
			{
				decodeFP(q);
				//5 bytes of floating-point number, should learn how to decode this
				
				length -= 5;
				q += 5;
			}
			else if (c < 32)//non-printing character
				t += sprintf_s(t, 7, "%02X ", (int)c);
			if (c > 127 && c < 165)//UDG etc
				t += sprintf_s(t, 7, "%02X ", (int)c);
			else if (c >= 32 && c <= 127)//ASCII (almost)
				*t++ = c;
			else if (c >= 165)//keyword
				t += sprintf_s(t, 20, "%s ", keywords[c - 165]);
		}
		*t++ = '\r';
		*t++ = '\n';
		*t = '\0';
	}

	return basic;
}

static void decodeFP(unsigned char *q)
{
	/*
	byte 1: the exponent - its value is 128 more than the real value(+128 offset)
		(1 means 2 ^ -127, 128 means 2 ^ 0 and 255 means 2 ^ +127)

	if its value is zero, then the whole number is zero(the next 4 bytes are also 0)

	byte 2 : the MSB of the mantissa - bit 7 is the signum bit
	..
	byte 5 : the LSB of the mantissa.
	*/

	char fp[100];
	sprintf_s(fp, 100, "%02X %02X %02X %02X %02X\n", (int)q[0], (int)q[1], (int)q[2], (int)q[3], (int)q[4]);
	OutputDebugString(fp);

	if (q[0] == 0)
	{
		/*assert(q[1] == 0);
		assert(q[2] == 0);
		assert(q[3] == 0);
		assert(q[4] == 0);*/

		sprintf_s(fp, 100, "0.0\n");
	}
	else
	{
		//can stick it all in a double
		//a double is 1:11:53

		unsigned long long sign = ((unsigned long long)q[1] & 0x80) << 56;

		int unbiasedE = ((signed char)q[0]) - 128;//now 8 bit signed
		unbiasedE <<= 3;//now 11 bit signed
		unsigned long long biasedE = unbiasedE + 1023;//now 11 bit unsigned

		unsigned long long exponent = biasedE<<52;
		unsigned long long mantissa;
		mantissa  = ((unsigned long long)q[1]&0x7f) << 24;
		mantissa |= ((unsigned long long)q[2]) << 16;
		mantissa |= ((unsigned long long)q[3]) << 8;
		mantissa |= ((unsigned long long)q[4]) << 0;
		
		//b has 31 bits, so we need to shift up 22
		mantissa <<= 21;

		unsigned long long result = sign | exponent | mantissa;
		double d;
		d = *(double *)&result;
		sprintf_s(fp, 100, "%lf\n", d);
	}

	OutputDebugString(fp);
}

