//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <windows.h>

#include <math.h>
#include <stdio.h>
#include <assert.h>

#include "basic.h"
#include "machine.h"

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

	/*
	2bytes line number (Big Endian)
	2bytes length of text (Little Endian) (including Enter)
	text
	Enter
	*/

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

				length -= 5;
				q += 5;
			}
			else if (c < 32)
			{
				//non-printing character
				t += sprintf_s(t, 7, "%02X ", (int)c);
			}
			else if (c == 96)
			{
				// £
				t += sprintf_s(t, 7, "\xa3");
			}
			else if (c == 127)
			{
				// ©
				t += sprintf_s(t, 7, "\xa9");
			}
			else if (c >= 32 && c < 128)
			{
				//ASCII (almost)
				*t++ = c;
			}
			else if (c >= 128 && c < 144)
			{
				//block gfx
				const unsigned short gfx[16] = { ' ', 0x259d, 0x2598, 0x2580, 0x2597, 0x2590, 0x259a, 0x259c, 0x2596, 0x259e, 0x258d, 0x259b, 0x2583, 0x259f, 0x2599, 0x2588 };
				t += WideCharToMultiByte(CP_UTF8, 0, &gfx[c - 128], 1, t, 10, NULL, FALSE);
			}
			else if (c >= 144 && c < 165)
			{
				//21 x UDG A-U
				t += sprintf_s(t, 7, "%c", c-144+'A');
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

double decodeFP(unsigned char *q)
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

	//char fp[100];
	//sprintf_s(fp, 100, "%02X %02X %02X %02X %02X -> ", (int)q[0], (int)q[1], (int)q[2], (int)q[3], (int)q[4]);
	//OutputDebugString(fp);

	double answer;

	if (q[0] == 0 && (q[1] == 0 || q[1] == 0xff))
	{
		//assert(q[4] == 0);
		if (q[4] != 0)
			answer = NAN;
		else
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

	//sprintf_s(fp, 100, "%lf\n", answer);
	//OutputDebugString(fp);

	return answer;
}

typedef struct
{
	char size;
	unsigned short address;
	const char *const name;
	const char *const description;
} SYSVAR;

static const SYSVAR sysvars[] = {
	{8, 23552, "KSTATE", "Used in reading the keyboard."},
	{1, 23560, "LAST_K", "Stores newly pressed key."},
	{1, 23561, "REPDEL", "Time (in 50ths of a second in 60ths of a second in N.America) that a key must be held down before it repeats. This starts off at 35, but you can POKE in other values."},
	{1, 23562, "REPPER", "Delay (in 50ths of a second in 60ths of a second in N.America) between successive repeats of a key held down : initially 5."},
	{2, 23563, "DEFADD", "Address of arguments of user defined function if one is being evaluated; otherwise 0."},
	{1, 23565, "K_DATA", "Stores 2nd byte of colour controls entered from keyboard."},
	{2, 23566, "TVDATA", "Stores bytes of colour, AT and TAB controls going to television."},
	{38, 23568, "STRMS", "Addresses of channels attached to streams."},
	{2, 23606, "CHARS", "256 less than address of character set (which starts with space and carries on to the copyright symbol). Normally in ROM, but you can set up your own in RAM andmake CHARS point to it."},
	{1, 23608, "RASP", "Length of warning buzz."},
	{1, 23609, "PIP", "Length of keyboard click."},
	{1, 23610, "ERR_NR", "1 less than the report code. Starts off at 255 (for 1) so PEEK 23610 gives 255."},
	{1, 23611, "FLAGS", "Various flags to control the BASIC system."},
	{1, 23612, "TV_FLAG", "Flags associated with the television."},
	{2, 23613, "ERR_SP", "Address of item on machine stack to be used as error return."},
	{2, 23615, "LIST_SP", "Address of return address from automatic listing."},
	{1, 23617, "MODE", "Specifies K, L, C, E or G cursor."},
	{2, 23618, "NEWPPC", "Line to be jumped to."},
	{1, 23620, "NSPPC", "Statement number in line to be jumped to. Poking first NEWPPC and then NSPPC forces a jump to a specified statement in a line."},
	{2, 23621, "PPC", "Line number of statement currently being executed."},
	{1, 23623, "SUBPPC", "Number within line of statement being executed."},
	{1, 23624, "BORDCR", "Border colour * 8; also contains the attributes normally used for the lower half of the screen."},
	{2, 23625, "E_PPC", "Number of current line (with program cursor)."},
	{2, 23627, "VARS", "Address of variables."},
	{2, 23629, "DEST", "Address of variable in assignment."},
	{2, 23631, "CHANS", "Address of channel data."},
	{2, 23633, "CURCHL", "Address of information currently being used for input and output."},
	{2, 23635, "PROG", "Address of BASIC program."},
	{2, 23637, "NXTLIN", "Address of next line in program."},
	{2, 23639, "DATADD", "Address of terminator of last DATA item."},
	{2, 23641, "E_LINE", "Address of command being typed in."},
	{2, 23643, "K_CUR", "Address of cursor."},
	{2, 23645, "CH_ADD", "Address of the next character to be interpreted : the character after the argument of PEEK, or the NEWLINE at the end of a POKE statement."},
	{2, 23647, "X_PTR", "Address of the character after the ? marker."},
	{2, 23649, "WORKSP", "Address of temporary work space."},
	{2, 23651, "STKBOT", "Address of bottom of calculator stack."},
	{2, 23653, "STKEND", "Address of start of spare space."},
	{1, 23655, "BREG", "Calculator's b register."},
	{2, 23656, "MEM", "Address of area used for calculator's memory. (Usually MEMBOT, but not always.)"},
	{1, 23658, "FLAGS2", "More flags."},
	{1, 23659, "DF_SZ", "The number of lines (including one blank line) in the lower part of the screen."},
	{2, 23660, "S_TOP", "The number of the top program line in automatic listings."},
	{2, 23662, "OLDPPC", "Line number to which CONTINUE jumps."},
	{1, 23664, "OSPCC", "Number within line of statement to which CONTINUE jumps."},
	{1, 23665, "FLAGX", "Various flags."},
	{2, 23666, "STRLEN", "Length of string type destination in assignment."},
	{2, 23668, "T_ADDR", "Address of next item in syntax table (very unlikely to be useful)."},
	{2, 23670, "SEED", "The seed for RND. This is the variable that is set by RANDOMIZE."},
	{3, 23672, "FRAMES", "3 byte (least significant first), frame counter. Incremented every 20ms. See Chapter 18."},
	{2, 23675, "UDG", "Address of 1st user defined graphic. You can change this for instance to save space by having fewer user defined graphics."},
	{1, 23677, "COORDS", "x - coordinate of last point plotted."},
	{1, 23678, "COORDS", "y - coordinate of last point plotted."},
	{1, 23679, "P_POSN", "33 column number of printer position."},
	{2, 23680, "PR_CC", "Full address of next position for LPRINT to print at (in ZX printer buffer). Legal values 5B00 - 5B1F.[Not used in 128K mode or when certain peripherals are attached]."},
	{2, 23682, "ECHO_E", "33 column number and 24 line number (in lower half) of end of input buffer."},
	{2, 23684, "DF_CC", "Address in display file of PRINT position."},
	{2, 23686, "DFCCL", "Like DF CC for lower part of screen."},
	{1, 23688, "S_POSN", "33 column number for PRINT position."},
	{1, 23689, "S_POSN", "24 line number for PRINT position."},
	{2, 23690, "SPOSNL", "Like S POSN for lower part."},
	{1, 23692, "SCR_CT", "Counts scrolls : it is always 1 more than the number of scrolls that will be done before stopping with scroll ? If you keep poking this with a number bigger than 1 (say 255), the screen will scroll on and on without asking you."},
	{1, 23693, "ATTR_P", "Permanent current colours, etc (as set up by colour statements)."},
	{1, 23694, "MASK_P", "Used for transparent colours, etc. Any bit that is 1 shows that the corresponding attribute bit is taken not from ATTR P, but from what is already on the screen."},
	{1, 23695, "ATTR_T", "Temporary current colours, etc (as set up by colour items)."},
	{1, 23696, "MASK_T", "Like MASK P, but temporary."},
	{1, 23697, "P_FLAG", "More flags."},
	{30, 23698, "MEMBOT", "Calculator's memory area; used to store numbers that cannot conveniently be put on the calculator stack."},
	{2, 23728, "NMIADD", "This is the address of a user supplied NMI address which is read by the standard ROM when a peripheral activates the NMI."
						//"\r\n"
						//"Probably intentionally disabled so that the effect is to perform a reset if both locations hold zero, but do nothing if the locations hold a non - zero value.\r\n"
						//"Interface 1's with serial number greater than 87315 will initialize these locations to 0 and 80 to allow the RS232 "T" channel to use a variable line width. 23728 is the current print position and 23729 the width - default 80."
						},
	{2, 23730, "RAMTOP", "Address of last byte of BASIC system area."},
	{2, 23732, "P_RAMT", "Address of last byte of physical RAM."},
};

static char sysvartxt[100000];

char *get_sysvars(void)
{
	char *t = sysvartxt;

	const SYSVAR * sv = sysvars;
	for (int i = 0; i < sizeof sysvars / sizeof * sysvars; i++, sv++)
	{
		if (sv->size == 1)
			t += sprintf_s(t, 1000, "%-7s %5d   %02X (%5d) %s", sv->name, sv->address, peek_fast(sv->address), peek_fast(sv->address), sv->description);
		else if (sv->size == 2)
			t += sprintf_s(t, 1000, "%-7s %5d %04X (%5d) %s", sv->name, sv->address, peek_fastw(sv->address), peek_fastw(sv->address), sv->description);
		else if (sv->size == 3)
			t += sprintf_s(t, 1000, "%-7s %5d   (%8u) %s", sv->name, sv->address, (unsigned int)peek_fastw(sv->address) + 65536 * (unsigned int)peek_fast(sv->address+2), sv->description);
		else
			t += sprintf_s(t, 1000, "%-7s %5d              %s", sv->name, sv->address, sv->description);
		t += sprintf_s(t, 10, "\r\n");
	}

	return sysvartxt;
}