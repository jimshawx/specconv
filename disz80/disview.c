//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserverd
//---------------------------------------------------------------------------------------
#define _CRT_SECURE_NO_WARNINGS

#define _WIN32_LEAN_AND_MEAN
#include <windows.h>

#include "resource.h"
extern HWND dis_dialog;

#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include <assert.h>

#include "disview.h"
#include "emu.h"
#include "machine.h"
#include "dasm.h"
#include "z80toC.h"

static ASM_ENTRY entries[65536];

typedef struct
{
//	int line_no;
	unsigned short pc;
} PC_ENTRY;

//pc_entry contains the address of the start of each instruction
//which is equivalent to which line number it is.
static PC_ENTRY pc_entry[65536];
static int pc_line_count;

unsigned short find_next_pc(void)
{
	unsigned short curr_pc;
	PC_ENTRY *pce = pc_entry;
	int x;

	curr_pc = get_regs()->pc;

	for (x = 0; x < pc_line_count; x++, pce++)
	{
		if (pce->pc > curr_pc)
			return pce->pc;
	}
	return 0;
}

int get_pc_text_line(void)
{
	REG_PACK *regs = get_regs();
	int line=0;

	assert(pc_line_count >= 0 && pc_line_count < 65536);
	
	for (int x = 0; x < pc_line_count; x++)
	{
		if (pc_entry[x].pc >= regs->pc)
		{
			line = x;
			break;
		}
	}
	return line;
}

unsigned short get_pc_at_line(int line)
{
	assert(line >= 0 && line < 65536);
	return pc_entry[line].pc;
}

static char *text = NULL;
static unsigned int text_size = 1024000;
static unsigned int text_pos = 0;

void allocbuffer(void)
{
	text_pos = 0;
	text_size = 1024000;
	text = malloc(text_size);
	assert(text);
}

void freebuffer(void)
{
	free(text);
	text = NULL;
	text_pos = 0;
}

void addline(char *line)
{
	unsigned int len = (unsigned int)strlen(line);

	while (text_pos + len >= text_size)
	{
		text_size *= 2;
		char *tmp = realloc(text, text_size);
		assert(tmp);
		if (!tmp);
		text = tmp;
	}

	strcpy_s(text + text_pos, text_size+1, line);
	text_pos += len;

	return;
}

//static char line[65536 * 8];
static int local = 0;
void reset_locals()
{
	local = 0;
}


