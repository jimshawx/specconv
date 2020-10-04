//----------------------------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//----------------------------------------------------------------------------------------------------------
#define _CRT_SECURE_NO_DEPRECATE

#define _WIN32_DCOM
#define _WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <commctrl.h>
#include <richedit.h>
#include <process.h>

#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

#include "resource.h"

#include "specem.h"
#include "machine.h"
#include "files.h"
#include "emu.h"
#include "zxgfx.h"
#include "z80toC.h"
#include "sound.h"
#include "ay8912.h"
#include "basic.h"
#include "stats.h"
#include "daos.h"
#include "dbgmem.h"

HWND dis_window;
HWND coverage_window;
HWND dis_dialog;
HWND stats_dialog;
HWND mem_dialog;
HWND reg_dialog;
HWND zxgfx_dialog;
HWND status_window;
HWND emu_window;
HWND stack_dialog;
HWND fpu_dialog;
HWND basic_dialog;
HWND sysvar_dialog;
HWND pctrace_dialog;
HMENU main_menu;
HMENU popup_menu;
HCURSOR hourglass, old_cursor;
HINSTANCE dis_instance;
int quit;
HBRUSH background;

char specconv_class[] = "specconvCLASS";
char emu_class[] = "specemuCLASS";
char coverage_class[] = "speccovCLASS";

//void disassemble(void);
void disassemble_plain(void);
void show_startup(void);
void update_display(void);
static void update_status_bar(void);
int toggle_breakpoint(unsigned short pc);
void set_breakpoint(unsigned short pc);
void set_temp_breakpoint(unsigned short pc);

extern void paint_screen(HDC hdc,unsigned int first_line);

static int show_mem, show_reg, show_stk, show_fpu, show_cov, show_pct, show_basic, show_sysvar;
static int auto_update = 0;

int border = 20;

typedef struct
{
//	int line_no;
	unsigned short pc;
} PC_ENTRY;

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

int emulating = 0;

void set_rom_menu(int machine_no)
{
	MENUITEMINFO mii;

	mii.cbSize = sizeof(MENUITEMINFO);
	mii.fMask = MIIM_STATE;

	mii.fState = machine_no==SPEC_16K?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_16K, FALSE, &mii);

	mii.fState = machine_no==SPEC_48K?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_48K, FALSE, &mii);

	mii.fState = machine_no==SPEC_128K?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_128K, FALSE, &mii);

	mii.fState = machine_no==SPEC_PLUS2?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS2, FALSE, &mii);

	mii.fState = machine_no==SPEC_PLUS2A?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS2A, FALSE, &mii);

	mii.fState = machine_no==SPEC_PLUS3?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS3, FALSE, &mii);

	mii.fState = machine_no==-1?MFS_CHECKED:MFS_UNCHECKED;
	SetMenuItemInfo(main_menu, ID_OPTIONS_NONE, FALSE, &mii);

}

void set_wait_cursor()
{
	old_cursor = SetCursor(hourglass);
}

void unset_wait_cursor()
{
	SetCursor(old_cursor);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned char keyboard[256];
//static unsigned char keyring[256];
//static int keyread=0;
//static int keywrite=0;

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
unsigned char kempston_keys = 0;
unsigned char speckeys[8]={0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff};
//1-5  6-0  Q-T  Y-P  A-G  H-Enter  CAPS-V B-SPACE

static const unsigned char keys[8][5]=
{
	{'1','2','3','4','5'},			{'0','9','8','7','6'},				//{'6','7','8','9','0'},
	{'Q','W','E','R','T'},			{'P','O','I','U','Y'},				//{'Y','U','I','O','P'}.
	{'A','S','D','F','G'},			{VK_RETURN,'L','K','J','H'},		//{'H','J','K','L',VK_RETURN},
	{VK_SHIFT,'Z','X','C','V'},		{VK_SPACE,VK_CONTROL,'M','N','B'},	//{'B','N','M',VK_RSHIFT,VK_SPACE}
};

void flush_keyboard(void)
{
	memset(keyboard, 0, sizeof keyboard);
	memset(speckeys, 0xff, sizeof speckeys);
	kempston_keys = 0;
}

void process_kbd_message(unsigned int vkey, int keydown)
{
	int key;

	key = vkey & 0xff;

	if (keydown)
	{
		keyboard[key]=1;
//		keyring[keywrite++]=key;
//		keywrite&=0xff;
	}
	else
	{
		keyboard[key]=0;
	}

	//process into speccy keys
	{
	int m, k;
	unsigned char c;
	for (m = 0; m < 8; m++)
	{
		c=0xff;
		for (k = 0; k < 5; k++)
		{
			if (keyboard[keys[m][k]])
				c &= ~(1<<k);
		}
		speckeys[m]=c;
	}
	}

	//process into kempston keys
	//(000FUDLR, active high)
	kempston_keys = keyboard[VK_RIGHT]|(keyboard[VK_LEFT]<<1)|
					(keyboard[VK_DOWN]<<2)|(keyboard[VK_UP]<<3)|
					(keyboard[VK_SPACE]<<4);

	//numeric pad
	if (keyboard[VK_NUMPAD1]) speckeys[0] &= ~(1<<0);
	if (keyboard[VK_NUMPAD2]) speckeys[0] &= ~(1<<1);
	if (keyboard[VK_NUMPAD3]) speckeys[0] &= ~(1<<2);
	if (keyboard[VK_NUMPAD4]) speckeys[0] &= ~(1<<3);
	if (keyboard[VK_NUMPAD5]) speckeys[0] &= ~(1<<4);
	if (keyboard[VK_NUMPAD6]) speckeys[1] &= ~(1<<4);
	if (keyboard[VK_NUMPAD7]) speckeys[1] &= ~(1<<3);
	if (keyboard[VK_NUMPAD8]) speckeys[1] &= ~(1<<2);
	if (keyboard[VK_NUMPAD9]) speckeys[1] &= ~(1<<1);
	if (keyboard[VK_NUMPAD0]) speckeys[1] &= ~(1<<0);

	//do some specials
	if (keyboard[VK_BACK])//delete
	{
		speckeys[1] &= ~1;
		speckeys[6] &= ~1;
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_7])// "
	{
		speckeys[3] &= ~(1<<0);//P
		speckeys[7] &= ~(1<<1);//sym shift
		speckeys[6] |=  (1<<0);//no caps shift
	}
	else if (keyboard[VK_OEM_7])// '
	{
		speckeys[1] &= ~(1 << 3);//7
		speckeys[7] &= ~(1 << 1);//sym shift
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_1])//colon
	{
		speckeys[6] &= ~(1 << 1);//Z
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |=  (1<<0);//no caps shift
	}
	else if (keyboard[VK_OEM_1])//semicolon
	{
		speckeys[3] &= ~(1 << 1);//O
		speckeys[7] &= ~(1 << 1);//sym shift
	}
	
	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_COMMA])// <
	{
		speckeys[2] &= ~(1 << 3);//R
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |= (1 << 0);//no caps shift
	}
	else if (keyboard[VK_OEM_COMMA])//comma
	{
		speckeys[7] &= ~(1<<3);//N
		speckeys[7] &= ~(1<<1);//sym shift
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_PERIOD])// >
	{
		speckeys[2] &= ~(1 << 4);//T
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |= (1 << 0);//no caps shift
	}
	else if (keyboard[VK_OEM_PERIOD])//full stop
	{
		speckeys[7] &= ~(1<<2);//M
		speckeys[7] &= ~(1<<1);//sym shift
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_MINUS])// _
	{
		speckeys[1] &= ~(1 << 0);//0
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |= (1 << 0);//no caps shift
	}
	else if (keyboard[VK_OEM_MINUS])// -
	{
		speckeys[5] &= ~(1 << 3);//J
		speckeys[7] &= ~(1 << 1);//sym shift
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_PLUS])// +
	{
		speckeys[5] &= ~(1 << 2);//K
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |= (1 << 0);//no caps shift
	}
	else if (keyboard[VK_OEM_PLUS])// =
	{
		speckeys[5] &= ~(1 << 1);//L
		speckeys[7] &= ~(1 << 1);//sym shift
	}

	if (keyboard[VK_SHIFT] && keyboard[VK_OEM_2])// ?
	{
		speckeys[6] &= ~(1 << 3);//C
		speckeys[7] &= ~(1 << 1);//sym shift
		speckeys[6] |= (1 << 0);//no caps shift
	}
	else if (keyboard[VK_OEM_2])// /
	{
		speckeys[6] &= ~(1 << 4);//V
		speckeys[7] &= ~(1 << 1);//sym shift
	}

	//if (keyboard[VK_SHIFT] && keyboard[VK_OEM_4])// {
	//{
	//	speckeys[1] &= ~(1 << 2);//8
	//	speckeys[7] &= ~(1 << 1);//sym shift
	//	speckeys[6] |= (1 << 0);//no caps shift
	//}

	//if (keyboard[VK_SHIFT] && keyboard[VK_OEM_6])// }
	//{
	//	speckeys[1] &= ~(1 << 1);//9
	//	speckeys[7] &= ~(1 << 1);//sym shift
	//	speckeys[6] |= (1 << 0);//no caps shift
	//}

	//arrows
	if (keyboard[VK_LEFT])
	{
		speckeys[6] &= ~1;
		speckeys[0] &= ~(1<<4);
	}
	if (keyboard[VK_RIGHT])
	{
		speckeys[6] &= ~1;
		speckeys[1] &= ~(1<<2);
	}
	if (keyboard[VK_UP])
	{
		speckeys[6] &= ~1;
		speckeys[1] &= ~(1<<3);
	}
	if (keyboard[VK_DOWN])
	{
		speckeys[6] &= ~1;
		speckeys[1] &= ~(1<<4);
	}
