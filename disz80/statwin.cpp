//----------------------------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//----------------------------------------------------------------------------------------------------------
#include <windows.h>
#include <richedit.h>
#include <stdio.h>

#include <assert.h>

#include "resource.h"

#include "zxgfx.h"
#include "statwin.h"
#include "files.h"
#include "tapes.h"
#include "machine.h"
#include "emu.h"
#include "dasm.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static HWND coverage_window;

static HWND stats_dialog;
static HWND mem_dialog;
static HWND reg_dialog;
static HWND zxgfx_dialog;
static HWND stack_dialog;
static HWND fpu_dialog;
static HWND pctrace_dialog;

static PC_ENTRY pc_entry[65536];
static int pc_line_count;
static char coverage_class[] = "speccovCLASS";

extern HWND dis_dialog;
extern HWND dis_window;


static char regs_text[1024];
static char mem_text[210000+100000];

extern int code_stats[7][256];
extern int coverage[65536];
extern const char * const *mnemtab[7];

extern unsigned short pc_track[];
extern int pc_track_pos;

static CHARRANGE last_range;

extern MACHINE *machine;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short get_pc_entry(unsigned int line)
{
	return pc_entry[line].pc;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK CoverageWindowProc(
  HWND hwnd,      // handle to window
  UINT uMsg,      // message identifier
  WPARAM wParam,  // first message parameter
  LPARAM lParam   // second message parameter
)
{
	switch (uMsg)
	{
		case WM_ERASEBKGND:
			return 1;

//		case WM_PAINT:
//			{
//			PAINTSTRUCT paint={0};
//			paint.hdc = (HDC)wParam;
//			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))
//			{
//				BeginPaint(hwnd, &paint);
//				paint_screen(paint.hdc);
//				EndPaint(hwnd, &paint);
//			}
//			}
//			break;
//
//		case WM_KEYDOWN:
//			process_kbd_message(wParam, 1);
//			break;
//		case WM_KEYUP:
//			process_kbd_message(wParam, 0);
//			break;

		case WM_CLOSE:
			break;

		default:
			return DefWindowProc(hwnd, uMsg, wParam, lParam);
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK RegDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{

	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK MemDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_MEMORY, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK StatsDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{

	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK TraceDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{

	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK StackDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	
	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_STACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STACK, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK FPStackDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	
	lParam; wParam;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			CHARFORMAT charfmt;

			charfmt.cbSize = sizeof(CHARFORMAT);
			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8*20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy(charfmt.szFaceName, "Courier New");

			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;
	}
return 0;
}


//extern SNA_HEADER start_regs;
void show_startup()
{
	char regs[4096];
	/*
	const char name[16][6]=
	{
		"I    ",
		"HL'  ",
		"DE'  ",
		"BC'  ",
		"AF'  ",
		"HL   ",
		"DE   ",
		"BC   ",
		"IX   ",
		"IY   ",
		"Int  ",
		"R    ",
		"AF   ",
		"SP   ",
		"IM   ",
		"Bord "
	};

	sprintf(regs, "%s%02X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%02X\n%s%04X\n%s%04X\n%s%02X\n%s%02X\n",
		name[0],  start_regs.I,             
		name[1],  start_regs.HL_alt,       
		name[2],  start_regs.DE_alt,       
		name[3],  start_regs.BC_alt,       
		name[4],  start_regs.AF_alt,       
		name[5],  start_regs.HL,           
		name[6],  start_regs.DE,           
		name[7],  start_regs.BC,           
		name[8],  start_regs.IX,           
		name[9],  start_regs.IY,           
		name[10], start_regs.interrupt,     
		name[11], start_regs.R,             
		name[12], start_regs.AF,           
		name[13], start_regs.SP,           
		name[14], start_regs.interrupt_mode,
		name[15], start_regs.border_colour);
	*/
	sprintf(regs, "unfinished :-(");
	MessageBox(dis_window, regs, "Startup Registers", MB_OK);

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static ASM_ENTRY entries[65536];

static char *text=NULL;
static unsigned int text_size = 1024000;
static unsigned int text_pos = 0;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void addline(char *line)
{
	size_t l = strlen(line);

	while (l + text_pos >= text_size)
	{
		text_size *= 2;
		text = (char *)realloc(text, text_size);
		assert(text);
	}
	strcpy(text+text_pos, line);
	text_pos += l;
	text[text_pos]='\0';
return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static char line[65536*8];
static int local = 0;
static void reset_locals()
{
	local = 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void GetC(char *c, char *d)
{
	c;d;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void newline(int offset, ASM_ENTRY *entry)
{
	char instr[256];
	int dx, dy;
	int x, y;
//	unsigned char *sb;
	unsigned short sb;
	unsigned short *sw;
	int code, loc;

	switch (entry->type)
	{
		case TYP_DATAB:
			sprintf(line, "%s\t%04X\tdb 0x%02X\n", entry->label, offset, machine->peek_fast(entry->address));
			break;
		case TYP_DATAW:	
			sprintf(line, "%s\t%04X\tdw 0x%04X\n", entry->label, offset, machine->peek_fast(entry->address)+256*machine->peek_fast(entry->address+1));
			break;
		case TYP_ARRAYW:
			sprintf(line, "%s\t%04X\t", entry->label, offset);
			dx = entry->dim_x;
			dy = entry->dim_y;
			sw = (unsigned short *)entry->address;
			for (y = 0; y < dy; y++)
			{
				if (y == 0)
				{
					strcat(line, "dw ");
				}
				else
				{
					sprintf(instr, "\t%04X\tdw ", offset);
					strcat(line, instr);
				}
				for (x = 0; x < dx; x++)
				{
					sprintf(instr, "0x%04X,", *sw++);
					strcat(line, instr);
				}
				strcat(line, "\n");
				offset += dx*2;
			}
			break;
		case TYP_ARRAYB:
			sprintf(line, "%s\t%04X\t", entry->label, offset);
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
					sprintf(instr, "\t%04X\tdb ", offset);
					strcat(line, instr);
				}
				for (x = 0; x < dx; x++)
				{
					sprintf(instr, "0x%02X,", machine->peek_fast(sb++)); 
					strcat(line, instr);
				}
				strcat(line, "\n");
				offset += dx;
			}
			break;
		case TYP_CODE:
			DAsm(instr, entry->address, &code, &loc);
			GetC(instr, entry->C);
			if (entry->flags & TF_SUB)
			{
				sprintf(line, "\n%s\t%s\t\t\t%s\n", entry->label, instr, entry->C);
				local = 0;
			}
			else if (entry->flags & TF_LOCAL)
				sprintf(line, "@@%d\t%04X\t%s\t\t\t%s\n", local++, offset, instr, entry->C);
			else
				sprintf(line, "%s\t%04X\t%s\t\t\t%s\n", entry->label, offset, instr, entry->C);
			break;
		case TYP_SCREEN:
			sprintf(line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_SPRITE:
			sprintf(line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_CHAR:
			sprintf(line, "%s\t%dx%d %s\n", entry->label, entry->screen_data.w, entry->screen_data.h, entry->screen_data.fname);
			break;
		case TYP_ASCIIZ:
			sprintf(line, "%s\n", (char *)entry->address);
			break;
		default:
			assert(0);
	}
	addline(line);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void default_label(ASM_ENTRY *entry)
{
	int x;
	for (x = 0; x < MAX_LABEL_LEN-1; x++)
		entry->label[x] = ' ';
	entry->label[MAX_LABEL_LEN-1]='\0';
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static int get_size(int start)
{
	int c = 0;
	while (entries[start].type == TYP_NULL)
	{
		c++; start++;
	}
return c;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void set_array(int start, int w, int h, int type)
{
	int size;
	int tsize;

	size = get_size(start);

	tsize = w*h;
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

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static int dehex(char *h)
{
	int c=0;
	int t;
	int negit=0;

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
			c -= 'A'-10;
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
static void examine_instr(char *line, int offset, int type, int target)
{
	line;

	switch (type)
	{
		//code dest (absolute) jump (jp)
		case M_CDST:
			entries[target].flags |= TF_LOCAL;
			sprintf(entries[target].label, "sub_%04X", target);
			entries[offset].target = target;
			break;
		//data src
		case M_DSRCW:
			sprintf(entries[target].label, "word_%04X", target);
			entries[target].type = TYP_DATAW;
			break;
		//data src
		case M_DSRCB:
			sprintf(entries[target].label, "byte_%04X", target);
			entries[target].type = TYP_DATAB;
			break;
		//data dest
		case M_DDSTW:
			sprintf(entries[target].label, "word_%04X", target);
			entries[target].type = TYP_DATAW;
			break;
		//data dest
		case M_DDSTB:
			sprintf(entries[target].label, "byte_%04X", target);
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
			sprintf(entries[target].label, "sub_%04X", target);
			entries[offset].target = target;
			break;
	}

return;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
/*
static const char *rom_names[4]=
{
	"roms\\48.rom",
	"roms\\128.rom",
	"roms\\plus2.rom",
	"roms\\plus3.rom",
};
*/
//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
/*
void disassemble()
{
	unsigned char *cptr;
	int size;
	int x;
	FILE *r;
	int start;
	int type, target;

	//tag entire thing as unknown
	for (x = 0; x < 65536; x++)
	{
		entries[x].address = x;//code+x;
		entries[x].type = TYP_NULL;
		entries[x].target = -1;
	}

	//fill in some pre-requisites
	strcpy(entries[0].label, "romstart");
	set_array(0, 32, 4*128, TYP_ARRAYB);

	strcpy(entries[0x4000].label, "screen");
	set_array(0x4000, 32, 192, TYP_ARRAYB);
	strcpy(entries[0x4000+0x1800].label, "attributes");
	set_array(0x5800, 32, 24, TYP_ARRAYB);

	gfx_auto(0x4000, 256, 192, GFX_SCREEN|GFX_ATTR, "screen.bmp");
	entries[0x4000].type = TYP_SCREEN;
	strcpy(entries[0x4000].screen_data.fname, "screen.bmp");
	entries[0x4000].screen_data.flags = GFX_SCREEN|GFX_ATTR;
	entries[0x4000].screen_data.w = 256;
	entries[0x4000].screen_data.h = 192;

	strcpy(entries[0x4000+0x1B00].label, "printerbuffer");
	set_array(0x5B00, 32, 4, TYP_ARRAYB);
	strcpy(entries[0x4000+0x1C00].label, "sysvars");
	strcpy(entries[0x4000+0x1DDF].label, "basicprogram");

	//load the correct rom, and disassemble it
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
					size = DAsm(line, x, &type, &target);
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
			size = DAsm(line, x, &type, &target);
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
	text = malloc(text_size);
	assert(text);
	text_pos = 0;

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

	free(text);
return;
}
*/
//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void disassemble_plain(void)
{
	int type;
	int target;
	char line[256];
	char line2[256];
	int size;
	int z;
	int line_no=0;
	unsigned short cptr_no;
	unsigned int cptr_large_no;

	text = (char *)malloc(text_size);
	assert(text);
	text_pos = 0;

	cptr_no = 0;
	cptr_large_no = 0;
	do
	{
		pc_entry[line_no++].pc = cptr_no;
		size = DAsm(line, cptr_no, &type, &target);
		line[0]='\0';
		sprintf(line2, "%04X ", cptr_no);
		strcat(line, line2);
		for (z = 0; z < size; z++)
		{
			sprintf(line2, "%02X ", machine->peek_fast((unsigned short)z+cptr_no));
			strcat(line, line2);
		}
		for (;z < 4; z++)
		{
			strcat(line, "   ");
		}
		size = DAsm(line2, cptr_no, &type, &target);
		strcat(line, line2);
		strcat(line, "\n");
		addline(line);
		cptr_no += (unsigned short)size;
		cptr_large_no += (unsigned int)size;
	} while (cptr_large_no < 65536);
	pc_line_count = line_no;

	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)text);
	free(text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
unsigned short find_next_pc()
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

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void create_stats_dialogs(HINSTANCE hInstance)
{
	WNDCLASSEX clas;
	DWORD ex_style, style;
	RECT rect;

	clas.cbSize = sizeof(WNDCLASSEX);
	clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
//	clas.lpfnWndProc = WindowProc;
	clas.cbClsExtra = 0;
	clas.cbWndExtra = 0;
	clas.hInstance = hInstance;
	clas.hIcon = NULL;
	clas.hCursor = NULL;
//	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszMenuName = NULL;
//	clas.lpszClassName = specconv_class;
	clas.hIconSm = 0;
//	RegisterClassEx(&clas);

	clas.lpfnWndProc = CoverageWindowProc;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszClassName = coverage_class;
	RegisterClassEx(&clas);
	ex_style = WS_EX_TOOLWINDOW|WS_EX_TOPMOST;
	style = WS_CAPTION|WS_VISIBLE;
	rect.top=rect.left=0;
	rect.right=256;
	rect.bottom=256;
	AdjustWindowRectEx(&rect, style , FALSE, ex_style);
	coverage_window = CreateWindowEx(ex_style, coverage_class, "Coverage", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top,NULL, NULL, hInstance, 0);

	reg_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_REGISTERS, dis_window, (DLGPROC)RegDialogProc);
	mem_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_MEMORY, dis_window, (DLGPROC)MemDialogProc);
	stats_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STATS, dis_window, (DLGPROC)StatsDialogProc);
	pctrace_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_PCTRACE, dis_window, (DLGPROC)TraceDialogProc);

	stack_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STACK, dis_window, (DLGPROC)StackDialogProc);
	fpu_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_FPSTACK, dis_window, (DLGPROC)FPStackDialogProc);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_registers(void)
{
	REG_PACK *regs;
	regs = get_regs();

	//registers window
	sprintf(regs_text,  "BC = %04X BC' = %04X\x0d\x0a"
						"DE = %04X DE' = %04X\x0d\x0a"
						"HL = %04X HL' = %04X\x0d\x0a"
						"AF = %04X AF' = %04X\x0d\x0a"
						"IX = %04X  IY = %04X\x0d\x0a"
						"SP = %04X  PC = %04X\x0d\x0a"
						"I = %02X  R = %02X R7=%d\x0d\x0a"
						"S Z 5 H 3 V N C\x0d\x0a"
						"%d %d %d %d %d %d %d %d\x0d\x0a",

						regs->w.bc, regs->exregs.bc,
						regs->w.de, regs->exregs.de,
						regs->w.hl, regs->exregs.hl,
						regs->w.af, regs->exregs.af,
						regs->ix[0].i, regs->ix[1].i,
						regs->sp, regs->pc,
						regs->i, regs->r, !!(regs->r7),
						!!(regs->b.f&FLAGS_SF),
						!!(regs->b.f&FLAGS_ZF),
						!!(regs->b.f&FLAGS_YF),
						!!(regs->b.f&FLAGS_HF),
						!!(regs->b.f&FLAGS_XF),
						!!(regs->b.f&FLAGS_PF),
						!!(regs->b.f&FLAGS_NF),
						!!(regs->b.f&FLAGS_CF)
						);
	SendDlgItemMessage(reg_dialog, IDC_REGISTERS, WM_SETTEXT, 0, (LPARAM)regs_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_memory_window(void)
{
	unsigned short mem;
	char *out;
	int x, y;

	//memory window
	mem = 0;
	out = mem_text;
	for (y = 0; y < 512; y++)
	{
		out += sprintf(out, "%04X ", mem);
		for (x = 0; x < 128; x++)
		{
			out += sprintf(out, "%02X ", machine->peek_fast(mem++));
		}
		if ((y%16)==0)
		{
			out += sprintf(out, "\x0d\x0a");
			out += sprintf(out, "     ");
			for (x = 0; x < 128; x++)
				out += sprintf(out, "%02X ", (mem+x)&0x7f);
			out += sprintf(out, "\x0d\x0a");
			out += sprintf(out, "     ");
			for (x = 0; x < 128; x++)
				out += sprintf(out, "%02X ", (mem+x));
		}
		out += sprintf(out, "\x0d\x0a");
	}
	SendDlgItemMessage(mem_dialog, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)mem_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_stack_window(void)
{
	unsigned short mem;
	char *out;
	int y;
	REG_PACK *regs;

	//stack window (last 16 stack entries)
	regs = get_regs();

	out = mem_text;
	mem = regs->sp;
	for (y = 0; y < 16; y++)
	{
		out += sprintf(out, "%04X : %04X\x0d\x0a", mem, machine->peek_fast(mem)+256*machine->peek_fast(mem+1));
		mem += 2;
	}
	SendDlgItemMessage(stack_dialog, IDC_STACK, WM_SETTEXT, 0, (LPARAM)mem_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_fp_stack_window(void)
{
	unsigned short mem;
	char *out;
	int y;

	//fp-stack window
	out = mem_text;
	mem = machine->peek_fast(23656)+256*machine->peek_fast(23657);
	for (y = 0; y < 6; y++)
	{
		//out += sprintf(out, "%04X : %02X %02X %02X %02X %02X\x0d\x0a", mem, machine->peek_fast(mem-1), machine->peek_fast(mem-2), machine->peek_fast(mem-3), machine->peek_fast(mem-4), machine->peek_fast(mem-5));
		//mem -= 5;
		out += sprintf(out, "%04X : %02X %02X %02X %02X %02X\x0d\x0a", mem, machine->peek_fast(mem), machine->peek_fast(mem+1), machine->peek_fast(mem+2), machine->peek_fast(mem+3), machine->peek_fast(mem+4));
		mem += 5;
	}
	SendDlgItemMessage(fpu_dialog, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)mem_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_coverage_window(void)
{
	char *out;
	//coverage bitmap

	static const BITMAPINFO coverage_bmi=
	{
		sizeof(BITMAPINFOHEADER),
		256,
		-256,
		1,
		32,
		BI_RGB,
		0,
		75,
		75,
		0,
		0,
	};
	//1 - code
	//2 - read
	//4 - wrote
	static const unsigned int cols[8]=
	{
		0xffffff,//0
		0x00ff00,//1
		0xff0000,//2
		0xffff00,//3
		0x0000ff,//4
		0x00ffff,//5
		0xff00ff,//6
		0x000000,//7
	};

	int screen_out[65536];
	HDC hdc;
	int x, y;
	for (x = 0; x < 65536; x++)
	{
		screen_out[x] = cols[coverage[x]&7];
	}
	hdc = GetDC(coverage_window);
	SetDIBitsToDevice(hdc, 0,0, 256,256, 0,0, 0,256, screen_out, &coverage_bmi, DIB_RGB_COLORS);
	ReleaseDC(coverage_window, hdc);

	//instruction stats
	out = mem_text;
	for (y = 0; y < 256; y++)
	{
		for (x = 0; x < 7; x++)
		{
			char *p;
			char *last;

			last = out;
			//out += sprintf(out, "%-8.8s %4d ", mnemtab[x][y], code_stats[x][y]);
			out += sprintf(out, "%-*.*s %7d | ", 12,12, mnemtab[x][y], code_stats[x][y]);

			if (p=strstr(last, "*h")) *p = 'N', *(p+1)=' ';
			if (p=strstr(last, "#h")) *p = 'N', *(p+1)='N';
			if (p=strstr(last, "i%")) *(p+1)=((x-3)&1)?'y':'x';
			if (p=strstr(last, "i%")) *(p+1)=((x-3)&1)?'y':'x';//can be in twice
			if (p=strstr(last, "@h")) *p = '+', *(p+1)='d';
			if (p=strstr(last, "^h")) *p = '+', *p='d', *(p+1)=')', *(p+2)=' ';
		}
		out -= 3;
		out += sprintf(out, "\x0d\x0a");
	}
	SendDlgItemMessage(stats_dialog, IDC_STATS, WM_SETTEXT, 0, (LPARAM)mem_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void update_pc_trace_window(void)
{
	char *out;
	int x;

	//pc trace
	out = mem_text;
	for (x = pc_track_pos-1; x >= 0; x--)
		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);
	for (x = 511; x >= pc_track_pos; x--)
		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);
	SendDlgItemMessage(pctrace_dialog, IDC_PCTRACE, WM_SETTEXT, 0, (LPARAM)mem_text);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void toggle_mem_dialog(int show_mem) {ShowWindow(mem_dialog, show_mem?SW_SHOW:SW_HIDE);}
void toggle_reg_dialog(int show_reg) {ShowWindow(reg_dialog, show_reg?SW_SHOW:SW_HIDE);}
void toggle_stk_dialog(int show_stk) {ShowWindow(stack_dialog, show_stk?SW_SHOW:SW_HIDE);}
void toggle_fpu_dialog(int show_fpu) {ShowWindow(fpu_dialog, show_fpu?SW_SHOW:SW_HIDE);}
void toggle_cov_dialog(int show_cov)
{
	ShowWindow(coverage_window, show_cov?SW_SHOW:SW_HIDE);
	ShowWindow(stats_dialog, show_cov?SW_SHOW:SW_HIDE);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void update_display()
{
	int x;
	int line;
	int charidx;
	int charidx2;
	CHARFORMAT charf;
	REG_PACK *regs;

	regs = get_regs();

	charf.cbSize = sizeof(CHARFORMAT);
	charf.dwMask = CFM_COLOR;
	charf.dwEffects = 0;
	charf.yHeight = 0;
	charf.yOffset = 0;
	charf.crTextColor = 0xffff00;
	charf.bCharSet = 0;
	charf.bPitchAndFamily = 0;
	charf.szFaceName[0] = '\0';

	line = 0;
	for (x = 0; x < pc_line_count; x++)
	{
		if (pc_entry[x].pc >= regs->pc)
		{
			line = x;
			break;
		}
	}

	update_registers();
	update_memory_window();
	update_stack_window();
	update_fp_stack_window();

	//scroll text window
	charf.crTextColor = 0;
	last_range.cpMin = 0;
	last_range.cpMax = -1;
	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&last_range);
	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);

	charidx = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line, 0);
	charidx2 = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line+1, 0);
	if (charidx >= 0)
	{
		CHARRANGE range;
		range.cpMin = max(charidx,1);
		range.cpMax = charidx2-1;
		last_range = range;

		charf.crTextColor = 0xffff00;
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&range);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SCROLLCARET, 0, 0);
		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETSEL, (WPARAM)-1, 0);
	}

	update_coverage_window();
	update_pc_trace_window();
	//update_screen();
return;
}

