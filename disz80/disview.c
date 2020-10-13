//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserverd
//---------------------------------------------------------------------------------------
#define _CRT_SECURE_NO_WARNINGS

#define _WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <richedit.h>

#include "resource.h"
extern HWND dis_dialog;

#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include <assert.h>
#include <ctype.h>

#include "disview.h"
#include "emu.h"
#include "machine.h"
#include "dasm.h"
#include "z80toC.h"
#include "logger.h"
#include "daos.h"
#include "basic.h"
#include "labels.h"
#include "coverage.h"

static ASM_ENTRY entries[65536];

//pc_entry contains the pc for each line number
typedef struct
{
	unsigned short pc;
} PC_ENTRY;

//line entry contains the line number for each pc
typedef struct
{
	int line_no;
} LINE_ENTRY;

static PC_ENTRY pc_entry[655360];
static LINE_ENTRY line_entry[65536];
static int pc_entry_count;

//given a pc, what is the line number
int get_line_at_pc(unsigned short pc)
{
	return line_entry[pc].line_no;
}

int get_line_at_current_pc(void)
{
	return get_line_at_pc(get_regs()->pc);
}

//given a line on the display, what is the pc
//comment/blank lines share the pc of the next instruction
unsigned short get_pc_at_line(int line)
{
	if (line >= 0 && line < pc_entry_count)
		return pc_entry[line].pc;
	return 0;
}

