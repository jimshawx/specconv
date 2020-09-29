//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <windows.h>

#include <math.h>
#include <stdio.h>
#include <assert.h>
#include <ctype.h>

#include "basic.h"
#include "machine.h"

static char basic[200000];
extern MACHINE machine;

typedef struct
{
	const char *const name;
	const char *const program;
} KEYWORD;

//b - bracketed pair
//p - unbracketed pair
//n - numeric
//o - operator
KEYWORD keywords[255 - 165 + 1] = {
	{"RND",""},
	{"INKEY$",""},
	{"PI",""},
	{"FN",""},
	{"POINT","b"},
	{"SCREEN$","b"},
	{"ATTR","b"},
	{"AT","p"},
	{"TAB","n"},
	{"VAL$","s"},
	{"CODE","s"},
	{"VAL","s"},
	{"LEN","s"},
	{"SIN","n"},
	{"COS","n"},
	{"TAN","n"},
	{"ASN","n"},
	{"ACS","n"},
	{"ATN","n"},
	{"LN","n"},
	{"EXP","n"},
	{"INT","n"},
	{"SOR","n"},
	{"SGN","n"},
	{"ABS","n"},
	{"PEEK","p"},
	{"IN","n"},
	{"USR","n"},
	{"STR$","n"},
	{"CHR$","n"},
	{"NOT","n"},
	{"BIN","n"},
	{"OR","o"},
	{"AND","o"},
	{"<=","o"},
	{">=","o"},
	{"<>","o"},
	{"LINE",""},
	{"THEN",""},
	{"TO",""},
	{"STEP",""},
	{"DEF FN","5"},
	{"CAT",""},
	{"FORMAT","A"},
	{"MOVE","A,A"},
	{"ERASE","A"},
	{"OPEN #","6,A"},
	{"CLOSE #","6"},
	{"MERGE","B"},
	{"VERIFY","B"},
	{"BEEP","8"},
	{"CIRCLE","95"},
	{"INK","7"},
	{"PAPER","7"},
	{"FLASH","7"},
	{"BRIGHT","7"},
	{"INVERSE","7"},
	{"OVER","7"},
	{"OUT","8"},
	{"LPRINT","5"},
	{"LLIST","5"},
	{"STOP",""},
	{"READ","5"},
	{"DATA","5"},
	{"RESTORE","3"},
	{"NEW",""},
	{"BORDER","6"},
	{"CONTINUE",""},
	{"DIM","5"},
	{"REM","Y"},//modified
	{"FOR","4=6TO6Z"},//modified
	{"GO TO","6"},
	{"GO SUB","6"},
	{"INPUT","5"},
	{"LOAD","B"},
	{"LIST","5"},
	{"LET","1=2"},
	{"PAUSE","6"},
	{"NEXT","4"},
	{"POKE","8"},
	{"PRINT","5"},
	{"PLOT","9"},
	{"RUN","3"},
	{"SAVE","B"},
	{"RANDOMIZE","3"},
	{"IF","6THENX"},//modified
	{"CLS",""},
	{"DRAW","95"},
	{"CLEAR","3"},
	{"RETURN",""},
	{"COPY", ""}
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

	/*
	{
		char tm[10];
		//unsigned short STKEND = peek_fastw(23653);
		//unsigned char *stackend = peeka_fast(STKEND);
		unsigned char *p;
		OutputDebugString("INCOMING: ");
		for (p = program; p < variables; p++)
		{
			sprintf_s(tm, 10, "%02X ", (int)*p);
			OutputDebugString(tm);
		}
		OutputDebugString("\n");
		//for (;p < stackend; p++)
		//{
		//	sprintf_s(tm, 10, "%02X ", (int)*p);
		//	OutputDebugString(tm);
		//}
		//OutputDebugString("\n");
	}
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
				t += sprintf_s(t, 20, "%s ", keywords[c - 165].name);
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
	
	There is an alternative way of storing whole numbers between -65535 and +65535:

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

/*
1A48 DEFB + B1 DEF FN 1AF9 1A61 DEFB + 94 BORDER 1AF5
1A49 DEFB + CB CAT 1B14 1A62 DEFB + 56 CONTINUE 1AB8
1A4A DEFB + BC FORMAT 1B06 1A63 DEFB + 3F DIM 1AA2
1A4B DEFB + BF MOVE 1B0A 1A64 DEFB + 41 REM 1AA5
1A4C DEFB + C4 ERASE 1B10 1A65 DEFB + 2B FOR 1A90
1A4D DEFB + AF OPEN # 1AFC 1A66 DEFB + 17 GO TO 1A7D
1A4E DEFB + B4 CLOSE # 1B02 1A67 DEFB + 1F GO SUB 1A86
1A4F DEFB + 93 MERGE 1AE2 1A68 DEFB + 37 INPUT 1A9F
1A50 DEFB + 91 VERIFY 1AE1 1A69 DEFB + 77 LOAD 1AE0
1A51 DEFB + 92 BEEP 1AE3 1A6A DEFB + 44 LIST 1AAE
1A52 DEFB + 95 CIRCLE 1AE7 1A6B DEFB + 0F LET 1A7A
1A53 DEFB + 98 INK 1AEB 1A6C DEFB + 59 PAUSE 1AC5
1A54 DEFB + 98 PAPER 1AEC 1A6D DEFB + 2B NEXT 1A98
1A55 DEFB + 98 FLASH 1AED 1A6E DEFB + 43 POKE 1AB1
1A56 DEFB + 98 BRIGHT 1AEE 1A6F DEFB + 2D PRINT 1A9C
1A57 DEFB + 98 INVERSE 1AEF 1A70 DEFB + 51 PLOT 1AC1
1A58 DEFB + 98 OVER 1AF0 1A71 DEFB + 3A RUN 1AAB
1A59 DEFB + 98 OUT 1AF1 1A72 DEFB + 6D SAVE 1ADF
1A5A DEFB + 7F LPRINT 1AD9 1A73 DEFB + 42 RANDOMIZE 1AB5
1A5B DEFB + 81 LLIST 1ADC 1A74 DEFB + 0D IF 1A81
1A5C DEFB + 2E STOP 1A8A 1A75 DEFB + 49 CLS 1ABE
1A5D DEFB + 6C READ 1AC9 1A76 DEFB + 5C DRAW 1AD2
1A5E DEFB + 6E DATA 1ACC 1A77 DEFB + 44 CLEAR 1ABB
1A5F DEFB + 70 RESTORE 1ACF 1A78 DEFB + 15 RETURN 1A8D
1A60 DEFB + 48 NEW 1AA8 1A79 DEFB + 5D COPY 1AD6
1A7A P-LET DEFB +01 CLASS-01
 DEFB +3D '='
 DEFB +02 CLASS-02
1A7D P-GO-TO DEFB +06 CLASS-06
 DEFB +00 CLASS-00
 DEFB +67,+1E GO-TO,1E67
1A81 P-IF DEFB +06 CLASS-06
 DEFB +CB 'THEN'
 DEFB +05 CLASS-05
 DEFB +F0,+1C IF,1CF0
1A86 P-GO-SUB DEFB +06 CLASS-06
 DEFB +00 CLASS-00
 DEFB +ED,+1E GO-SUB,1EED
1A8A P-STOP DEFB +00 CLASS-00
 DEFB +EE,+1C STOP,1CEE
1A8D P-RETURN DEFB +00 CLASS-00
 DEFB +23,+1F RETURN,1F23
1A90 P-FOR DEFB +04 CLASS-04
 DEFB +3D '='
 DEFB +06 CLASS-06
 DEFB +CC 'TO'
 DEFB +06 CLASS-06
 DEFB +05 CLASS-05
 DEFB +03,+1D FOR,1D03
84 
1A98 P-NEXT DEFB +04 CLASS-04
 DEFB +00 CLASS-00
 DEFB +AB,+1D NEXT,1DAB
1A9C P-PRINT DEFB +05 CLASS-05
 DEFB +CD,+1F PRINT,1FCD
1A9F P-INPUT DEFB +05 CLASS-05
 DEFB +89,+20 INPUT,2089
1AA2 P-DIM DEFB +05 CLASS-05
 DEFB +02,+2C DIM,2C02
1AA5 P-REM DEFB +05 CLASS-05
 DEFB +B2,+1B REM,1BB2
1AA8 P-NEW DEFB +00 CLASS-00
 DEFB +B7,+11 NEW,11B7
1AAB P-RUN DEFB +03 CLASS-03
 DEFB +A1,+1E RUN,1EA1
1AAE P-LIST DEFB +05 CLASS-05
 DEFB +F9,+17 LIST,17F9
1AB1 P-POKE DEFB +08 CLASS-08
 DEFB +00 CLASS-00
 DEFB +80,+1E POKE,1E80
1AB5 P-RANDOM DEFB +03 CLASS-03
 DEFB +4F,+1E RANDOMIZE,1E4F
1AB8 P-CONT DEFB +00 CLASS-00
 DEFB +5F,+1E CONTINUE,1E5F
1ABB P-CLEAR DEFB +03 CLASS-03
 DEFB +AC,+1E CLEAR,1EAC
1ABE P-CLS DEFB +00 CLASS-00
 DEFB +6B,+0D CLS,0D6B
1AC1 P-PLOT DEFB +09 CLASS-09
 DEFB +00 CLASS-00
 DEFB +DC,+22 PLOT,22DC
1AC5 P-PAUSE DEFB +06 CLASS-06
 DEFB +00 CLASS-00
 DEFB +3A,+1F PAUSE,1F3A
1AC9 P-READ DEFB +05 CLASS-05
 DEFB +ED,+1D READ,1DED
1ACC P-DATA DEFB +05 CLASS-05
 DEFB +27,+1E DATA,1E27
1ACF P-RESTORE DEFB +03 CLASS-03
 DEFB +42,+1E RESTORE,1E42
1AD2 P-DRAW DEFB +09 CLASS-09
 DEFB +05 CLASS-05
 DEFB +82,+23 DRAW,2382
1AD6 P-COPY DEFB +00 CLASS-00
 DEFB +AC+0E COPY,0EAC
1AD9 P-LPRINT DEFB +05 CLASS-05
 DEFB +C9,+1F LPRINT,1FC9
1ADC P-LLIST DEFB +05 CLASS-05
 DEFB +F5,+17 LLIST,17F5
1ADF P-SAVE DEFB +0B CLASS-0B
1AE0 P-LOAD DEFB +0B CLASS-0B
1AE1 P-VERIFY DEFB +0B CLASS-0B
1AE2 P-MERGE DEFB +0B CLASS-0B
1AE3 P-BEEP DEFB +08 CLASS-08
 DEFB +00 CLASS-00
 DEFB +F8,+03 BEEP,03F8
1AE7 P-CIRCLE DEFB +09 CLASS-09
 DEFB +05 CLASS-05
 DEFB +20,+23 CIRCLE,2320
1AEB P-INK DEFB +07 CLASS-07
1AEC P-PAPER DEFB +07 CLASS-07
1AED P-FLASH DEFB +07 CLASS-07
1AEE P-BRIGHT DEFB +07 CLASS-07
85
1AEF P-INVERSE DEFB +07 CLASS-07
1AF0 P-OVER DEFB +07 CLASS-07
1AF1 P-OUT DEFB +08 CLASS-08
 DEFB +00 CLASS-00
 DEFB +7A,+1E OUT,1E7A
1AF5 P-BORDER DEFB +06 CLASS-06
 DEFB +00 CLASS-00
 DEFB +94,+22 BORDER,2294
1AF9 P-DEF-FN DEFB +05 CLASS-05
 DEFB +60,+1F DEF-FN,1F60
1AFC P-OPEN DEFB +06 CLASS-06
 DEFB +2C ','
 DEFB +0A CLASS-0A
 DEFB +00 CLASS-00
 DEFB +36,+17 OPEN,1736
1B02 P-CLOSE DEFB +06 CLASS-06
 DEFB +00 CLASS-00
 DEFB +E5,+16 CLOSE,16E5
1B06 P-FORMAT DEFB +0A CLASS-0A
 DEFB +00 CLASS-00
 DEFB +93,+17 CAT-ETC,1793
1B0A P-MOVE DEFB +0A CLASS-0A
 DEFB +2C ','
 DEFB +0A CLASS-0A
 DEFB +00 CLASS-00
 DEFB +93,+17 CAT-ETC,1793
1B10 P-ERASE DEFB +0A CLASS-0A
 DEFB +00 CLASS-00
 DEFB +93,+17 CAT-ETC,1793
1B14 P-CAT DEFB +00 CLASS-00
 DEFB +93,+17 CAT-ETC,1793
*/

/*
Note: The requirements for the different command classes are as follows:
CLASS-00 - No further operands.
CLASS-01 - Used in LET. A variable is required.
CLASS-02 - Used in LET. An expression, numeric or string, must follow.
CLASS-03 - A numeric expression may follow. Zero to be used in case of default.
CLASS-04 - A single character variable must follow.
CLASS-05 - A set of items may be given.
CLASS-06 - A numeric expression must follow.
CLASS-07 - Handles colour items.
CLASS-08 - Two numeric expressions, separated by a comma, must follow.
CLASS-09 - As for CLASS-08 but colour items may precede the expressions.
CLASS-0A - A string expression must follow.
CLASS-0B - Handles cassette routines.
*/

/*
the name of a string variable has to be a single letter followed by $; 
and the name of the control variable of a FOR-NEXT loop must be a single letter;
but the names of ordinary numeric variables are much freer.
They can use any letters or digits as long as the first one is a letter.
You can put spaces in as well to make it easier to read, but they won't count as part of the name.
*/
typedef enum
{
	OK,
	EXPECTED_LITERAL,
	EXPECTED_KEYWORD,
	COLOUR_EXPRESSION,
	COLOUR_EXPRESSION_2,
	EXPECTED_LETTER,
	UNTERMINATED_STRING,
} ZX_ERROR;

typedef struct
{
	char *src;
	unsigned short line_number;
	ZX_ERROR error;
	int errval1;
	int errval2;
} TSTATE;

int get_class_06_expression_numeric(TSTATE *t);
int get_class_08_two_numerical_expressions(TSTATE *t);
int get_class_0A_expression_string(TSTATE *t);
int get_sequence_of_statements(TSTATE *t);
int get_keyword(TSTATE *t, KEYWORD **k);

typedef enum
{
	TT_NUMBER,
	TT_KEYWORD,
	TT_LITERAL,
	TT_VARIABLE,
	TT_STRING,
	TT_OPERATOR,
	TT_LINENUMBER
} ZXTOKEN_TYPE;

typedef struct __ZXTOKEN__
{
	ZXTOKEN_TYPE type;
	char *string_value;
	double number_value;
	char char_value;
	struct __ZXTOKEN__ *next_token;
} ZXTOKEN;

ZXTOKEN *token_head = NULL;
ZXTOKEN *curr_token = NULL;

ZXTOKEN *new_token(ZXTOKEN_TYPE tt)
{
	ZXTOKEN *t;
	t = calloc(sizeof *t, 1);
	assert(t);

	t->type = tt;
	t->next_token = NULL;

	if (token_head == NULL)
		token_head = t;
	else
		curr_token->next_token = t;

	curr_token = t;

	return t;
}

void set_token_string(ZXTOKEN *t, const char * const s)
{
	size_t len = strlen(s)+1;
	t->string_value = malloc(len);
	assert(t->string_value);
	strcpy_s(t->string_value, len, s);
}

void free_token(ZXTOKEN *t)
{
	if (t->string_value)
		free(t->string_value);
	memset(t, 0, sizeof * t);
	free(t);
}

void clear_tokens()
{
	curr_token = token_head;
	while (curr_token != NULL)
	{
		ZXTOKEN *n = curr_token->next_token;
		free_token(curr_token);
		curr_token = n;
	}
	token_head = NULL;
	curr_token = NULL;
}

int tab = 0;
void popx() { tab--; assert(tab >= 0); }
void pushx() { tab++; }

void display_token(ZXTOKEN *t)
{
	char txt[100];

	switch ((int)t->type)
	{
		case TT_NUMBER:
			sprintf_s(txt, 100, "[NUM] %lf", t->number_value);
			break;
		case TT_KEYWORD:
			sprintf_s(txt, 100, "[KEY] %s", t->string_value);
			break;
		case TT_LITERAL:
			if (t->string_value)
				sprintf_s(txt, 100, "[LIT] %s", t->string_value);
			else
				sprintf_s(txt, 100, "[LIT] %c", t->char_value);
			break;
		case TT_VARIABLE:
			if (t->string_value)
				sprintf_s(txt, 100, "[VAR] %s", t->string_value);
			else
				sprintf_s(txt, 100, "[VAR] %c", t->char_value);
			break;
		case TT_STRING:
			sprintf_s(txt, 100, "[STR] %s", t->string_value);
			break;
		case TT_OPERATOR:
			sprintf_s(txt, 100, "[OP ] %s", t->string_value);
			break;
		case TT_LINENUMBER:
			sprintf_s(txt, 100, "\n[LIN] %u", (unsigned int)t->number_value);
			break;
		default:
			assert(0);
	}
	for (int i = 0; i < tab; i++)
		OutputDebugString("\t");

	strcat_s(txt, 100, "\n");
	OutputDebugString(txt);
}

void dump_tokens(void)
{
	curr_token = token_head;
	while (curr_token != NULL)
	{
		display_token(curr_token);
		curr_token = curr_token->next_token;
	}
}


unsigned char *programbuffer = NULL;
unsigned char *program = NULL;

void inject_program(void)
{
	//set up PROG
	//jam in the program
	//setup VARS
	//etc.

	/*
	{
		char tm[10];
		//unsigned short STKEND = peek_fastw(23653);
		//unsigned char *stackend = peeka_fast(STKEND);

		OutputDebugString("OUTGOING: ");
		unsigned char *p;
		for (p = programbuffer; p < program; p++)
		{
			sprintf_s(tm, 10, "%02X ", (int)*p);
			OutputDebugString(tm);
		}
		OutputDebugString("\n");
		//for (; p < stackend; p++)
		//{
		//	sprintf_s(tm, 10, "%02X ", (int)*p);
		//	OutputDebugString(tm);
		//}
		//OutputDebugString("\n");
		//return;
	}
	*/

	unsigned short PROG = peek_fastw(23635);
	unsigned char *prog = peeka_fast(PROG);

	unsigned short length = (unsigned short)(program - programbuffer);
	memcpy(prog, programbuffer, length);

	unsigned short VARS = 23627;
	poke_fastw(VARS, PROG + length);

	poke_fast(PROG + length, 0x80);
	poke_fast(PROG + length+1, 0x0D);
	poke_fast(PROG + length+2, 0x80);

	unsigned short E_LINE = 23641;
	poke_fastw(E_LINE, PROG + length + 1);

	unsigned short K_CUR = 23643;
	poke_fastw(K_CUR, PROG + length + 1);

	unsigned short WORKSP = 23649;
	poke_fastw(WORKSP, PROG + length + 3);

	unsigned short STKBOT = 23651;
	poke_fastw(STKBOT, PROG + length + 3);

	unsigned short STKEND = 23653;
	poke_fastw(STKEND, PROG + length + 3);
}

//---------------------------------------------------------------------------------------
// Given a tokenised ZX Spectrum BASIC program
// Convert it and inject it into the emulation's memory
//---------------------------------------------------------------------------------------

/*
	2bytes line number (Big Endian)
	2bytes length of text (Little Endian) (including Enter)
	text
	Enter
	*/

unsigned char *lengthptr = NULL;
void terminate_line(void)
{
	if (!lengthptr) return;

	//terminate the previous line
	*program++ = 13;
	unsigned short length = (unsigned short)(program - lengthptr)-2;
	*lengthptr++ = (unsigned char)length;
	*lengthptr++ = (unsigned char)(length >> 8);
	lengthptr = NULL;
}

unsigned char get_keyword_index(char *kwd)
{
	KEYWORD *kw = keywords;
	for (int i = 0; i < sizeof keywords / sizeof *keywords; i++, kw++)
	{
		if (strcmp(kw->name, kwd) == 0)
			return (unsigned char)(i + 165);
	}
	assert(0);
	return 0;
}

void convert_number_to_text(double n, ZXTOKEN *token)
{
	if (token->type == TT_KEYWORD && strcmp(token->string_value, "BIN") == 0)
	{
		program += sprintf_s((char *)program, 100, "%llu", (unsigned long long)n);
	}
	else
	{
		program += sprintf_s((char *)program, 100, "%g", n);
	}
}

void convert_number_to_ZXFP(double n, ZXTOKEN *token)
{
	*program++ = 0x0E;

	if (token->type == TT_KEYWORD && strcmp(token->string_value, "BIN") == 0)
	{
		unsigned short i = 0;
		unsigned long long bin = (unsigned long long)n;
		for (int e = 0; e < 16; e++)
		{
			lldiv_t dv = lldiv(bin, 10LL);
			i |= (unsigned short)dv.rem << e;
			bin = dv.quot;
		}
		*program++ = 0;
		*program++ = 0;
		*program++ = (unsigned char)i;
		*program++ = (unsigned char)(i >> 8);
		*program++ = 0;
	}
	else if (n >= -65535.0 && n <= 65535.0 && n == (int)n)
	{
		*program++ = 0;
		if (n < 0)
		{
			n = -n;
			*program++ = 0xff;
		}
		else
		{
			*program++ = 0;
		}
		unsigned short i = (unsigned short)n;
		*program++ = (unsigned char)i;
		*program++ = (unsigned char)(i>>8);
		*program++ = 0;
	}
	else
	{
		unsigned long long l = *(unsigned long long *)&n;
		unsigned long long sign = l & 0x8000000000000000ULL;
		unsigned long long exponent = l & 0x7ff0000000000000ULL;
		unsigned long long mantissa = l & 0x000fffffffffffffULL;
/*
		byte 1: the exponent - its value is 128 more than the real value(+128 offset)
			(1 means 2 ^ -127, 128 means 2 ^ 0 and 255 means 2 ^ +127)

			if its value is zero, then the whole number is zero (the next 4 bytes are also 0)

		byte 2 : the MSB of the mantissa - bit 7 is the signum bit
			..
		byte 5 : the LSB of the mantissa.
*/
		mantissa >>= 21;
		int exp = (int)(exponent >> 52);
		exp -= 1023;
		exp += 128 + 1;

		*program++ = (unsigned char)exp;
		*program++ = (unsigned char)((sign ? 0x80 : 0) | (mantissa >> 24));
		*program++ = (unsigned char)(mantissa >> 16);
		*program++ = (unsigned char)(mantissa >> 8);
		*program++ = (unsigned char)mantissa;
	}

	//double check = decodeFP(program - 5);
	//assert(check == n);
}

void convert_token(ZXTOKEN *token, ZXTOKEN *prev_token)
{
	switch ((int)token->type)
	{
		case TT_NUMBER:
			convert_number_to_text(token->number_value, prev_token);
			convert_number_to_ZXFP(token->number_value, prev_token);
			break;

		case TT_KEYWORD:
			*program++ = get_keyword_index(token->string_value);
			break;

		case TT_LITERAL:
			if (token->string_value)
			{
				size_t len = strlen(token->string_value);
				memcpy(program, token->string_value, len);
				program += len;
			}
			else
			{
				*program++ = token->char_value;
			}
			break;

		case TT_VARIABLE:
			if (token->string_value)
			{
				size_t len = strlen(token->string_value);
				memcpy(program, token->string_value, len);
				program += len;
			}
			else
			{
				*program++ = token->char_value;
			}
			break;

		case TT_STRING:
			{
			*program++ = '"';
			size_t len = strlen(token->string_value);
			memcpy(program, token->string_value, len);
			program += len;
			*program++ = '"';
			}
			break;

		case TT_OPERATOR:
			{
			size_t len = strlen(token->string_value);
			if (len == 1)
				*program++ = token->string_value[0];
			else if (strcmp(token->string_value, "<>") == 0)
				*program++ = 0xC9;
			else if (strcmp(token->string_value, "<=") == 0)
				*program++ = 0xC7;
			else if (strcmp(token->string_value, ">=") == 0)
				*program++ = 0xC8;
			else if (strcmp(token->string_value, "AND") == 0)
				*program++ = 0xC6;
			else if (strcmp(token->string_value, "OR") == 0)
				*program++ = 0xC5;
			else
				assert(0);
			}
			break;

		case TT_LINENUMBER:
			{
			terminate_line();

			unsigned short s = (unsigned short)token->number_value;
			*program++ = (unsigned char)(s >> 8);
			*program++ = (unsigned char)s;
			lengthptr = program;
			*program++ = 0xff;
			*program++ = 0xff;
			}
			break;
		default:
			assert(0);
	}
}

int literal_matches(ZXTOKEN *t, char *literal)
{
	char *c = literal;
	while (*c != '\0' && t && t->type == TT_LITERAL && t->char_value == *c)
	{
		t = t->next_token;
		c++;
	}
	return *c == '\0';
}

void compress_token(ZXTOKEN *t, char *literal)
{
	size_t length = strlen(literal);

	t->type = TT_KEYWORD;
	t->char_value = 0;
	t->string_value = malloc(length+1);
	assert(t->string_value);
	strcpy_s(t->string_value, length+1, literal);

	ZXTOKEN *w = t->next_token, *x;
	while (--length)
	{
		x = w;
		w = w->next_token;
		free_token(x);
	}

	t->next_token = w;
}

void merge_literals(void)
{
	//we generated 'TO' and 'THEN' as literals. Need to replace them with keywords

	curr_token = token_head;
	while (curr_token != NULL)
	{
		if (literal_matches(curr_token, "TO"))
			compress_token(curr_token, "TO");
		else if (literal_matches(curr_token, "THEN"))
			compress_token(curr_token, "THEN");

		curr_token = curr_token->next_token;
	}
}

void convert_tokens(void)
{
	program = programbuffer = malloc(1000000);

	merge_literals();

	ZXTOKEN *prev_token = NULL;
	curr_token = token_head;
	while (curr_token != NULL)
	{
		convert_token(curr_token, prev_token);
		prev_token = curr_token;
		curr_token = curr_token->next_token;
	}
	terminate_line();
	inject_program();
	free(programbuffer);
}

//---------------------------------------------------------------------------------------
// A tokeniser to ZX Spectrum BASIC
//---------------------------------------------------------------------------------------
#define ERROR_CHECK() if (w.error) return copy_error(t, &w)

int copy_error(TSTATE *dststate, TSTATE *srcstate)
{
	dststate->error = srcstate->error;
	dststate->errval1 = srcstate->errval1;
	dststate->errval2 = srcstate->errval2;
	return (int)(srcstate->src - dststate->src);
}

void emit(ZXTOKEN_TYPE tt, KEYWORD *k, char *s, double d, char c)
{
	ZXTOKEN *token = new_token(tt);

	switch ((int)tt)
	{
		case TT_NUMBER:
			token->number_value = d;
			break;
		case TT_KEYWORD:
			set_token_string(token, k->name);
			break;
		case TT_LITERAL:
			if (s) set_token_string(token, s);
			else token->char_value = c;
			break;
		case TT_VARIABLE:
			if (s) set_token_string(token, s);
			else token->char_value = c;
			break;
		case TT_STRING:
			set_token_string(token, s);
			break;
		case TT_OPERATOR:
			set_token_string(token, s);
			break;
		case TT_LINENUMBER:
			token->number_value = d;
			break;
		default:
			assert(0);
	}

	//display_token(token);
}

int whitespace(TSTATE *t)
{
	TSTATE w = *t;
	while (*w.src == ' ' || *w.src == 9)
		w.src++;
	return copy_error(t, &w);
}

int whitespacenl(TSTATE *t)
{
	TSTATE w = *t;
	while (isspace(*w.src))
		w.src++;
	return copy_error(t, &w);
}

void rtrim(char *w)
{
	char *q = w + strlen(w) - 1;
	while (*q == ' ' && q > w)
		*q-- = '\0';
}

int is_eol(TSTATE *w)
{
	return *w->src == ':' || *w->src == '\r' || *w->src == '\n' || *w->src == '\0';
}

int is_numeric_operator(TSTATE *w)
{
	return *w->src == '+' || *w->src == '-' || *w->src == '*' || *w->src == '/' || *w->src == '^' || *w->src == '<' || *w->src == '>' || *w->src == '=' || *w->src == ',' || *w->src == ';'
		|| strncmp(w->src, "AND", 3)==0 || strncmp(w->src, "OR", 2)==0;
}

int is_string_operator(TSTATE *w)
{
	return *w->src == '+' || *w->src == '<' || *w->src == '>' || *w->src == '=';
}

int get_operator(TSTATE *t)
{
	TSTATE w = *t;

	if (*w.src == '+' || *w.src == '-' || *w.src == '*' || *w.src == '/' || *w.src == '^' || *w.src == '=' || *w.src == ',' || *w.src == ';')
		w.src++;
	else if (*w.src == '<')
	{
		if (w.src[1] == '=' || w.src[1] == '>')
			w.src++;
		w.src++;
	}
	else if (*w.src == '>')
	{
		if (w.src[1] == '=')
			w.src++;
		w.src++;
	}
	else if (*w.src == 'A')
	{
		if (w.src[1] == 'N')
			w.src++;
		if (w.src[1] == 'D')
			w.src++;
		w.src++;
	}
	else if (*w.src == 'O')
	{
		if (w.src[1] == 'R')
			w.src++;
		w.src++;
	}

	char op[100];
	char *o = op, *p = t->src;
	while (p != w.src)
		*o++ = *p++;
	*o = '\0';

	emit(TT_OPERATOR, NULL, op, 0.0, 0);

	return copy_error(t, &w);
}

int get_linenumber(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespacenl(&w);

	unsigned short num = 0;
	while (isdigit(*w.src))
	{
		num *= 10;
		num += *w.src - '0';
		w.src++;
	}

	emit(TT_LINENUMBER, NULL, NULL, (double)num, 0);

	t->line_number = num;
	
	return copy_error(t, &w);
}

int get_literal(TSTATE *t, char p)
{
	TSTATE w = *t;
	w.src += whitespace(&w);
	if (*w.src != p)
	{
		w.error = EXPECTED_LITERAL;
		w.errval1 = p;
		w.errval2 = *w.src;
	}
	emit(TT_LITERAL, NULL, NULL, 0.0, p);
	w.src++;

	return copy_error(t, &w);
}

int get_comment(TSTATE *t)
{
	TSTATE w = *t;
	while (!is_eol(&w))
	{
		emit(TT_LITERAL, NULL, NULL, 0.0, *w.src);
		w.src++;
	}

	return copy_error(t, &w);
}

int get_optional_step(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	if (w.src[0] == 'S' && w.src[1] == 'T' && w.src[2] == 'E' && w.src[3] == 'P')
	{
		KEYWORD *kw;
		w.src += get_keyword(&w, &kw);
		w.src += get_class_06_expression_numeric(&w);
	}

	return copy_error(t, &w);
}

static char tmp[1000];
int get_keyword(TSTATE *t, KEYWORD **k)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	char *q = tmp;
	if (isalpha(*w.src) && isupper(*w.src))
	{
		*q++ = *w.src++;
		while ((isalpha(*w.src) && isupper(*w.src)) || *w.src == '$' || *w.src == ' ')
			*q++ = *w.src++;
	}
	*q = '\0';
	rtrim(tmp);

	KEYWORD *kw = keywords;
	*k = NULL;
	for (int i = 0; i < sizeof keywords / sizeof * keywords; i++, kw++)
	{
		if (strcmp(kw->name, tmp) == 0)
		{
			*k = kw;
			emit(TT_KEYWORD, kw, NULL, 0.0, 0);
			break;
		}
	}
	if (*k == NULL)
	{
		kw = keywords;
		for (int i = 0; i < sizeof keywords / sizeof * keywords; i++, kw++)
		{
			size_t len = strlen(kw->name);
			if (strncmp(kw->name, tmp, len) == 0)
			{
				w.src -= strlen(tmp) - len;

				*k = kw;
				emit(TT_KEYWORD, kw, NULL, 0.0, 0);
				break;
			}
		}
	}
	if (*k == NULL)
		w.error = EXPECTED_KEYWORD;

	return copy_error(t, &w);
}