return;
}

LRESULT CALLBACK EmuWindowProc(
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

		case WM_PAINT:
			{
			PAINTSTRUCT paint={0};
			paint.hdc = (HDC)wParam;
			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))
			{
				BeginPaint(hwnd, &paint);
				paint_screen(paint.hdc, get_first_scanline());
				EndPaint(hwnd, &paint);
			}
			}
			break;

		case WM_KEYDOWN:
			if ((wParam & 0xff) == VK_F1)
				PostMessage(hwnd, WM_SIZE, 0, ((BORDER_WIDTH*2 + 256) * 1) | (((BORDER_WIDTH * 2 + 192) * 1) << 16));
			if ((wParam & 0xff) == VK_F2)
				PostMessage(hwnd, WM_SIZE, 0, ((BORDER_WIDTH * 2 + 256) * 2) | (((BORDER_WIDTH * 2 + 192) * 2) << 16));
			if ((wParam & 0xff) == VK_F3)
				PostMessage(hwnd, WM_SIZE, 0, ((BORDER_WIDTH * 2 + 256) * 3) | (((BORDER_WIDTH * 2 + 192) * 3) << 16));
			if ((wParam & 0xff) == VK_F4)
				PostMessage(hwnd, WM_SIZE, 0, ((BORDER_WIDTH * 2 + 256) * 4) | (((BORDER_WIDTH * 2 + 192) * 4) << 16));

			if ((wParam & 0xff) == VK_F7)
				setr(0xb8);
			if ((wParam & 0xff) == VK_F8)
			{
				char *txt = basic_sample();
				if (txt) SetDlgItemText(basic_dialog, IDC_BASICEDIT, txt);
			}
			process_kbd_message((unsigned int)wParam, 1);
			break;

		case WM_KEYUP:
			process_kbd_message((unsigned int)wParam, 0);
			break;

		case WM_ACTIVATE:
			flush_keyboard();
			break;

		case WM_SIZE:
			{
			RECT r;
			r.left = r.top = 0;
			r.right = LOWORD(lParam);
			r.bottom = HIWORD(lParam);
			float scale = 1.0f/ ((BORDER_WIDTH * 2 + 256.0f) / (BORDER_WIDTH * 2 + 192.0f));
			r.bottom = (int)(r.right * scale);

			int ex_style = WS_EX_TOOLWINDOW;
			int style = WS_CAPTION|WS_VISIBLE|WS_SIZEBOX;
			AdjustWindowRectEx(&r, style, FALSE, ex_style);

			SetWindowPos(hwnd, NULL, 0,0, r.right-r.left, r.bottom-r.top, SWP_NOMOVE| SWP_NOREDRAW| SWP_NOREPOSITION| SWP_NOZORDER);
			}
			break;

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
LRESULT CALLBACK CoverageWindowProc(
  HWND hwndDlg,      // handle to window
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
			show_cov = 0;
			ShowWindow(hwndDlg, SW_HIDE);
			break;

		default:
			return DefWindowProc(hwndDlg, uMsg, wParam, lParam);
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK WindowProc(
  HWND hwnd,      // handle to window
  UINT uMsg,      // message identifier
  WPARAM wParam,  // first message parameter
  LPARAM lParam   // second message parameter
)
{
	switch (uMsg)
	{
		case WM_DESTROY:
			PostQuitMessage(0);
			quit = 1;
			break;

		case WM_PAINT:
			{
			PAINTSTRUCT paint={0};
			paint.hdc = (HDC)wParam;
			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))
			{
				BeginPaint(hwnd, &paint);
				EndPaint(hwnd, &paint);
			}
			}
			break;

		case WM_COMMAND:
			if (HIWORD(wParam) == 0)
			{
				//menu message
				switch (LOWORD(wParam))
				{
					//file menu
					case ID_FILEMENU_LOAD:
						{
						START_REGS *start_regs;
						set_wait_cursor();
						start_regs = load();
						if (start_regs)
						{
							//reset_machine();
							//load_ram(code);
							emulate_start_game(start_regs);

							//disassemble();
							disassemble_plain();
						}
						unset_wait_cursor();
						}
						break;
					case ID_FILEMENU_LOADTAPE:
						set_wait_cursor();
						load_tape();
						unset_wait_cursor();
						break;

					case ID_FILEMENU_SAVE:
						save();
						break;
					case ID_FILEMENU_EXIT:
						quit = 1;
						break;

					//options menu
					case ID_OPTIONS_16K:
						init_machine(SPEC_16K);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_48K:
						init_machine(SPEC_48K);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_128K:
						init_machine(SPEC_128K);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_PLUS2:
						init_machine(SPEC_PLUS2);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_PLUS2A:
						init_machine(SPEC_PLUS2A);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_PLUS3:
						init_machine(SPEC_PLUS3);
						emulating = EMU_RUN;
						update_display();
						break;
					case ID_OPTIONS_NONE:
						init_machine(SPEC_48K);
						emulating = EMU_RUN;
						update_display();
						break;

					//view menu
					case ID_VIEW_STARTUP:
						show_startup();
						break;

					case ID_VIEW_TAPEINFO:
						show_tape_info();
						break;

					case ID_EMULATE_GO:
//						if (code)
						{
							//emulate_init(&start_regs);
							update_display();
							emulating = EMU_RUN;
							SetFocus(emu_window);
						}
						break;

					//help menu
					case ID_HELP_ABOUT:
						MessageBox(NULL,	"Speccy Decompiler\n"
											"(C) Copyright Jim Shaw 2002\n"
											"All Rights Reserved.\n",
											"About", MB_OK);
						break;

					//popup menu
					case ID_POPUP_BREAKPOINT:
						{
						int start=0, end=0;
						int line;
						//char text[1024];
						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);
						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);
						assert(line >= 0 && line < 65536);
						if (toggle_breakpoint(pc_entry[line].pc)==0)
							set_breakpoint(pc_entry[line].pc);
						//SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETLINE, line, (LPARAM)text);
						//sprintf(text, "%04X", pc_entry[line].pc);
						//MessageBox(hwnd, text, "Hello", MB_OK);
						}
						break;

					case ID_POPUP_SETPC:
						{
						int start=0, end=0;
						int line;
						//char text[1024];
						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);
						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);
						assert(line >= 0 && line < 65536);
						{
						REG_PACK *regs = get_regs();
						regs->pc = pc_entry[line].pc;
						}
						//SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETLINE, line, (LPARAM)text);
						//sprintf(text, "%04X", pc_entry[line].pc);
						//MessageBox(hwnd, text, "Hello", MB_OK);
						}
						break;

				}
			}
			break;

		case WM_TIMER:
			if (auto_update)
				update_display();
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_CLOSE:
			show_reg = 0;
			ShowWindow(hwndDlg, SW_HIDE);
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_MEMORY, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_SIZING:
		{
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_MEMORY), &edit);
			parent = *(RECT *)lParam;

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_MEMORY), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
		}
		return 0;

		case WM_CLOSE:
			show_mem = 0;
			ShowWindow(hwndDlg, SW_HIDE);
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_SIZING:
			{
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_STATS), &edit);
			parent = *(RECT *)lParam;

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_STATS), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
			}
			return 0;

		case WM_CLOSE:
			show_cov = 0;
			ShowWindow(hwndDlg, SW_HIDE);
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_CLOSE:
			show_pct = 0;
			ShowWindow(hwndDlg, SW_HIDE);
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_STACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_STACK, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_CLOSE:
			show_stk = 0;
			ShowWindow(hwndDlg, SW_HIDE);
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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)"");
			}
			return 0;

		case WM_SIZING:
		{
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_FPSTACK), &edit);
			parent = *(RECT *)lParam;

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_FPSTACK), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
		}
		return 0;

		case WM_CLOSE:
			show_fpu = 0;
			ShowWindow(hwndDlg, SW_HIDE);
			return 0;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK BASICDialogProc(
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
			charfmt.dwMask = CFM_CHARSET | CFM_FACE | CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8 * 20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_BASICEDIT, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_BASICEDIT, WM_SETTEXT, 0, (LPARAM)"");
		}
		return 0;

		case WM_SIZING:
			{
			/*
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_BASICEDIT), &edit);
			parent = *(RECT *)lParam;

			ScreenToClient(hwndDlg, (LPPOINT)&edit);
			ScreenToClient(hwndDlg, (LPPOINT)&edit.right);

			ScreenToClient(hwndDlg, (LPPOINT)&parent);
			ScreenToClient(hwndDlg, (LPPOINT)&parent.right);

			char tmp[1000];
			sprintf_s(tmp, 1000, "D (%d,%d)-(%d,%d) E (%d,%d)-(%d,%d) %d,%d\n", parent.left, parent.top, parent.right, parent.bottom, edit.left, edit.top, edit.right, edit.bottom, edit.right-parent.right, edit.bottom-parent.bottom);
			OutputDebugString(tmp);

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_BASICEDIT), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
			*/
		
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_BASICEDIT), &edit);
			parent = *(RECT *)lParam;

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_BASICEDIT), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
			}
			return 0;

		case WM_CLOSE:
			show_basic = 0;
			ShowWindow(hwndDlg, SW_HIDE);
			return 0;


		case WM_COMMAND:
			//button message
			switch (LOWORD(wParam))
			{
				case IDC_RUN_BASIC:
					{
						SetDlgItemText(hwndDlg, IDC_BASIC_ERROR, "");

						char *txt = malloc(1000000);
						GetDlgItemText(hwndDlg, IDC_BASICEDIT, txt, 1000000);
						char *err = tokenise(txt);
						free(txt);

						if (err != NULL)
							SetDlgItemText(hwndDlg, IDC_BASIC_ERROR, err);

						SetFocus(emu_window);
					}
					break;
			}
			break;
	}
	return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK SYSVARDialogProc(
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
			charfmt.dwMask = CFM_CHARSET | CFM_FACE | CFM_SIZE;
			charfmt.dwEffects = 0;
			charfmt.yHeight = 8 * 20;
			charfmt.yOffset = 0;
			charfmt.crTextColor = 0;
			charfmt.bCharSet = ANSI_CHARSET;
			charfmt.bPitchAndFamily = 0;
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_SYSVAREDIT, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_SYSVAREDIT, WM_SETTEXT, 0, (LPARAM)"");
		}
		return 0;

		case WM_SIZING:
		{
			RECT edit;
			RECT parent;
			GetWindowRect(GetDlgItem(hwndDlg, IDC_SYSVAREDIT), &edit);
			parent = *(RECT *)lParam;

			edit.right = parent.right - 18;
			edit.bottom = parent.bottom - 20;

			SetWindowPos(GetDlgItem(hwndDlg, IDC_SYSVAREDIT), NULL, 0, 0, edit.right - edit.left, edit.bottom - edit.top, SWP_NOACTIVATE | SWP_NOMOVE | SWP_NOREPOSITION | SWP_NOZORDER);
		}
		return 0;

		case WM_CLOSE:
			show_sysvar = 0;
			ShowWindow(hwndDlg, SW_HIDE);
			return 0;
	}
	return 0;
}
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#define BP_ACTIVE 1
#define BP_TEMP   2
typedef struct
{
	unsigned short pc;
	unsigned int flags;
} BREAKPOINT;