//used to put a temporary breakpoint at next instruction
unsigned short find_next_pc(void)
{
	int curr_line = get_line_at_pc(get_regs()->pc);
	return get_pc_at_line(curr_line + 1);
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

	strcpy_s(text + text_pos, len+1, line);
	text_pos += len;

	return;
}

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
	M_TYPE code;
	int loc;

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
	int pc;
	FILE *r;
	int start;
	M_TYPE type;
	int target;
	char line[256];

	//tag entire thing as unknown
	for (pc = 0; pc < 65536; pc++)
	{
		entries[pc].address = (unsigned short)pc;
		entries[pc].type = TYP_NULL;
		entries[pc].target = -1;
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
			pc = 0;
			cptr = code;
			do
			{
				if (entries[pc].type == TYP_NULL)
				{
					entries[pc].type = TYP_CODE;
					//size = DAsm(line, cptr, &type, &target);
					size = DAsm(line, (unsigned short)pc, &type, &target, (unsigned short)pc);
					examine_instr(line, pc, type, target);
					pc += size;
					cptr += size;
				}
				else
				{
					switch (entries[pc].type)
					{
						case TYP_DATAB:
							pc+=1;
							cptr+=1;
							break;
						case TYP_DATAW:
							pc+=2;
							cptr+=2;
							break;
						case	TYP_ARRAYB:
						case	TYP_ARRAYW:
						case	TYP_SCREEN:
						case	TYP_SPRITE:
						case	TYP_CHAR:
						case	TYP_ATTRIBUTES:
						case	TYP_ASCIIZ:
							pc+=1;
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
	pc = 0x4000+0x1ddf;
	do
	{
		if (entries[pc].type == TYP_NULL)
		{
			entries[pc].type = TYP_CODE;
			//size = DAsm(line, cptr, &type, &target);
			size = DAsm(line, (unsigned short)pc, &type, &target, (unsigned short)pc);
			examine_instr(line, pc, type, target);
			pc += size;
			cptr += size;
		}
		else
		{
			switch (entries[pc].type)
			{
				case TYP_DATAB:
					pc+=1;
					cptr+=1;
					break;
				case TYP_DATAW:
					pc+=2;
					cptr+=2;
					break;
				case	TYP_ARRAYB:
				case	TYP_ARRAYW:
				case	TYP_SCREEN:
				case	TYP_SPRITE:
				case	TYP_CHAR:
				case	TYP_ATTRIBUTES:
				case	TYP_ASCIIZ:
					pc+=1;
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
	for (pc = start; pc < 65536; pc++)
	{
		if (entries[pc].type != TYP_NULL)
			newline(pc, entries+pc);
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
		//ui
		//pc_entry is the PC for each line number (if multiple lines generated, set them all the the pc)
		pc_entry[pc_entry_count++].pc = (unsigned short)pc;
		//line_entry is the line number for each PC
		line_entry[pc].line_no = line_no++;

		//get the number of bytes in the instruction, and the disassembly
		char disasm[256];
		M_TYPE type;//extended code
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

#define IS_LIBRARY(x) ((x).source == LIBRARY)
#define IS_MANUAL(x) ((x).source == MANUAL)

void dedupe(void)
{
	bulk_insert_begin();

	DB_RES *res = search_labels();
	ZX_LABEL *label = (ZX_LABEL *)res->rows;

	for (int i = 0; i < res->count; i++)
	{
		for (int j = 0; j < res->count; j++)
		{
			if (j != i)
			{
	/*
	LIBRARY=0,//rom labels
	AUTO=1,//unused
	MANUAL=2,//typed in by hand
	BUILTIN=3,//used only while disassembling unknown areas
	COVERAGE=4,//generated by coverage
	PCTRACE=5,//generated by PC tracing
	*/
				if (label[i].address == label[j].address)
				{
					//manual beats everything
					//library beats auto
					//newest beats oldest
					if (IS_MANUAL(label[i]) && !IS_MANUAL(label[j]))
						delete_label(&label[j]);
					else if (!IS_MANUAL(label[i]) && IS_MANUAL(label[j]))
						delete_label(&label[i]);
					else if (IS_LIBRARY(label[i]) && !IS_LIBRARY(label[j]))
						delete_label(&label[j]);
					else if (!IS_LIBRARY(label[i]) && IS_LIBRARY(label[j]))
						delete_label(&label[i]);
					else if (label[i].time > label[j].time)
						delete_label(&label[j]);
					else
						delete_label(&label[i]);
				}
			}
		}
	}

	bulk_insert_end();
	free_result(res);
}

static DB_RES *labelres = NULL;
static DB_RES *typeres = NULL;
static char db_loaded = 0;
void disview_close(void)
{
	if (labelres != NULL)
		free_result(labelres);
	if (typeres != NULL)
		free_result(typeres);
	labelres = NULL;
	typeres = NULL;
}

void disview_database_changed(void)
{
	elog("[DIS] database change\n");
	disview_close();

	labelres = search_labels();
	typeres = search_types();
	db_loaded = 1;

	reset_coverage();
	disview_get_labels();
	disassemble_advanced();
}

void disview_apply_coverage(void)
{
	if (db_loaded)
	{
		disview_close();
		db_loaded = 0;

		apply_coverage();

		start_pc_trace();

		dedupe();

		db_loaded = 1;

		labelres = search_labels();
		typeres = search_types();

		disview_get_labels();
		disassemble_advanced();
	}
}

void disview_get_labels(void)
{
	SendDlgItemMessage(dis_dialog, IDC_LABELS, LB_RESETCONTENT, 0, 0);

	if (!db_loaded) return;

	ZX_LABEL *label = (ZX_LABEL *)labelres->rows;
	int count = labelres->count;
	while (count--)
	{
		SendDlgItemMessage(dis_dialog, IDC_LABELS, LB_ADDSTRING, 0, (LPARAM)label->name);
		label++;
	}
}

char *pc_to_label(unsigned short target, signed char o, unsigned short pc)
{
	static char labeltext[1000];
	o; pc;

	if (!db_loaded)
	{
		sprintf_s(labeltext, 1000, "%04X", target);
		return labeltext;
	}

	ZX_LABEL *label = (ZX_LABEL *)labelres->rows;
	ZX_LABEL *lastlabel = NULL;
	int count = labelres->count;

	/*
	unsigned char t[10] = { 0 };
	wchar_t wc = 0x2191;
	WideCharToMultiByte(CP_UTF8, 0, &wc, 1, (LPSTR)t, 10, NULL, FALSE);
	//e2 86 91
	wc = 0x2193;
	WideCharToMultiByte(CP_UTF8, 0, &wc, 1, (LPSTR)t, 10, NULL, FALSE);
	//e2 86 93

	//+U2191 up arrow
	//+U2193 down arrow
	*/

	while (count--)
	{
		if (target < label->address)
		{
			if (target != label->address)
			{
				label = lastlabel;
				if (label == NULL) break;
			}

			char *dir = "";
			//if (target < pc) dir = "\xe2\x86\x91";
			//else if (target > pc) dir = "\xe2\x86\x93";

			unsigned short offset = target - label->address;
			if (offset == 0)
				sprintf_s(labeltext, 1000, "%s%s", label->name, dir);
			else if (offset < 256)
				sprintf_s(labeltext, 1000, "%s+%02Xh%s", label->name, (unsigned int)offset, dir);
			else
				sprintf_s(labeltext, 1000, "%s+%04Xh%s", label->name, (unsigned int)offset, dir);

			return labeltext;
		}
		lastlabel = label;
		label++;
	}
	sprintf_s(labeltext, 1000, "%04Xh", target);
	return labeltext;
}

void disview_skip_to_label(char *name)
{
	ZX_LABEL *label = (ZX_LABEL *)labelres->rows;
	int count = labelres->count;

	while (count--)
	{
		if (strcmp(name, label->name) == 0)
		{
			int line = get_line_at_pc(label->address);

			//scroll text
			int charidx = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line, 0);
			int charidx2 = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line + 1, 0);
			if (charidx >= 0)
			{
				CHARRANGE range;
				range.cpMin = max(charidx, 1);
				range.cpMax = charidx2 - 1;

				SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&range);
				SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SCROLLCARET, 0, 0);
				SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETSEL, (WPARAM)-1, 0);
			}
			break;
		}
		label++;
	}
}

void disview_skip_to_pc(void)
{
	int charidx;
	int charidx2;
	CHARFORMAT charf;
	static CHARRANGE last_range;

	charf.cbSize = sizeof(CHARFORMAT);
	charf.dwMask = CFM_COLOR;
	charf.dwEffects = 0;
	charf.yHeight = 0;
	charf.yOffset = 0;
	charf.crTextColor = 0x0000ff;
	charf.bCharSet = 0;
	charf.bPitchAndFamily = 0;
	charf.szFaceName[0] = '\0';

	charf.crTextColor = 0;
	last_range.cpMin = 0;
	last_range.cpMax = -1;
	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&last_range);
	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);

	//scroll text
	int line = get_line_at_current_pc();
	charidx = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line, 0);
	charidx2 = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line + 1, 0);
	if (charidx >= 0)
	{
		CHARRANGE range;
		range.cpMin = max(charidx, 1);
		range.cpMax = charidx2 - 1;
		last_range = range;

		charf.crTextColor = 0x0000ff;
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&range);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SCROLLCARET, 0, 0);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETSEL, (WPARAM)-1, 0);
	}
}