int is_keyword(TSTATE *t, KEYWORD **k)
{
	int rv = get_keyword(t, k);
	t->error = 0;
	return rv;
}


int get_number(TSTATE *t)
{
	//literal number -*[0-9]*[.[0-9]*]*[[e|E]-*[0-9]{1-2}]*

	//- is already gone, unary - eats it

	TSTATE w = *t;
	char *q = tmp;

	while (isdigit(*w.src))
		*q++ = *w.src++;
	if (*w.src == '.')
	{
		*q++ = *w.src++;
		while (isdigit(*w.src))
			*q++ = *w.src++;
	}
	if (*w.src == 'e' || *w.src == 'E')
	{
		*q++ = *w.src++;
		int c = 0;
		while (isdigit(*w.src) && c < 2)
		{
			*q++ = *w.src++;
			c++;
		}
	}
	*q = '\0';
	double d = strtod(tmp, NULL);
	emit(TT_NUMBER, NULL, NULL, d, 0);

	return copy_error(t, &w);
}

int get_string(TSTATE *t)
{
	TSTATE w = *t;

	assert(*w.src == '"');

	w.src++;
	
	for (;;)
	{
		if (*w.src == '"' && w.src[1] != '"')
		{
			char *inquote = t->src+1;
			char *o = tmp;
			while (inquote < w.src)
				*o++ = *inquote++;
			*o = '\0';
			emit(TT_STRING, NULL, tmp, 0.0, 0);
			w.src++;
			break;
		}
		else if (is_eol(&w) && *w.src != ':')
		{
			w.error = UNTERMINATED_STRING;
			break;
		}

		w.src++;
	}
	return copy_error(t, &w);
}