BREAKPOINT breakpoints[100];
int n_breakpoints;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void remove_breakpoint(int z)
{
	if (n_breakpoints==0)
		return;
	if (z < 0)
		return;
	memmove(breakpoints+z, breakpoints+z+1, sizeof(BREAKPOINT)*n_breakpoints-z-1);
	n_breakpoints--;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
int check_breakpoints()
{
	if (!n_breakpoints) return 0;

	int z;
	BREAKPOINT *bp = breakpoints;
	REG_PACK *regs = get_regs();

	for (z = 0; z < n_breakpoints; z++, bp++)
	{
		if (bp->pc == regs->pc && (bp->flags&BP_ACTIVE))
		{
			if (bp->flags & BP_TEMP)
				remove_breakpoint(z);
			return 1;
		}
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
int toggle_breakpoint(unsigned short pc)
{
	int x;
	BREAKPOINT *bp = breakpoints;
	for (x = 0; x < n_breakpoints; x++, bp++)
	{
		if (bp->pc == pc)
		{
			bp->flags ^= BP_ACTIVE;
			return 1;
		}
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_breakpoint(unsigned short pc)
{
	breakpoints[n_breakpoints].pc = pc;
	breakpoints[n_breakpoints].flags = BP_ACTIVE;
	n_breakpoints++;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_temp_breakpoint(unsigned short pc)
{
	breakpoints[n_breakpoints].pc = pc;
	breakpoints[n_breakpoints].flags = BP_ACTIVE|BP_TEMP;
	n_breakpoints++;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK BreakPointProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	char txt[18];
	lParam; wParam;
	switch (uMsg)
	{
		case WM_INITDIALOG:
			{
			int z;
			SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_RESETCONTENT, 0,0);
			for (z = 0; z < n_breakpoints; z++)
			{
				if (breakpoints[z].flags & BP_ACTIVE)
					sprintf_s(txt, 18, "Active   0x%04X", breakpoints[z].pc);
				else
					sprintf_s(txt, 18, "Inactive 0x%04X", breakpoints[z].pc);
				SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_ADDSTRING, 0, (LPARAM)txt);
			}
			}
			return 0;
			break;

		case WM_NOTIFY:
			break;

		case WM_COMMAND:
			switch (LOWORD(wParam))
			{
				case IDCANCEL:
					EndDialog(hwndDlg, 0);
					return 1;

				case IDC_DELETE:
					{
					int i;
					i = (int)SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_GETCURSEL,0,0);
					SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_DELETESTRING, i,0);
					//memmove(&breakpoints[i], &breakpoints[i+1], (n_breakpoints-i-1)*sizeof(BREAKPOINT));
					//n_breakpoints--;
					remove_breakpoint(i);
					}
					break;

				case IDC_NEW:
					{
					int l;
					char *buffer;
					l=(int)SendDlgItemMessage(hwndDlg, IDC_BPADDRESS, WM_GETTEXTLENGTH, 0,0);
					buffer = malloc(l+1);
					assert(buffer);
					SendDlgItemMessage(hwndDlg, IDC_BPADDRESS, WM_GETTEXT, l+1, (LPARAM)buffer);
					set_breakpoint((unsigned short)strtoul(buffer, NULL, 16));
					sprintf_s(txt, 18, "Active   0x%04X", breakpoints[n_breakpoints-1].pc);
					SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_ADDSTRING, 0, (LPARAM)txt);
					free(buffer);
					}
					return 1;
			}
			break;
	}
return 0;
}

static WNDPROC old_richedit_drop_proc;
//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
LRESULT CALLBACK RichEditDialogProc(HWND hwndDlg, UINT uMsg, WPARAM wParam, LPARAM lParam)
{
	LRESULT result;

	switch (uMsg)
	{
		case WM_ERASEBKGND:
			//richedit control background
			//if (!custom_richedit_background)
			//	break;
			return 1;

//		case WM_CUT:
//		case WM_COPY:
//		case WM_PASTE:
//			return 0;
//			break;

	}

	result = CallWindowProc(old_richedit_drop_proc, hwndDlg, uMsg, wParam, lParam);

	switch (uMsg)
	{
		/*
		case WM_KEYDOWN:
			switch (wParam)
			{
				case VK_DELETE:
					colour_it_fast(TRUE);
					break;
				default:
					map_fn_keys(wParam);
			}
			break;

		case WM_CHAR:
			colour_it_fast(TRUE);
			break;
		*/
		case WM_RBUTTONDOWN:
			{
			POINT p;
			p.x = LOWORD(lParam);
			p.y = HIWORD(lParam);
			ClientToScreen(hwndDlg, &p);
			//SendMessage(NULL, WM_LBUTTONDOWN, MK_LBUTTON, (p.y<<16)|p.x);
			TrackPopupMenu(GetSubMenu(popup_menu,0), TPM_CENTERALIGN|TPM_TOPALIGN|TPM_RIGHTBUTTON, p.x, p.y, 0, dis_window, NULL);
			}
			break;

	}

return result;
}
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void get_name(void)
{
}

void tag(int type)
{
	type;
}

LRESULT CALLBACK DialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{

	lParam;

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
			strcpy_s(charfmt.szFaceName, LF_FACESIZE, UI_FONT_NAME);

			SendDlgItemMessage(hwndDlg, IDC_LISTING, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

			SendDlgItemMessage(hwndDlg, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)"");
			SendDlgItemMessage(hwndDlg, IDC_LISTING, EM_EXLIMITTEXT, 0, 512*1024);
			}
			return 0;

		case WM_PAINT:
			{
			PAINTSTRUCT paint={0};
			int e;
			paint.hdc = (HDC)wParam;
			e;
			if (GetUpdateRect(hwndDlg, &paint.rcPaint,TRUE))
			{
				BeginPaint(hwndDlg, &paint);
//				e=FillRect(paint.hdc, &paint.rcPaint, background);
				EndPaint(hwndDlg, &paint);
			}
			}
			break;

		case WM_COMMAND:
			//button message
			switch (LOWORD(wParam))
			{
				case IDOK:
				case IDCANCEL:
					quit = 1;
					break;

				case IDC_CODE:
					get_name();
					tag(TYP_CODE);
					break;

				case IDC_DATAB:
					get_name();
					tag(TYP_DATAB);
					break;

				case IDC_DATAW:
					get_name();
					tag(TYP_DATAW);
					break;

				case IDC_ARRAYB:
					get_name();
					tag(TYP_ARRAYB);
					break;

				case IDC_ARRAYW:
					get_name();
					tag(TYP_ARRAYW);
					break;

				case IDC_SCREEN:
					get_name();
					//gfx_dialog(0,1,1);
					tag(TYP_SCREEN);
					break;

				case IDC_SPRITE:
					get_name();
					//gfx_dialog(0,1,1);
					tag(TYP_SPRITE);
					break;

				case IDC_CHAR:
					get_name();
					//gfx_dialog(0,1,1);
					tag(TYP_CHAR);
					break;

				case IDC_ASCIIZ:
					get_name();
					tag(TYP_ASCIIZ);
					break;

				case IDC_GO:
					//if (code)
					{
						//{
						//static int init=0;
						//if (!init)
						//{
						//	emulate_init(&start_regs);
						//	init=1;
						//}
						//}
						update_display();
						emulating = EMU_RUN;
						SetFocus(emu_window);
					}
					break;

				case IDC_STOP:
					if (emulating)
					{
						emulating = EMU_STOP;
						update_display();
					}
					break;

				case IDC_STEP:
					//if (code)
					{
						unsigned short pc;
						pc = find_next_pc();
						emulating = EMU_STEP;
						set_temp_breakpoint(pc);
					}
					break;

				case IDC_STEPINTO:
					//if (code)
					{
						emulating = EMU_STEPINTO;
					}
					break;

				case IDC_BREAKPOINT:
					DialogBox(dis_instance, (LPCTSTR)IDD_BREAKPOINTS, hwndDlg, (DLGPROC)BreakPointProc);
					break;

				case IDC_RESTART:
					reset_machine();
					update_display();
					break;

				case IDC_TOGGLE_MEM:
					show_mem ^= 1;
					ShowWindow(mem_dialog, show_mem?SW_SHOW:SW_HIDE);
					break;

				case IDC_TOGGLE_REG:
					show_reg ^= 1;
					ShowWindow(reg_dialog, show_reg?SW_SHOW:SW_HIDE);
					break;

				case IDC_TOGGLE_STACK:
					show_stk ^= 1;
					ShowWindow(stack_dialog, show_stk?SW_SHOW:SW_HIDE);
					break;

				case IDC_TOGGLE_FPSTACK:
					show_fpu ^= 1;
					ShowWindow(fpu_dialog, show_fpu?SW_SHOW:SW_HIDE);
					break;

				case IDC_TOGGLE_BASIC:
					show_basic ^= 1;
					ShowWindow(basic_dialog, show_basic ? SW_SHOW : SW_HIDE);
					update_display();
					break;

				case IDC_TOGGLE_SYSVAR:
					show_sysvar ^= 1;
					ShowWindow(sysvar_dialog, show_sysvar ? SW_SHOW : SW_HIDE);
					update_display();
					break;

				case IDC_TOGGLE_COVERAGE:
					show_cov ^= 1;
					ShowWindow(coverage_window, show_cov?SW_SHOW:SW_HIDE);
					ShowWindow(stats_dialog, show_cov?SW_SHOW:SW_HIDE);
					update_display();
					break;

				case IDC_RESET_COVERAGE:
					reset_coverage();
					update_display();
					break;

				case IDC_PLAY_TAPE:
					machine_play_tape(1);
					break;
				case IDC_STOP_TAPE:
					machine_play_tape(0);
					break;
				case IDC_FF_TAPE:
					ff_tape();
					break;
				case IDC_REW_TAPE:
					rew_tape();
					break;
				case IDC_RESET_TAPE:
					reset_tape();
					break;

				case IDC_PAGE_ROM:
					machine_page_rom();
					break;

				case IDC_DISASSEMBLE:
					disassemble_plain();
					break;

				case IDC_SOUND:
					toggle_sound();
					update_status_bar();
					break;

				case IDC_FASTSCREEN:
					toggle_fastscreen();
					update_status_bar();
					{
						
					}
					break;

				case IDC_AUTOUPDATE:
					auto_update ^= 1;
					update_status_bar();
					break;
			}
			break;
			/*
		case WM_RBUTTONDOWN:
			{
			POINT p;
			p.x = LOWORD(lParam);
			p.y = HIWORD(lParam);
			ClientToScreen(hwndDlg, &p);
			TrackPopupMenu(GetSubMenu(popup_menu,0), TPM_CENTERALIGN|TPM_TOPALIGN|TPM_RIGHTBUTTON, p.x, p.y, 0, dis_window, NULL);
			}
			break;
			*/
	}