void disassemble_advanced(void)
{
	if (!db_loaded)
	{
		disassemble_plain();
		return;
	}

	gen_rom_labels();

	ZX_LABEL *label = (ZX_LABEL *)labelres->rows;
	ZX_LABEL *lastlabel = label + labelres->count;

	char *output = malloc(10000000);
	char *t = output;
	t += sprintf_s(t, 10000000, "\xef\xbb\xbf");//UTF-8 BOM

	int pc = 0;
	int line = 0;

	struct
	{
		unsigned short address;
		char *label;
		char *asm;
		char *xrefs;
		char *comment;
		char *autocomment;
	} row = { 0 };

	static ZX_TYPE *types[65536];
	{
		//todo: optimise this
		ZX_TYPE *type = (ZX_TYPE *)typeres->rows;

		static ZX_TYPE builtin_code_type = { 0 };
		builtin_code_type.address = 0;
		builtin_code_type.size = 65536;
		builtin_code_type.type = CODE;
		builtin_code_type.source = BUILTIN;
		
		for (int i = 0; i < 65536; i++)
			types[i] = &builtin_code_type;

		int count = typeres->count;
		while (count--)
		{
			for (unsigned int i = type->address; i < type->address + type->size; i++)
				types[i] = type;
			type++;
		}
	}

	//todo: analysis step

	static int cxrefs[65536];
	static int dxrefs[65536];
	memset(cxrefs, 0, sizeof cxrefs);
	memset(dxrefs, 0, sizeof dxrefs);

	static ZX_TYPE builtin_defb_type = { 0 };
	builtin_defb_type.address = 0;
	builtin_defb_type.size = 65536;
	builtin_defb_type.type = DEFB;
	builtin_defb_type.source = BUILTIN;

	static ZX_TYPE builtin_defw_type = { 0 };
	builtin_defw_type.address = 0;
	builtin_defw_type.size = 65536;
	builtin_defw_type.type = DEFW;
	builtin_defw_type.source = BUILTIN;

	pc = 0;
	while (pc < 65536)
	{
		char asm[100];
		M_TYPE type;
		int target;

		static ZX_TYPE builtin_defc_type = { 0 };
		builtin_defc_type.address = 0;
		builtin_defc_type.size = 65536;
		builtin_defc_type.type = DEFC;
		builtin_defc_type.source = BUILTIN;

		if (peek_fast((unsigned short)pc) == 0xCF)//rst 8h, 207 - 'ERROR-1' error handler
			types[pc + 1] = &builtin_defb_type;

		if (pc < 16384 && peek_fast((unsigned short)pc) == 0xEF)//rst 28h, 239 - 'FP-CALC' fp math handler, ending with 38h end-calc
		{
			unsigned int i = pc+1;
			//while (i < (unsigned short)pc + 100)
			while (i < 65536)
			{
				types[i] = &builtin_defc_type;
				if (peek_fast((unsigned short)i) == 0x38)
					break;
				i++;
			}
		}

		int size = DAsm(asm, (unsigned short)pc, &type, &target, (unsigned short)pc);
		switch (type)
		{
			//code dest (absolute) jump (jp)
			case M_CDST:
				cxrefs[target] = pc;
				break;
			//data src
			case M_DSRCW:
				dxrefs[target] = pc;
				types[target] = &builtin_defw_type;
				types[target+1] = &builtin_defw_type;
				break;
			//data src
			case M_DSRCB:
				dxrefs[target] = pc;
				types[target] = &builtin_defb_type;
				break;
			//data dest
			case M_DDSTW:
				dxrefs[target] = pc;
				types[target] = &builtin_defw_type;
				types[target + 1] = &builtin_defw_type;
				break;
			//data dest
			case M_DDSTB:
				dxrefs[target] = pc;
				types[target] = &builtin_defb_type;
				break;
			//code dest relative
			case M_CDSTR:
				target += pc;
				cxrefs[target] = pc;
				break;
			//code dest (absolute) subroutine (call)
			case M_CDSTS:
				cxrefs[target] = pc;
				break;
		}
		pc += size;
	}

	//ui
	pc = 0;
	pc_entry_count = 0;
	line = 0;

	while (pc < 65536)
	{
		//address
		row.address = (unsigned short)pc;

		int size = 0;

		if (types[pc]->type == CODE)
		{
			//asm
			static char asm[256];
			M_TYPE type;//extended code
			int target;//target of jump/call
			size = DAsm(asm, (unsigned short)pc, &type, &target, (unsigned short)pc);
			row.asm = asm;

			//autocomment
			row.autocomment = NULL;
		}
		else if (types[pc]->type == DEFB || types[pc]->type == DEFM || types[pc]->type == STRUCT)
		{
			//asm
			static char defb[100];
			unsigned char b = peek_fast((unsigned short)pc);
			sprintf_s(defb, 100, "defb %02Xh", b);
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
		else if (types[pc]->type == DEFC)
		{
			//asm
			static char defb[100];
			unsigned char b = peek_fast((unsigned short)pc);
			sprintf_s(defb, 100, "defb %02Xh,%s", b, get_calculator_label(b));
			row.asm = defb;

			//autocomment
			row.autocomment = NULL;

			size = 1;
		}
		else if (types[pc]->type == DEFW)
		{
			//asm
			static char defw[100];
			unsigned short b = peek_fastw((unsigned short)pc);
			sprintf_s(defw, 100, "defw %04Xh", b);
			row.asm = defw;

			//autocomment
			row.autocomment = NULL;

			size = 2;
		}
		else if (types[pc]->type == DEFA)
		{
			//asm
			static char defw[100];
			unsigned short b = peek_fastw((unsigned short)pc);
			sprintf_s(defw, 100, "defw %s", pc_to_label(b, 0, (unsigned short)pc));
			row.asm = defw;

			//autocomment
			row.autocomment = NULL;

			size = 2;
		}
		else if (types[pc]->type == DEFS)
		{
			ZX_TYPE *curr_type = types[pc];
			int defb = pc;
			while (defb < 65536 && types[defb++] == curr_type)
				size++;

			static char defs[100];
			sprintf_s(defs, 100, "defs %d", size);
			row.asm = defs;

			//autocomment
			row.autocomment = NULL;
		}
		else
		{
			assert(0);
		}

		if (label && pc >= label->address)
		{
			row.label = label->name;
			do
			{
				label++;
				if (label == lastlabel)
					label = NULL;
			} while (label && label->address == pc);
		}
		else
		{
			row.label = NULL;
		}

		//xrefs
		if (cxrefs[pc])
		{
			//todo: look up the label at cxrefs[pc]
			static char tmp[100];
			sprintf_s(tmp, 100, "CODE XREF: %04Xh,%s", cxrefs[pc], pc_to_label((unsigned short)cxrefs[pc], 0, (unsigned short)pc));
			row.xrefs = tmp;
		}
		else if (dxrefs[pc])
		{
			//todo: look up the label at cxrefs[pc]
			static char tmp[100];
			sprintf_s(tmp, 100, "DATA XREF: %04Xh,%s", dxrefs[pc], pc_to_label((unsigned short)dxrefs[pc], 0, (unsigned short)pc));
			row.xrefs = tmp;
		}
		else
		{
			row.xrefs = NULL;
		}
		//comment
		row.comment = NULL;

		t += sprintf_s(t, 1000, "%04X %-15s %-20s ; %-5s %s %s", row.address, row.label ? row.label : "", row.asm, row.autocomment ? row.autocomment : "", row.xrefs ? row.xrefs : "", row.comment ? row.comment : "");
		t += sprintf_s(t, 1000, "\r\n");

		//ui
		//pc_entry is the PC for each line number (if multiple lines generated, set them all to the pc)
		pc_entry[pc_entry_count++].pc = (unsigned short)pc;
		pc += size;

		//line_entry is the line number for each PC
		//(if multiple lines generated, set them all to the line containing the disassembly, which is usually the last one)
		for (unsigned short i = 0; i < size; i++)
			line_entry[(unsigned short)(pc+i)].line_no = line;
		line++;
	}

	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)output);
	
	free(output);
}