int get_class_01_variable_name(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	// a single letter followed by $
	// or a letter followed by letters numbers and spaces

	char *q = tmp;
	if (isalpha(*w.src))
	{
		*q++ = *w.src++;
		if (*w.src == '$')
		{
			*q++ = *w.src++;
		}
		else
		{
			while (isalpha(*w.src) || *w.src == ' ')
			{
				*q++ = *w.src++;

				//dirty hacks, if the variable ends with " TO " then go back
				if (w.src - 4 >= t->src && strncmp(w.src - 4, " TO ", 4) == 0)
				{
					w.src -= 4;
					q -= 4;
					break;
				}
				if (w.src - 6 >= t->src && strncmp(w.src - 6, " THEN ", 6) == 0)
				{
					w.src -= 6;
					q -= 6;
					break;
				}
			}
		}
	}
	*q = '\0';
	rtrim(tmp);
	emit(TT_VARIABLE, NULL, tmp, 0.0, 0);

	//optional array indexes : (numeric[,numeric][,numeric])
	w.src += whitespace(&w);
	if (*w.src == '(')
	{
		emit(TT_LITERAL, NULL, NULL, 0.0, '(');

		pushx();
		w.src++;
		for (;;)
		{
			w.src += get_class_06_expression_numeric(&w);
			w.src += whitespace(&w);
			if (*w.src != ',')
				break;
		}
	}

	return copy_error(t, &w);
}