return 0;
}

static char regs_text[1024];
static char mem_text[210000+100000];

extern int code_stats[7][256];
extern int coverage[65536];
extern const char * const *mnemtab[7];

extern unsigned short pc_track[];
extern int pc_track_pos;

static CHARRANGE last_range;

#pragma warning(push)
#pragma warning(disable: 4706)
void update_display()
{
	int x;
	int y;
	int line;
	REG_PACK *regs;
	int charidx;
	int charidx2;
	CHARFORMAT charf;
	unsigned short mem;
	char *out;

	charf.cbSize = sizeof(CHARFORMAT);
	charf.dwMask = CFM_COLOR;
	charf.dwEffects = 0;
	charf.yHeight = 0;
	charf.yOffset = 0;
	charf.crTextColor = 0xffff00;
	charf.bCharSet = 0;
	charf.bPitchAndFamily = 0;
	charf.szFaceName[0] = '\0';

	regs = get_regs();

//	line = pc_line_count-1;
	assert(pc_line_count >= 0 && pc_line_count < 65536);
	line = 0;
	for (x = 0; x < pc_line_count; x++)
	{
		if (pc_entry[x].pc >= regs->pc)
		{
			line = x;
			break;
		}
	}

	//registers window
	sprintf_s(regs_text, 1024,
						"BC %04X BC' %04X\x0d\x0a"
						"DE %04X DE' %04X\x0d\x0a"
						"HL %04X HL' %04X\x0d\x0a"
						"AF %04X AF' %04X\x0d\x0a"
						"IX %04X  IY %04X\x0d\x0a"
						"SP %04X  PC %04X\x0d\x0a"
						"I %02X  R %02X R7 %d\x0d\x0a"
						"IM %d IFF1 %d IFF2 %d MEMPTR %04X\x0d\x0a"
						"S Z 5 H 3 V N C\x0d\x0a"
						"%d %d %d %d %d %d %d %d\x0d\x0a",

						regs->w.bc, regs->exregs.bc,
						regs->w.de, regs->exregs.de,
						regs->w.hl, regs->exregs.hl,
						regs->w.af, regs->exregs.af,
						regs->ix[0].i, regs->ix[1].i,
						regs->sp, regs->pc,
						regs->i, regs->r, !!(regs->r7),
						regs->im, regs->iff1, regs->iff2, regs->memptr,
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

	//memory window
	mem = 0;
	out = mem_text;
	for (y = 0; y < 512; y++)
	{
		out += sprintf_s(out,100, "%04X ", mem);
		for (x = 0; x < 128; x++)
		{
			out += sprintf_s(out, 100,"%02X ", peek_fast(mem++));
		}
		if ((y%16)==0)
		{
			out += sprintf_s(out, 100, "\x0d\x0a");
			out += sprintf_s(out, 100, "     ");
			for (x = 0; x < 128; x++)
				out += sprintf_s(out, 100, "%02X ", (mem+x)&0x7f);
			out += sprintf_s(out, 100, "\x0d\x0a");
			out += sprintf_s(out, 100, "     ");
			for (x = 0; x < 128; x++)
				out += sprintf_s(out, 100, "%02X ", (mem+x)&0xff);
		}
		out += sprintf_s(out, 100, "\x0d\x0a");
	}
	SendDlgItemMessage(mem_dialog, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)mem_text);

	//stack window (last 16 stack entries)
	out = mem_text;
	mem = regs->sp;
	for (y = 0; y < 16; y++)
	{
		out += sprintf(out, "%04X : %04X\x0d\x0a", mem, peek_fast(mem)+256*peek_fast(mem+1));
		mem += 2;
	}
	SendDlgItemMessage(stack_dialog, IDC_STACK, WM_SETTEXT, 0, (LPARAM)mem_text);

	//fp-stack window
	out = mem_text;
	mem = peek_fastw(23656);
	for (y = 0; y < 6; y++)
	{
		unsigned char *fp = peeka_fast(mem);
		out += sprintf_s(out, 1000, "%04X : %02X %02X %02X %02X %02X  %lf\x0d\x0a", mem, fp[0], fp[1], fp[2], fp[3], fp[4], decodeFP(fp));
		mem += 5;
	}
	SendDlgItemMessage(fpu_dialog, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)mem_text);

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

	//coverage bitmap
	{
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
	static int screen_out[65536];
	HDC hdc;

	for (x = 0; x < 65536; x++)
	{
		screen_out[x] = cols[coverage[x]&7];
	}
	hdc = GetDC(coverage_window);
	SetDIBitsToDevice(hdc, 0,0, 256,256, 0,0, 0,256, screen_out, &coverage_bmi, DIB_RGB_COLORS);
	ReleaseDC(coverage_window, hdc);
	}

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

	//pc trace
	out = mem_text;
	for (x = pc_track_pos-1; x >= 0; x--)
		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);
	for (x = 511; x >= pc_track_pos; x--)
		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);
	SendDlgItemMessage(pctrace_dialog, IDC_PCTRACE, WM_SETTEXT, 0, (LPARAM)mem_text);

	update_screen();

	char *basic_text = update_basic();
	size_t len = strlen(basic_text);
	int wlen = MultiByteToWideChar(CP_UTF8, 0, basic_text, (int)len, NULL, 0);
	wchar_t *wtxt = malloc((wlen+1) * sizeof *wtxt);
	MultiByteToWideChar(CP_UTF8, 0, basic_text, (int)len, wtxt, wlen);
	wtxt[wlen] = 0;
	SendDlgItemMessageW(basic_dialog, IDC_BASICEDIT, WM_SETTEXT, 0, (LPARAM)wtxt);
	free(wtxt);

	char *sysvar_text = get_sysvars();

	LRESULT dlgLine = SendDlgItemMessage(sysvar_dialog, IDC_SYSVAREDIT, EM_GETFIRSTVISIBLELINE, 0, 0);
	SendDlgItemMessage(sysvar_dialog, IDC_SYSVAREDIT, WM_SETTEXT, 0, (LPARAM)sysvar_text);
	SendDlgItemMessage(sysvar_dialog, IDC_SYSVAREDIT, EM_LINESCROLL, 0, dlgLine);