void newline(int offset, ASM_ENTRY *entry)
{
	static char line[65536 * 8];//why so big?
	char instr[256];
	int dx, dy;
	int x, y;

	unsigned short sb;
	unsigned short *sw;
	int code, loc;

	switch (entry->type)
	{
		case TYP_DATAB:
			sprintf_s(line, sizeof line, "%s\t%04X\tdb 0x%02X\n", entry->label, offset, peek_fast(entry->address));
			break;
		case TYP_DATAW:
			sprintf_s(line, sizeof line, "%s\t%04X\tdw 0x%04X\n", entry->label, offset, peek_fast(entry->address) + 256 * peek_fast(entry->address + 1));
			break;
		case TYP_ARRAYW:
			sprintf_s(line, sizeof line, "%s\t%04X\t", entry->label, offset);
			dx = entry->dim_x;
			dy = entry->dim_y;
			sw = (unsigned short *)peeka_fast(entry->address);
			for (y = 0; y < dy; y++)
			{
				if (y == 0)
				{
					strcat(line, "dw ");
				}
				else
				{
					sprintf_s(instr, sizeof instr, "\t%04X\tdw ", offset);
					strcat(line, instr);
				}
				for (x = 0; x < dx; x++)
				{
					sprintf_s(instr, sizeof instr, "0x%04X,", *sw++);
					strcat(line, instr);
				}
				strcat(line, "\n");
				offset += dx * 2;
			}
			break;
		case TYP_ARRAYB:
			sprintf_s(line, sizeof line, "%s\t%04X\t", entry->label, offset);
			dx = entry->dim_x;
			dy = entry->dim_y;
			sb = entry->address;
			for (y = 0; y < dy; y++)
			{
				if (y == 0)
				{
					strcat(line, "db ");
				}
				else
				{
					sprintf_s(instr, sizeof instr, "\t%04X\tdb ", offset);
					strcat(line, instr);
				}
				for (x = 0; x < dx; x++)
				{
					sprintf_s(instr, sizeof instr, "0x%02X,", peek_fast(sb++));
					strcat(line, instr);
				}
				strcat(line, "\n");
				offset += dx;
			}
			break;
		case TYP_CODE:
			DAsm(instr, entry->address, &code, &loc, 0);
			GetC(instr, entry->C);
			if (entry->flags & TF_SUB)
			{
				sprintf_s(line, sizeof line, "\n%s\t%s\t\t\t%s\n", entry->label, instr, entry->C);
				local = 0;
			}
			else if (entry->flags & TF_LOCAL)
				sprintf_s(line, sizeof line, "@@%d\t%04X\t%s\t\t\t%s\n", local++, offset, instr, entry->C);
			else
				sprintf_s(line, sizeof line, "%s\t%04X\t%s\t\t\t%s\n", entry->label, offset, instr, entry->C);
			break;
		case TYP_SCREEN:
			sprintf_s(line, sizeof line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_SPRITE:
			sprintf_s(line, sizeof line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_CHAR:
			sprintf_s(line, sizeof line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_ASCIIZ:
			sprintf_s(line, sizeof line, "%s\n", (char *)peeka_fast(entry->address));
			break;
		default:
			assert(0);
	}
	addline(line);
}

void default_label(ASM_ENTRY *entry)
{
	int x;
	for (x = 0; x < MAX_LABEL_LEN - 1; x++)
		entry->label[x] = ' ';
	entry->label[MAX_LABEL_LEN - 1] = '\0';
}

int get_size(int start)
{
	int c = 0;
	while (entries[start].type == TYP_NULL)
	{
		c++; start++;
	}
	return c;
}

void set_array(int start, int w, int h, int type)
{
	int size;
	int tsize;

	size = get_size(start);

	tsize = w * h;
	if (type == TYP_ARRAYW)
		tsize *= 2;
	if (tsize <= size)
	{
		entries[start].type = type;
		entries[start].dim_x = w;
		entries[start].dim_y = h;
	}
	return;
}

int dehex(char *h)
{
	int c = 0;
	int t;
	int negit = 0;

	t = 0;

	if (*h == '-')
	{
		negit = 1;
		h++;
	}
	else if (*h == '+')
	{
		h++;
	}

	while (*h != 'h')
	{
		t <<= 4;
		c = toupper((unsigned char)*h++);
		if (c >= '0' && c <= '9')
			c -= '0';
		else if (c >= 'A' && c <= 'F')
			c -= 'A' - 10;
		else
			return 0x7fffffff;
		t += c;
	}
	if (negit)
		t = -t;
	return t;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void examine_instr(char *unused, int offset, int type, int target)
{
	unused;

	switch (type)
	{
		//code dest (absolute) jump (jp)
		case M_CDST:
			entries[target].flags |= TF_LOCAL;
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "sub_%04X", target);
			entries[offset].target = target;
			break;
		//data src
		case M_DSRCW:
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "word_%04X", target);
			entries[target].type = TYP_DATAW;
			break;
		//data src
		case M_DSRCB:
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "byte_%04X", target);
			entries[target].type = TYP_DATAB;
			break;
		//data dest
		case M_DDSTW:
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "word_%04X", target);
			entries[target].type = TYP_DATAW;
			break;
		//data dest
		case M_DDSTB:
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "byte_%04X", target);
			entries[target].type = TYP_DATAB;
			break;
		//code dest relative
		case M_CDSTR:
			target += offset;
			entries[target].flags |= TF_LOCAL;
			entries[offset].target = target;
			break;
		//code dest (absolute) subroutine (call)
		case M_CDSTS:
			entries[target].flags |= TF_SUB;
			sprintf_s(entries[target].label, MAX_LABEL_LEN, "sub_%04X", target);
			entries[offset].target = target;
			break;
	}

	return;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------

static const char *rom_names[4]=
{
	"..\\resources\\roms\\48.rom",
	"..\\resources\\roms\\128.rom",
	"..\\resources\\roms\\plus2.rom",
	"..\\resources\\roms\\plus3.rom",
};