int get_class_02_expression_numeric_or_string(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	w.src += get_class_06_expression_numeric(&w);
	//w.src += get_class_0A_expression_string(&w);

	//either class_0A or class_06
	return copy_error(t, &w);
}

int get_class_03_optional_expression_numeric(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	//either 
	//':'
	//New Line
	//numeric expression (class_06)

	if (!is_eol(&w))
		w.src += get_class_06_expression_numeric(&w);

	return copy_error(t, &w);
}

int get_class_04_single_character(TSTATE *t)
{
	TSTATE w = *t;
	w.src += whitespace(&w);

	if (!isalpha(*w.src))
		w.error = EXPECTED_LETTER;

	emit(TT_VARIABLE, NULL, NULL, 0.0, *w.src);

	w.src++;
	return copy_error(t, &w);
}

int get_class_05_set_of_items(TSTATE *t)
{
	TSTATE w = *t;

	//class_02
	//followed by
	//',' class_02

	for (;;)
	{
		w.src += get_class_02_expression_numeric_or_string(&w);
		w.src += whitespace(&w);
		if (*w.src != ',')
			break;
		w.src++;
		emit(TT_LITERAL, NULL, NULL, 0.0, ',');
	}

	return copy_error(t, &w);
}

int get_class_06_expression_numeric(TSTATE *t)
{
	//
	//either
	//(
	//a multi-character variable
	//a KEYWORD function
	//+-*/^ operator
	//literal number -*[0-9]*[.[0-9]*]*[e-*[0-9]{1-2}]*
	//)

	TSTATE w = *t;

	for (;;)
	{
		w.src += whitespace(&w);
		if (is_eol(&w))
			break;

		if (*w.src == '(')
		{
			emit(TT_LITERAL, NULL, NULL, 0.0, '(');
			pushx();
			w.src++;
			w.src += get_class_06_expression_numeric(&w);
		}
		else if (*w.src == '"') w.src += get_string(&w);
		else if (isdigit(*w.src) || *w.src == '.') w.src += get_number(&w);
		else if (is_numeric_operator(&w))
		{
			w.src += get_operator(&w);
			w.src += get_class_06_expression_numeric(&w);
		}
		else
		{
			//is it a keyword?
			KEYWORD *keyword;
			int l = is_keyword(&w, &keyword);
			if (keyword != NULL)
			{
				w.src += l;

				if (keyword->program[0] == 'n')
					w.src += get_class_06_expression_numeric(&w);
				else if (keyword->program[0] == 's')
					w.src += get_class_0A_expression_string(&w);
				else if (keyword->program[0] == 'p')
					w.src += get_class_08_two_numerical_expressions(&w);
				else if (keyword->program[0] == 'b')
				{
					w.src += get_literal(&w, '(');
					w.src += get_class_08_two_numerical_expressions(&w);
					w.src += get_literal(&w, ')');
				}
			}
			else if (isalpha(*w.src))
			{
				//it's a variable
				w.src += get_class_01_variable_name(&w);
			}
		}

		ERROR_CHECK();

		w.src += whitespace(&w);

		if (*w.src == ')')
		{
			popx();
			emit(TT_LITERAL, NULL, NULL, 0.0, ')');
			w.src++;
			break;
		}

		if (!is_numeric_operator(&w))
			break;
		w.src += get_operator(&w);
	}

	return copy_error(t, &w);
}