return;
}
#pragma warning(pop)

static void update_status_bar(void)
{
	switch (get_screen_mode())
	{
		case FS_SCANLINE: SendMessage(status_window, SB_SETTEXT, 0, (LPARAM)"mode 0 (scanline)"); break;
		case FS_SCREEN: SendMessage(status_window, SB_SETTEXT, 0, (LPARAM)"mode 1 (frame)"); break;
		case FS_IMMEDIATE: SendMessage(status_window, SB_SETTEXT, 0, (LPARAM)"mode 2 (repaint)"); break;
		case FS_OFF: SendMessage(status_window, SB_SETTEXT, 0, (LPARAM)"mode 3 (off)"); break;
		case FS_ULA: SendMessage(status_window, SB_SETTEXT, 0, (LPARAM)"mode 4 (ULA)"); break;
		default: assert(0);
	}
	SendMessage(status_window, SB_SETTEXT, 1, (LPARAM)(is_sound_on() ? "Sound ON" : "Sound OFF"));
	SendMessage(status_window, SB_SETTEXT, 2, (LPARAM)(auto_update ? "Dlg Update ON" : "Dlg Update OFF"));
	ShowWindow(status_window, SW_SHOW);
}

static char working_directory[_MAX_PATH];
char *get_working_folder(void)
{
return working_directory;
}