//---------------------------------------------------------------------------------------

typedef enum
{
	BT_FALLTHROUGH = 0,
	BT_JP = 1,
	BT_JR = 2,
	BT_CALL = 3
} BRANCH_TYPE;

typedef struct __BRANCH_NODE__
{
	unsigned short start;	//start of this block
	unsigned short ret;		//address of the ending ret instruction
	unsigned int end;		//one past the end of the block so (start,end] is the block

	unsigned short from;	//address of the branch/jump instruction
	unsigned short to;		//target of the branch/jump

	struct __BRANCH_NODE__ *taken;
	struct __BRANCH_NODE__ *nottaken;

	BRANCH_TYPE branchtype;	//type af branch taken to get here
	char visited;

} BRANCH_NODE;

static BRANCH_NODE *nodes[65536];
static int node_idx;

static BRANCH_NODE *new_node(int start, BRANCH_TYPE branchtype)
{
	if (start > 65535 || start < 0)
		return NULL;

	for (int i = 0; i < node_idx; i++)
	{
		if (start == nodes[i]->start)
		{
			nodes[i]->visited = 1;
			if (branchtype > nodes[i]->branchtype)
				nodes[i]->branchtype = branchtype;

			return nodes[i];
		}
	}

	BRANCH_NODE *c = calloc(1, sizeof * c);
	assert(c);
	c->start = (unsigned short)start;
	c->branchtype = branchtype;
	nodes[node_idx++] = c;
	return c;
}