int get_class_07_colour(TSTATE *t)
{
	TSTATE w = *t;
	w.src += get_class_06_expression_numeric(&w);
	return copy_error(t, &w);
}

int get_class_08_two_numerical_expressions(TSTATE *t)
{
	TSTATE w = *t;

	//class_06 ',' class_06
	w.src += get_class_06_expression_numeric(&w);
	w.src += get_literal(&w, ',');
	w.src += get_class_06_expression_numeric(&w);

	return copy_error(t, &w);
}

int get_class_09_colour_with_two_numerical_expressions(TSTATE *t)
{
	TSTATE w = *t;
	w.src += get_class_08_two_numerical_expressions(&w);
	return copy_error(t, &w);
}

int get_class_0A_expression_string(TSTATE *t)
{
	//
	//either
	//(
	//a single letter $ variable
	//INKEY$ SCREEN$ VAL$ STR$ CHR$
	//+ operator
	//"" quoted string
	//)

	TSTATE w = *t;

	for (;;)
	{
		w.src += whitespace(&w);
		if (is_eol(&w))
			break;

		if (*w.src == '(')
		{
			w.src++;
			w.src += get_class_0A_expression_string(&w);
		}
		else if (*w.src == '"') w.src += get_string(&w);
		else if (isalpha(*w.src) && w.src[1] == '$') w.src += get_class_01_variable_name(&w);
		else if (is_string_operator(&w))
		{
			w.src += get_operator(&w);
			w.src += get_class_0A_expression_string(&w);
		}
		else
		{
			//is it a keyword?
			KEYWORD *keyword;
			int l = get_keyword(&w, &keyword);
			if (keyword != NULL)
			{
				w.src += l;

				if (keyword->program[0] == 'n')
					w.src += get_class_06_expression_numeric(&w);
				else if (keyword->program[0] == 's')
					w.src += get_class_0A_expression_string(&w);
				else if (keyword->program[0] == 'p')
					w.src += get_class_08_two_numerical_expressions(&w);
				else if (keyword->program[0] == 'b')
				{
					w.src += get_literal(&w, '(');
					w.src += get_class_08_two_numerical_expressions(&w);
					w.src += get_literal(&w, ')');
				}
			}
		}
		
		ERROR_CHECK();

		w.src += whitespace(&w);

		if (*w.src == ')')
		{
			emit(TT_LITERAL, NULL, NULL, 0.0, ')');
			w.src++;
			break;
		}

		if (!is_string_operator(&w))
			break;

		w.src += get_operator(&w);
	}

	return copy_error(t, &w);
}