extern void basictest(void);
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
int WINAPI WinMain(
	_In_ HINSTANCE hInstance,
	_In_opt_ HINSTANCE hPrevInstance,
	_In_ LPSTR lpCmdLine,
	_In_ int nCmdShow
)
{

	WNDCLASSEX clas;
	MSG msg;
	int style, ex_style;
	RECT rect, rect2;
	HINSTANCE rich_lib;
	HBITMAP hbmp;
	HRESULT err;

	lpCmdLine;
	hPrevInstance;

	_CrtSetDbgFlag(_CRTDBG_ALLOC_MEM_DF | _CRTDBG_LEAK_CHECK_DF);

	err = CoInitializeEx(NULL, COINIT_MULTITHREADED);
	if (err != S_OK) return 0;

	InitCommonControls();
	
	rich_lib = LoadLibrary("RICHED32.DLL");
	if (rich_lib == NULL) return 0;

	timeBeginPeriod(1);

	GetCurrentDirectory(_MAX_PATH, working_directory);
	CreateDirectory("databases", NULL);

	dis_instance = hInstance;

	clas.cbSize = sizeof(WNDCLASSEX);
	clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
	clas.lpfnWndProc = WindowProc;
	clas.cbClsExtra = 0;
	clas.cbWndExtra = 0;
	clas.hInstance = hInstance;
	clas.hIcon = LoadIcon(hInstance, (LPCSTR)IDI_ZXICON);
	clas.hCursor = NULL;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszMenuName = NULL;
	clas.lpszClassName = specconv_class;
	clas.hIconSm = 0;
	RegisterClassEx(&clas);

	ex_style=0;
	style = WS_CAPTION|WS_SYSMENU|WS_MINIMIZEBOX|WS_VISIBLE;
	dis_window = CreateWindowEx(ex_style, specconv_class, "Speccy Decompiler", style, 50,50, CW_USEDEFAULT, CW_USEDEFAULT, NULL, NULL, hInstance, 0);
	main_menu = LoadMenu(hInstance, (LPCTSTR)IDR_MENU1);
	SetMenu(dis_window, main_menu);
	dis_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_DISDIALOG, dis_window, (DLGPROC)DialogProc);
	GetWindowRect(dis_dialog, &rect);
	AdjustWindowRectEx(&rect, style , TRUE, ex_style);
	SetWindowPos(dis_window, NULL, 0,0, rect.right - rect.left, rect.bottom - rect.top, SWP_NOMOVE|SWP_NOZORDER);

	clas.lpfnWndProc = EmuWindowProc;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);//NULL;
	clas.lpszClassName = emu_class;
	RegisterClassEx(&clas);
	ex_style = WS_EX_TOOLWINDOW /*| WS_EX_COMPOSITED*/;
	style = WS_CAPTION|WS_VISIBLE|WS_SIZEBOX;
	rect.top=rect.left=0;
	rect.right=256+2*BORDER_WIDTH;//border;
	rect.bottom=192+2*BORDER_WIDTH;//border;