static void trace(BRANCH_NODE *curr);

int nc(const void *s0, const void *s1)
{
	BRANCH_NODE *bs0 = *(BRANCH_NODE **)s0;
	BRANCH_NODE *bs1 = *(BRANCH_NODE **)s1;
	return (int)bs0->start - (int)bs1->start;
}

void start_pc_trace(void)
{
	elog("tracing...\n");
	memset(nodes, 0, sizeof nodes);
	node_idx = 0;
	REG_PACK *regs = get_regs();
	trace(new_node(regs->pc,0));

	elog("found %d blocks...fixing overlaps...", node_idx);

	//some of the blocks will overlap, where we have jumped into an existing block but not at the top.
	//split those blocks and link everything up
	//elog("\n");

	//static BRANCH_NODE *sorter[65536];
	//for (int i = 0; i < node_idx; i++)
	//	sorter[i] = nodes[i];
	//qsort(sorter, node_idx, sizeof(BRANCH_NODE *), nc);
	//for (int i = 0; i < node_idx; i++)
	//	elog("%04X->%04X\n", sorter[i]->start, sorter[i]->end);
	//elog("\n");

	BRANCH_NODE *curr, *over;
	char dirty;
	do
	{
		dirty = 0;
		for (int i = 0; i < node_idx; i++)
		{
			curr = nodes[i];

			for (int j = i + 1; j < node_idx; j++)
			{
				over = nodes[j];

				if (over->start >= curr->start && over->start < curr->end)
				{
					//the blocks overlap
					//elog("%u->%u overlaps with %u->%u\n", curr->start, curr->end, over->start, over->end);

					//shrink curr to only go as far as the start of overlapping block
					curr->end = over->start;

					//clear out its jumps/calls/ret/end
					//the taken/nottaken branches from overlapping block will be the same
					curr->ret = 0;//doesn't finish with a ret/jump/call
					curr->from = 0;
					curr->to = 0;

					//point it at the overlapping block on the nottaken path
					curr->nottaken = over;
					curr->taken = NULL;

					//elog("resolved %u->%u , %u->%u\n\n", curr->start, curr->end, over->start, over->end);

					//restart the process
					//dirty = 1;
					//break;
				}
			}
			//if (dirty) break;
		}
	} while (dirty);

	//elog("nodes\n");
	//for (int i = 0; i < node_idx; i++)
	//	elog("%d->%d\n", nodes[i]->start, nodes[i]->end);
	//elog("\n");
	
	//now the nodes contain all the code
	//with those marked as branchtype == CALL as subroutines
	bulk_insert_begin();

	for (int i = 0; i < node_idx; i++)
	{
		ZX_TYPE zxt = { 0 };
		zxt.type = CODE;
		zxt.address = nodes[i]->start;
		zxt.size = nodes[i]->end - nodes[i]->start;
		zxt.source = PCTRACE;
		save_type(&zxt);

		char name[100];
		if (nodes[i]->branchtype == CALL)
			sprintf_s(name, 100, "SUB%04X", nodes[i]->start);
		else
			sprintf_s(name, 100, "L%04X", nodes[i]->start);

		ZX_LABEL zxl = { 0 };
		zxl.address = nodes[i]->start;
		zxl.name = name;
		zxl.source = PCTRACE;
		save_label(&zxl);
	}

	bulk_insert_end();

	while (--node_idx >= 0)
	{
		free(nodes[node_idx]);
		nodes[node_idx] = NULL;
	}

	elog("done!\n");
}