int get_class_0B_cassette_routines(TSTATE *t)
{
	TSTATE w = *t;

	// LOAD ""
	// LOAD "file"
	// LOAD "file" CODE 
	// LOAD "file" CODE start
	// LOAD "file" CODE start,length
	// LOAD "file" SCREEN$
	// LOAD "file" DATA array()
	// LOAD "file" DATA a$()
	// SAVE "file"
	// SAVE "file" CODE start,length
	// SAVE "file" SCREEN$
	// SAVE "file" LINE number
	// SAVE "file" DATA array()
	// SAVE "file" DATA a$()
	// MERGE "file"
	// VERIFY "file" CODE 
	// VERIFY "file" CODE start
	// VERIFY "file" CODE start,length
	// VERIFY "file" SCREEN$
	// VERIFY "file" DATA array()
	// VERIFY "file" DATA a$()

	w.src += get_class_0A_expression_string(&w);

	KEYWORD *keyword;
	w.src += is_keyword(&w, &keyword);

	w.src += whitespace(&w);

	if (keyword)
	{
		if (strcmp(keyword->name, "SCREEN$") == 0)
		{
			//do nothing
		}
		else if (strcmp(keyword->name, "CODE")==0)
		{
			w.src += get_class_05_set_of_items(&w);
		}
		else if (strcmp(keyword->name, "DATA")==0)
		{
			w.src += get_class_01_variable_name(&w);
			w.src += get_literal(&w, '(');
			w.src += get_literal(&w, ')');
		}
		else if (strcmp(keyword->name, "LINE") == 0)
		{
			w.src += get_number(&w);
		}
	}

	return copy_error(t, &w);
}