//	get_emu_screen_size(&rect.right, &rect.bottom);
	AdjustWindowRectEx(&rect, style , FALSE, ex_style);
	emu_window = CreateWindowEx(ex_style, emu_class, "Emulation", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top, dis_window, NULL, hInstance, 0);

	clas.lpfnWndProc = CoverageWindowProc;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);//NULL;
	clas.lpszClassName = coverage_class;
	RegisterClassEx(&clas);
	ex_style = WS_EX_TOOLWINDOW;
	style = WS_CAPTION|WS_VISIBLE|WS_SYSMENU;
	rect.top=rect.left=0;
	rect.right=256;
	rect.bottom=256;
	AdjustWindowRectEx(&rect, style , FALSE, ex_style);
	coverage_window = CreateWindowEx(ex_style, coverage_class, "Coverage", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top, dis_window, NULL, hInstance, 0);


	reg_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_REGISTERS, dis_window, (DLGPROC)RegDialogProc);
	mem_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_MEMORY, dis_window, (DLGPROC)MemDialogProc);
	stats_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STATS, dis_window, (DLGPROC)StatsDialogProc);
	pctrace_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_PCTRACE, dis_window, (DLGPROC)TraceDialogProc);

	old_richedit_drop_proc = (WNDPROC)GetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWLP_WNDPROC);
	SetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWLP_WNDPROC, (LONG_PTR)RichEditDialogProc);

	{
	int parts[5];
	int status_height;
	status_window = CreateStatusWindow(WS_VISIBLE|WS_CHILD, "", dis_window, 0);
	GetWindowRect(status_window, &rect);
	status_height = rect.bottom-rect.top;

	parts[0]=100;
	parts[1]=200;
	parts[2]=300;

	SendMessage(status_window, SB_SETPARTS, 3, (LPARAM)&parts);
	SendMessage(status_window, SB_SETTEXT, 2, (LPARAM)"\tFor Rent\t");
	GetWindowRect(dis_window, &rect);
	MoveWindow(status_window, 0, rect.bottom, 0,0, TRUE);
	}
	update_status_bar();

	stack_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STACK, dis_window, (DLGPROC)StackDialogProc);
	fpu_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_FPSTACK, dis_window, (DLGPROC)FPStackDialogProc);

	basic_dialog = CreateDialogW(hInstance, (LPCWSTR)IDD_BASIC, dis_window, (DLGPROC)BASICDialogProc);
	sysvar_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_SYSVARS, dis_window, (DLGPROC)SYSVARDialogProc);

	hbmp = LoadBitmap(hInstance, (LPCSTR)IDB_BACKGROUND);
	background = CreatePatternBrush(hbmp);
	DeleteObject(hbmp);

	popup_menu = LoadMenu(hInstance, (LPCTSTR)IDR_POPUP);

	ShowWindow(dis_dialog, SW_SHOWNORMAL);
	ShowWindow(dis_window, nCmdShow);
	ShowWindow(emu_window, SW_SHOWNORMAL);
	ShowWindow(coverage_window, SW_SHOWNORMAL);
	ShowWindow(reg_dialog, SW_SHOWNORMAL);
	ShowWindow(mem_dialog, SW_SHOWNORMAL);
	ShowWindow(pctrace_dialog, SW_SHOWNORMAL);

	GetWindowRect(dis_window, &rect);
	SetWindowPos(mem_dialog, NULL, rect.right, rect.top, 0,0, SWP_NOSIZE);
	GetWindowRect(mem_dialog, &rect2);
	SetWindowPos(reg_dialog, NULL, rect.right, rect2.bottom, 0,0, SWP_NOSIZE);
	GetWindowRect(reg_dialog, &rect);
	SetWindowPos(emu_window, NULL, rect.right, rect2.bottom, 0,0, SWP_NOSIZE);

	//show_reg = show_mem = show_stk = show_fpu = show_cov = show_pct = 1;

	hourglass = LoadCursor(NULL, IDC_WAIT);

	SetTimer(dis_window, 1, 1000, NULL);