static void trace(BRANCH_NODE *curr)
{
	if (curr == NULL) return;
	if (curr->visited) return;

	static char disasm[256];
	M_TYPE type;//extended code
	int target;//target of jump/call

	int pc = curr->start;

	do
	{
		unsigned char ins = peek_fast((unsigned short)pc);

		// returns - if we hit a return, that's the end of the block

		if ((ins == 0xC9) || // ret C9 (201)
			(ins == 0xED && peek_fast((unsigned short)(pc + 1)) == 0x4D) || //reti ED 4D (237 77)
			(ins == 0xED && peek_fast((unsigned short)(pc + 1)) == 0x6D))   //retn ED 6D (237 109)
		{
			curr->ret = (unsigned short)pc;
			curr->end = pc + 1 + (ins == 0xED);
			return;
		}

		// dead ends - if we hit a jump where the address is computed, that's a dead end

		if ((ins == 0xE9) || // jp (hl) E9 (223)
			((ins == 0xDD || ins == 0xFD) && peek_fast((unsigned short)(pc + 1)) == 0xE9))// jp (ix) DD E9 (221 223) or jp (iy) FD E9 (237 223),
		{
			curr->end = pc + 1 + (ins == 0xDD || ins == 0xFD);
			return;
		}

		int size = DAsm(disasm, (unsigned short)pc, &type, &target, (unsigned short)pc);

		pc += size;

		switch (type)
		{
			case M_CDST: //jump abs
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)target;
				curr->end = pc;

				curr->taken = new_node(target, BT_JP);
				trace(curr->taken);

				//if it's an unconditional jump (jp NN, C3 (195)) don't follow the drop through case
				if (peek_fast((unsigned short)(pc - size)) != 0xC3)
				{
					curr->nottaken = new_node(pc, BT_FALLTHROUGH);
					trace(curr->nottaken);
				}
				
				return;

			case M_CDSTR: //jump rel
				//care, because pc+target can wrap over the end of memory
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)pc + (signed char)target;
				curr->end = pc;

				curr->taken = new_node(pc + (signed char)target, BT_JR);
				trace(curr->taken);

				curr->nottaken = new_node(pc, BT_FALLTHROUGH);
				trace(curr->nottaken);

				return;

			case M_CDSTS: //call abs
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)target;
				curr->end = pc;

				curr->taken = new_node(target, BT_CALL);
				trace(curr->taken);
				
				curr->nottaken = new_node(pc, BT_FALLTHROUGH);
				trace(curr->nottaken);
				
				return;
		}

	} while (pc<65536);

	//wrapped around the end of memory
	curr->end = 65536;
	
	//pc should not drop off the end of RAM...
}