int get_statement(TSTATE *t)
{
	TSTATE w = *t;
	KEYWORD *keyword;

	//keyword, followed by stuff determined by syntax table
	w.src += get_keyword(&w, &keyword);

	ERROR_CHECK();

	const char *p = keyword->program;
	while (*p != '\0')
	{
		switch (*p)
		{
			case '0': break;//done
			case '1': w.src += get_class_01_variable_name(&w); break;
			case '2': w.src += get_class_02_expression_numeric_or_string(&w); break;
			case '3': w.src += get_class_03_optional_expression_numeric(&w); break;
			case '4': w.src += get_class_04_single_character(&w); break;
			case '5': w.src += get_class_05_set_of_items(&w); break;
			case '6': w.src += get_class_06_expression_numeric(&w); break;
			case '7': w.src += get_class_07_colour(&w); break;
			case '8': w.src += get_class_08_two_numerical_expressions(&w); break;
			case '9': w.src += get_class_09_colour_with_two_numerical_expressions(&w); break;
			case 'A': w.src += get_class_0A_expression_string(&w); break;
			case 'B': w.src += get_class_0B_cassette_routines(&w); break;

			case 'X': w.src += get_sequence_of_statements(&w); break;
			case 'Y': w.src += get_comment(&w); break;
			case 'Z': w.src += get_optional_step(&w); break;

			default:
				w.src += get_literal(&w, *p);
				break;
		}
		p++;

		ERROR_CHECK();
	}

	return copy_error(t, &w);
}