//	EMU_STOP,
//	EMU_RUN,
//	EMU_STEP,
//	EMU_STEPINTO,

	ShowWindow(coverage_window, SW_HIDE);
	ShowWindow(reg_dialog, SW_SHOWNORMAL); show_reg = 1;
	ShowWindow(mem_dialog, SW_HIDE);
	ShowWindow(pctrace_dialog, SW_HIDE);
	ShowWindow(stats_dialog, SW_HIDE);
	ShowWindow(stack_dialog, SW_HIDE);
	ShowWindow(fpu_dialog, SW_HIDE);

	db_init();
	emulate_init();
	init_sound();
	AY_init();
	init_tape();
	init_machine(SPEC_48K);
	set_machine_rate(1);
	disassemble_plain();
	update_display();

	emulating = EMU_RUN;

	quit = 0;
	do
	{
		if (emulating==EMU_RUN || emulating == EMU_STEP)
		{
			int granularity = 10000;
			while (granularity--)
			{
				emulate_next();
				if (check_breakpoints())
				{
					emulating = EMU_STOP;
					update_display();
					break;
				}
			}
		}
		else if (emulating==EMU_STEPINTO)
		{
			emulate_next();
			update_display();
			emulating = EMU_STOP;
		}

		while (PeekMessage(&msg, NULL, 0, 0, PM_NOREMOVE))
		{
			if (GetMessage(&msg, NULL, 0, 0) <= 0)
			{
				quit = 1;
				break;
			}
		
			if (!IsDialogMessage(dis_dialog, &msg))
			{
				TranslateMessage(&msg);
				DispatchMessage(&msg);
			}
		}

	} while (!quit);

	KillTimer(dis_window, 1);

	emulate_stop();
	AY_shutdown();
	kill_sound();
	free_tape();
	kill_machine();
	db_shutdown();

	DeleteObject(background);
	timeEndPeriod(1);
	FreeLibrary(rich_lib);
	CoUninitialize();
return 0;
}

void set_emu_state(int state)
{
	emulating = state;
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
	sprintf_s(regs, 4096, "unfinished :-(");
	MessageBox(dis_window, regs, "Startup Registers", MB_OK);

return;
}

static ASM_ENTRY entries[65536];

static char *text=NULL;
static unsigned int text_size = 1024000;
static unsigned int text_pos = 0;

void addline(char *line)
{
	unsigned int l = (unsigned int)strlen(line);

	while (l + text_pos >= text_size)
	{
		text_size *= 2;
		char *tmp = realloc(text, text_size);
		assert(tmp);
		text = tmp;
	}
	strcpy(text+text_pos, line);
	text_pos += l;
	text[text_pos]='\0';
return;
}

static char line[65536*8];
static int local = 0;
void reset_locals()
{
	local = 0;
}

//void GetC(char *c, char *d)
//{
//	c;d;
//}

void newline(int offset, ASM_ENTRY *entry)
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
			sprintf_s(line, sizeof line, "%s\t%04X\tdb 0x%02X\n", entry->label, offset, peek_fast(entry->address));
			break;
		case TYP_DATAW:	
			sprintf_s(line, sizeof line, "%s\t%04X\tdw 0x%04X\n", entry->label, offset, peek_fast(entry->address)+256*peek_fast(entry->address+1));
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
				offset += dx*2;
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
			DAsm(instr, entry->address, &code, &loc,0);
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
	for (x = 0; x < MAX_LABEL_LEN-1; x++)
		entry->label[x] = ' ';
	entry->label[MAX_LABEL_LEN-1]='\0';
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

int dehex(char *h)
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
	char line3[256];
	char line2[256];
	int size;
	int z;
	int line_no=0;
	unsigned short cptr_no;
	unsigned int cptr_large_no;

	text = malloc(text_size);
	assert(text);
	text_pos = 0;

	cptr_no = 0;
	cptr_large_no = 0;
	do
	{
		assert(line_no >= 0 && line_no < 65536);
		pc_entry[line_no++].pc = cptr_no;
		size = DAsm(line3, cptr_no, &type, &target, cptr_no);
		line3[0]='\0';
		sprintf_s(line2, sizeof line2, "%04X ", cptr_no);
		strcat(line3, line2);
		for (z = 0; z < size; z++)
		{
			sprintf_s(line2, sizeof line2, "%02X ", peek_fast((unsigned short)z+cptr_no));
			strcat(line3, line2);
		}
		for (;z < 4; z++)
		{
			strcat(line3, "   ");
		}
		size = DAsm(line2, cptr_no, &type, &target, cptr_no);
		strcat(line3, line2);
		strcat(line3, "\n");
		addline(line3);
		cptr_no += (unsigned short)size;
		cptr_large_no += (unsigned int)size;
	} while (cptr_large_no < 65536);
	pc_line_count = line_no;

	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)text);
	free(text);
}