//----------------------------------------------------------------------------------------------------------
// try to do as much automatic code analysis as possible
//----------------------------------------------------------------------------------------------------------
void disassemble()
{
	unsigned char *cptr;
	int size;
	int x;
	FILE *r;
	int start;
	int type, target;
	char line[256];

	//tag entire thing as unknown
	for (x = 0; x < 65536; x++)
	{
		entries[x].address = (unsigned short)x;
		entries[x].type = TYP_NULL;
		entries[x].target = -1;
	}

	//fill in some pre-requisites
	strcpy(entries[0].label, "start");
	set_array(0, 32, 4*128, TYP_ARRAYB);

	strcpy(entries[0x4000].label, "screen");
	set_array(0x4000, 32, 192, TYP_ARRAYB);

	strcpy(entries[0x4000+0x1800].label, "attributes");
	set_array(0x5800, 32, 24, TYP_ARRAYB);

	//gfx_auto(0x4000, 256, 192, GFX_SCREEN|GFX_ATTR, "screen.bmp");
	//entries[0x4000].type = TYP_SCREEN;
	//strcpy(entries[0x4000].screen_data.fname, "screen.bmp");
	//entries[0x4000].screen_data.flags = GFX_SCREEN|GFX_ATTR;
	//entries[0x4000].screen_data.w = 256;
	//entries[0x4000].screen_data.h = 192;

	strcpy(entries[0x4000+0x1B00].label, "printerbuffer");
	set_array(0x5B00, 32, 4, TYP_ARRAYB);
	strcpy(entries[0x4000+0x1C00].label, "sysvars");
	strcpy(entries[0x4000+0x1DDF].label, "basicprogram");

	unsigned char *code = malloc(65536);
	assert(code != NULL);

	//load the correct rom, and disassemble it
	int rom_no = 0;
	if (rom_no < 4)
	{
		r = fopen(rom_names[rom_no], "rb");
		if (r)
		{
			fread(code, 0x4000, 1, r);
			fclose(r);
			x = 0;
			cptr = code;
			do
			{
				if (entries[x].type == TYP_NULL)
				{
					entries[x].type = TYP_CODE;
					//size = DAsm(line, cptr, &type, &target);
					size = DAsm(line, (unsigned short)x, &type, &target, (unsigned short)x);
					examine_instr(line, x, type, target);
					x += size;
					cptr += size;
				}
				else
				{
					switch (entries[x].type)
					{
						case TYP_DATAB:
							x+=1;
							cptr+=1;
							break;
						case TYP_DATAW:
							x+=2;
							cptr+=2;
							break;
						case	TYP_ARRAYB:
						case	TYP_ARRAYW:
						case	TYP_SCREEN:
						case	TYP_SPRITE:
						case	TYP_CHAR:
						case	TYP_ATTRIBUTES:
						case	TYP_ASCIIZ:
							x+=1;
							cptr+=1;
							break;
						default:
							assert(0);
					}
				}
			} while (cptr < code+0x4000);
		}
	}

	//here, or here abouts, the code starts
	cptr = code+0x04000+0x1ddf;
	x = 0x4000+0x1ddf;
	do
	{
		if (entries[x].type == TYP_NULL)
		{
			entries[x].type = TYP_CODE;
			//size = DAsm(line, cptr, &type, &target);
			size = DAsm(line, (unsigned short)x, &type, &target, (unsigned short)x);
			examine_instr(line, x, type, target);
			x += size;
			cptr += size;
		}
		else
		{
			switch (entries[x].type)
			{
				case TYP_DATAB:
					x+=1;
					cptr+=1;
					break;
				case TYP_DATAW:
					x+=2;
					cptr+=2;
					break;
				case	TYP_ARRAYB:
				case	TYP_ARRAYW:
				case	TYP_SCREEN:
				case	TYP_SPRITE:
				case	TYP_CHAR:
				case	TYP_ATTRIBUTES:
				case	TYP_ASCIIZ:
					x+=1;
					cptr+=1;
					break;
				default:
					assert(0);
			}
		}
	} while (cptr < code+65536);

	//generate the text
	allocbuffer();

	reset_locals();
	if (rom_no == 4)
		start = 0x4000;
	else
		start = 0;
	for (x = start; x < 65536; x++)
	{
		if (entries[x].type != TYP_NULL)
			newline(x, entries+x);
	}
	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)text);

	freebuffer();

	free(code);

return;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void disassemble_plain(void)
{
	char line[256];
	int size;
	int z;

	int line_no = 0;
	unsigned int pc;

	allocbuffer();

	pc = 0;
	do
	{
		//log the start of the instruction
		assert(line_no >= 0 && line_no < 65536);
		pc_entry[line_no++].pc = (unsigned short)pc;

		//get the number of bytes in the instruction, and the disassembly
		char disasm[256];
		int type;//extended code
		int target;//target of jump/call
		size = DAsm(disasm, (unsigned short)pc, &type, &target, (unsigned short)pc);
		
		char *t = line;
		//the address of the instruction
		t += sprintf_s(t, line-t+256, "%04X ", pc);

		//the hex bytes of the instruction, with padding if < 4
		for (z = 0; z < size; z++)
			t += sprintf_s(t, line-t+256, "%02X ", peek_fast((unsigned short)(pc+z)));
		for (; z < 4; z++)
			t += sprintf_s(t, line - t + 256, "   ");

		//finally, the disassembled instruction
		t += sprintf_s(t, line - t + 256, "%s\n", disasm);

		//add the line to the text block
		addline(line);

		pc += size;

	} while (pc < 65536);

	pc_line_count = line_no;

	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)text);
	
	freebuffer();
}

void get_name(void)
{
}

void tag(int type)
{
	type;
}