int get_sequence_of_statements(TSTATE *t)
{
	TSTATE w = *t;

	do
	{
		w.src += get_statement(&w);
		
		ERROR_CHECK();
		w.src += whitespace(&w);

		if (*w.src == ':')
		{
			emit(TT_LITERAL, NULL, NULL, 0.0, ':');
			w.src++;
		}

	} while (!is_eol(&w));

	return copy_error(t, &w);
}

char *sample1, *sample2;
static char token_error[1000];
char *tokenise(char *txt)
{
	clear_tokens();

	size_t len = strlen(txt);

	TSTATE w = { 0 };
	w.src = txt;

	while (w.src < txt+len && !w.error)
	{
		//line number 0-65535 followed by statements separated by ':'
		w.src += get_linenumber(&w);
		w.src += get_sequence_of_statements(&w);
		w.src += whitespacenl(&w);
	}

	//dump_tokens();

	char *rv = NULL;
	if (!w.error)
	{
		convert_tokens();
	}
	else
	{
		switch (w.error)
		{
			case EXPECTED_LITERAL:
				sprintf_s(token_error, 1000, "Expected literal %c, got %c, at line %u", w.errval1, w.errval2, (unsigned int)w.line_number);
				break;
			case EXPECTED_KEYWORD:
				sprintf_s(token_error, 1000, "Expected KEYWORD at line %u", (unsigned int)w.line_number);
				break;
			case COLOUR_EXPRESSION:
				sprintf_s(token_error, 1000, "Unhandled Colour Expression at line %u", (unsigned int)w.line_number);
				break;
			case COLOUR_EXPRESSION_2:
				sprintf_s(token_error, 1000, "Unhandled Double Colour Expression line %u", (unsigned int)w.line_number);
				break;
			case EXPECTED_LETTER:
				sprintf_s(token_error, 1000, "Expected letter at line %u", (unsigned int)w.line_number);
				break;
			case UNTERMINATED_STRING:
				sprintf_s(token_error, 1000, "Unterminated string at line %u", (unsigned int)w.line_number);
				break;
			default:
				sprintf_s(token_error, 1000, "Unknown error at line %u", (unsigned int)w.line_number);
				break;
		}
		rv = token_error;
	}

	clear_tokens();

	return rv;
}

char *basic_sample()
{
	return sample1;
}
/*
10 LET f$="["
20 LET n$="[[1], 2, [[3,4], 5], [[[]]], [[[6]]], 7, 8 []]"
30 FOR i=2 TO (LEN n$)-1
40 IF n$(i)>"/" AND n$(i)<":" THEN LET f$=f$+n$(i): GO TO 60
50 IF n$(i)="," AND f$(LEN f$)<>"," THEN LET f$=f$+","
60 NEXT i
70 LET f$=f$+"]": PRINT f$
*/

char *sample1 =
"10 LET f$=\"[\"\r\n"\
"20 LET n$=\"[[1], 2, [[3,4], 5], [[[]]], [[[6]]], 7, 8 []]\"\r\n"\
"30 FOR i=2 TO (LEN n$)-1\r\n"\
"40 IF n$(i)>\"/\" AND n$(i)<\":\" THEN LET f$=f$+n$(i): GO TO 60\r\n"\
"50 IF n$(i)=\",\" AND f$(LEN f$)<>\",\" THEN LET f$=f$+\",\"\r\n"\
"60 NEXT i\r\n"\
"70 LET f$=f$+\"]\": PRINT f$\r\n";


/*
10 LET AYS=65533
20 LET AYW=49149
30 OUT AYS,0
40 OUT AYW,242
50 OUT AYS,1
60 OUT AYW,7
70 OUT AYS,8
80 OUT AYW,15
90 OUT AYS,7
100 OUT AYW,BIN 11111110
*/

char *sample2 =
"10 LET AYS=65533\r\n"\
"20 LET AYW=49149\r\n"\
"30 OUT AYS,0\r\n"\
"40 OUT AYW,242\r\n"\
"50 OUT AYS,1\r\n"\
"60 OUT AYW,7\r\n"\
"70 OUT AYS,8\r\n"\
"80 OUT AYW,15\r\n"\
"90 OUT AYS,7\r\n"\
"100 OUT AYW,BIN 11111110\r\n";

