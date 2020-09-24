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

	OutputDebugString("[BASIC]\n");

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

		while (--length > 0)
		{
			unsigned char c = *q++;
			if (c == 0x0E)
			{
				//FP number follows
				decodeFP(q);
				//5 bytes of floating-point number, should learn how to decode this

				length -= 5;
				q += 5;
			}
			else if (c < 32)
			{
				//non-printing character
				t += sprintf_s(t, 7, "%02X ", (int)c);
			}
			else if (c > 127 && c < 165)
			{
				//UDG etc
				t += sprintf_s(t, 7, "%02X ", (int)c);
			}
			else if (c >= 32 && c <= 127)
			{
				//ASCII (almost)
				*t++ = c;
			}
			else if (c >= 165)
			{
				//keyword
				t += sprintf_s(t, 20, "%s ", keywords[c - 165]);
			}
			else
			{
				assert(0);
			}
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
ZX81 Manual (Ch 27)
	byte 1: the exponent - its value is 128 more than the real value(+128 offset)
		(1 means 2 ^ -127, 128 means 2 ^ 0 and 255 means 2 ^ +127)

	if its value is zero, then the whole number is zero(the next 4 bytes are also 0)

	byte 2 : the MSB of the mantissa - bit 7 is the signum bit
	..
	byte 5 : the LSB of the mantissa.

ZX Spectrum Manual (Ch 24)
	To store the number in the computer, we use five bytes, as follows:

write the first eight bits of the mantissa in the second byte (we know that the first bit is 1), the second eight bits in the third byte, the third eight bits in the fourth byte and the fourth eight bits in the fifth byte;
replace the first bit in the second byte which we know is 1 by the sign: 0 for plus, 1 for minus;
write the exponent +128 in the first byte. For instance, suppose our number is 1/10
1/10 =4/5x2-3
	
	There is an alternative way of storing whole numbers between 65535 and +65535:

the first byte is 0.
the second byte is 0 for a positive number, FFh for a negative one,
the third and fourth bytes are the less and more significant bytes of the number (or the number +131072 if it is negative),
the fifth byte is 0.
	*/

	char fp[100];
	sprintf_s(fp, 100, "%02X %02X %02X %02X %02X -> ", (int)q[0], (int)q[1], (int)q[2], (int)q[3], (int)q[4]);
	OutputDebugString(fp);

	
	double answer;

	if (q[0] == 0 && (q[1] == 0 || q[1] == 0xff))
	{
		assert(q[4] == 0);
		answer = ((unsigned int)q[2] + (unsigned int)q[3] * 256) * (q[1] == 0xff ? -1.0 : 1.0);
	}
	else
	{
		//can stick it all in a double
		//a double is 1:11:53

		unsigned long long sign = ((unsigned long long)q[1] & 0x80) << 56;

		int unbiasedE = (int)q[0] - 128 - 1;//ZX fp is biased +128
		//why do we need the extra -1?
		//I think it's because of the implied 1.x in double ie. we end up with 100.1 being 2^7*1.788b2 instead of 2^7*0.788b2
		//So we compensate and make it 2^6*1.782b2

		unsigned long long biasedE = unbiasedE + 1023;//double is biased +1023

		unsigned long long exponent = biasedE<<52;
		unsigned long long mantissa;
		mantissa  = ((unsigned long long)q[1]&0x7f) << 24;
		mantissa |= ((unsigned long long)q[2]) << 16;
		mantissa |= ((unsigned long long)q[3]) << 8;
		mantissa |= ((unsigned long long)q[4]) << 0;
		
		//ZX mantissa has 31 bits, so we need to shift up 21
		mantissa <<= 21;

		//double d = 100.1;
		//unsigned long long compare = *(unsigned long long *)&d;

		unsigned long long result = sign | exponent | mantissa;
		answer = *(double *)&result;
	}
	sprintf_s(fp, 100, "%lf\n", answer);
	OutputDebugString(fp);
}

