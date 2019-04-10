//----------------------------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//----------------------------------------------------------------------------------------------------------
#define _WIN32_DCOM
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
#include "files.h"
#include "machine.h"
#include "emu.h"
#include "zxgfx.h"
#include "z80toC.h"
#include "sound.h"
#include "ay8912.h"
#include "stats.h"
#include "statwin.h"
#include "breakpt.h"

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------

//local
static HMENU main_menu;
static HMENU popup_menu;
static HCURSOR hourglass, old_cursor;
static int quit;
static int show_mem, show_reg, show_stk, show_fpu, show_cov;
static int emulating;
static HWND status_window;

//global
HWND dis_dialog;
HWND dis_window;
HWND emu_window;
HINSTANCE dis_instance;

//local const
static char specconv_class[] = "specconvCLASS";
static char emu_class[] = "specemuCLASS";
static unsigned int __stdcall emulation(void *p);
static volatile int emu_exit;

void paint_screen(HDC hdc, unsigned int first_line);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static char working_directory[_MAX_PATH];
char *get_working_folder(void)
{
	return working_directory;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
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

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void set_wait_cursor()
{
	old_cursor = SetCursor(hourglass);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void unset_wait_cursor()
{
	SetCursor(old_cursor);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
unsigned char kempston_keys = 0;
unsigned char speckeys[8]={0xff,0xff,0xff,0xff,0xff,0xff,0xff,0xff};
static unsigned char keyboard[256];

//1-5  6-0  Q-T  Y-P  A-G  H-Enter  CAPS-V B-SPACE

static const unsigned char keys[8][5]=
{
	{'1','2','3','4','5'},			{'0','9','8','7','6'},				//{'6','7','8','9','0'},
	{'Q','W','E','R','T'},			{'P','O','I','U','Y'},				//{'Y','U','I','O','P'}.
	{'A','S','D','F','G'},			{VK_RETURN,'L','K','J','H'},		//{'H','J','K','L',VK_RETURN},
	{VK_SHIFT,'Z','X','C','V'},		{VK_SPACE,VK_CONTROL,'M','N','B'},	//{'B','N','M',VK_RSHIFT,VK_SPACE}
};

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void flush_keyboard(void)
{
	memset(keyboard, 0, sizeof keyboard);
	memset(speckeys, 0xff, sizeof speckeys);
	kempston_keys = 0;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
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
	//"
	if (keyboard[VK_SHIFT] && keyboard[0xDE])
	{
		speckeys[3] &= ~(1<<0);//P
		speckeys[7] &= ~(1<<1);//sym shift
		speckeys[6] |=  (1<<0);//no caps shift
	}
	if (keyboard[0xBC])//comma
	{
		speckeys[7] &= ~(1<<3);//N
		speckeys[7] &= ~(1<<1);//sym shift
	}
	if (keyboard[0xBE])//full stop
	{
		speckeys[7] &= ~(1<<2);//M
		speckeys[7] &= ~(1<<1);//sym shift
	}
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

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
LRESULT CALLBACK EmuWindowProc(HWND hwnd, UINT uMsg, WPARAM wParam, LPARAM lParam)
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
				paint_screen(paint.hdc,20);
				EndPaint(hwnd, &paint);
			}
			}
			break;

		case WM_KEYDOWN:
			if ((wParam & 0xff) == VK_F1)
				setr(0xb8);
			process_kbd_message((unsigned int)wParam, 1);
			break;
		case WM_KEYUP:
			process_kbd_message((unsigned int)wParam, 0);
			break;

		case WM_ACTIVATE:
			flush_keyboard();
			break;

		case WM_SIZE:
			set_screen_size(LOWORD(lParam), HIWORD(lParam));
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
LRESULT CALLBACK WindowProc(HWND hwnd, UINT uMsg, WPARAM wParam, LPARAM lParam)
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
						if (start_regs=load())
						{
							emulate_start_game(start_regs);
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
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_48K:
						init_machine(SPEC_48K);
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_128K:
						init_machine(SPEC_128K);
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_PLUS2:
						init_machine(SPEC_PLUS2);
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_PLUS2A:
						init_machine(SPEC_PLUS2A);
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_PLUS3:
						init_machine(SPEC_PLUS3);
						emulating = EMU_STOP;
						update_display();
						break;
					case ID_OPTIONS_NONE:
						init_machine(SPEC_48K);
						emulating = EMU_STOP;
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
						update_display();
						emulating = EMU_RUN;
						SetFocus(emu_window);
						break;

					//help menu
					case ID_HELP_ABOUT:
						MessageBox(NULL,	"Speccy Decompiler\n"
											"(C) Copyright Jim Shaw 2004\n"
											"All Rights Reserved.\n",
											"About", MB_OK);
						break;

					//popup menu
					case ID_POPUP_BREAKPOINT:
						{
						int start, end;
						int line;
						
						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);
						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);
						if (toggle_breakpoint_line(line)==0)
							set_breakpoint_line(line);
						}
						break;

					case ID_POPUP_SETPC:
						{
						int start, end;
						int line;
						
						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);
						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);
						{
						REG_PACK *regs = get_regs();
						regs->pc = get_pc_entry(line);
						}
						}
						break;

				}
			}
			break;

		default:
			return DefWindowProc(hwnd, uMsg, wParam, lParam);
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
static void get_name(void)
{
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void tag(int type)
{
	type;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK DialogProc(HWND hwndDlg, UINT uMsg, WPARAM wParam, LPARAM lParam)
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
			strcpy(charfmt.szFaceName, "Courier New");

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
					{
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
					{
						unsigned short pc;
						pc = find_next_pc();
						emulating = EMU_STEP;
						set_temp_breakpoint(pc);
					}
					break;

				case IDC_STEPINTO:
					{
						emulating = EMU_STEPINTO;
					}
					break;

				case IDC_BREAKPOINT:
					do_breakpoint_dialog(hwndDlg);
					break;

				case IDC_RESTART:
					reset_machine();
					update_display();
					break;

				case IDC_TOGGLE_MEM:
					show_mem ^= 1;
					toggle_mem_dialog(show_mem);
					break;

				case IDC_TOGGLE_REG:
					show_reg ^= 1;
					toggle_reg_dialog(show_reg);
					break;

				case IDC_TOGGLE_STACK:
					show_stk ^= 1;
					toggle_stk_dialog(show_stk);
					break;

				case IDC_TOGGLE_FPSTACK:
					show_fpu ^= 1;
					toggle_fpu_dialog(show_fpu);
					break;

				case IDC_TOGGLE_COVERAGE:
					show_cov ^= 1;
					toggle_cov_dialog(show_cov);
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
					break;

				case IDC_FASTSCREEN:
					toggle_fastscreen();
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

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
int APIENTRY WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR     lpCmdLine, int       nCmdShow)
{

	WNDCLASSEX clas;
	MSG msg;
	int style, ex_style;
	RECT rect;
	HINSTANCE rich_lib;
//	HBITMAP hbmp;
	uintptr_t emulator;
	unsigned int handle;

	lpCmdLine;
	hPrevInstance;

	CoInitializeEx(NULL, COINIT_MULTITHREADED);
	InitCommonControls();
    rich_lib = LoadLibrary("RICHED32.DLL");

	GetCurrentDirectory(_MAX_PATH, working_directory);

	dis_instance = hInstance;

	//main class
	clas.cbSize = sizeof(WNDCLASSEX);
	clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
	clas.lpfnWndProc = WindowProc;
	clas.cbClsExtra = 0;
	clas.cbWndExtra = 0;
	clas.hInstance = hInstance;
	clas.hIcon = NULL;
	clas.hCursor = NULL;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszMenuName = NULL;
	clas.lpszClassName = specconv_class;
	clas.hIconSm = 0;
	RegisterClassEx(&clas);

	hourglass = LoadCursor(NULL, IDC_WAIT);

	//main window
	ex_style=0;
	style = WS_CAPTION|WS_SYSMENU|WS_MINIMIZEBOX|WS_VISIBLE;
	dis_window = CreateWindowEx(ex_style, specconv_class, "Speccy Decompiler", style, 50,50, CW_USEDEFAULT, CW_USEDEFAULT, NULL, NULL, hInstance, 0);
	main_menu = LoadMenu(hInstance, (LPCTSTR)IDR_MENU1);
	SetMenu(dis_window, main_menu);

	//dis dialog
	dis_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_DISDIALOG, dis_window, DialogProc);
	GetWindowRect(dis_dialog, &rect);
	AdjustWindowRectEx(&rect, style , TRUE, ex_style);
	SetWindowPos(dis_window, NULL, 0,0, rect.right - rect.left, rect.bottom - rect.top, SWP_NOMOVE|SWP_NOZORDER);

	old_richedit_drop_proc = (WNDPROC)GetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWL_WNDPROC);
	SetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWL_WNDPROC, (LONG_PTR)RichEditDialogProc);

	//emu class
	clas.lpfnWndProc = EmuWindowProc;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszClassName = emu_class;
	RegisterClassEx(&clas);

	//status window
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

	//emu window
	ex_style = WS_EX_TOOLWINDOW|WS_EX_TOPMOST;
	style = WS_CAPTION|WS_VISIBLE|WS_SIZEBOX;
	rect.top=rect.left=0;
	get_screen_size((unsigned int *)&rect.right, (unsigned int *)&rect.bottom);
	AdjustWindowRectEx(&rect, style , FALSE, ex_style);
	emu_window = CreateWindowEx(ex_style, emu_class, "Emulation", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top,NULL, NULL, hInstance, 0);

	popup_menu = LoadMenu(hInstance, (LPCTSTR)IDR_POPUP);

	ShowWindow(emu_window, nCmdShow);	
	ShowWindow(dis_dialog, SW_SHOWNORMAL);
	ShowWindow(dis_window, SW_SHOWNORMAL);

	{
	int w,h;
	GetWindowRect(emu_window, &rect);
	w=rect.right-rect.left;
	h=rect.bottom-rect.top;
	GetWindowRect(dis_window, &rect);
	MoveWindow(emu_window, rect.right, rect.top, w,h, TRUE);
	}

	//other windows
	create_stats_dialogs(hInstance);

	show_reg = 1;
	show_mem = show_stk = show_fpu = show_cov = 0;

	toggle_reg_dialog(show_reg);
	toggle_mem_dialog(show_mem);
	toggle_stk_dialog(show_stk);
	toggle_fpu_dialog(show_fpu);
	toggle_cov_dialog(show_cov);

	init_sound(dis_window);
	AY_init();
	init_tape();
	init_machine(SPEC_128K);
	set_machine_rate(1);
	emulate_init();
	disassemble_plain();
	update_display();
	emulating = EMU_RUN;

	emulator = _beginthreadex(NULL, 0, emulation, NULL, 0, &handle);

	ShowWindow(dis_window, SW_SHOW);

	quit = 0;
	do
	{
		if (GetMessage(&msg, NULL, 0,0) <= 0)
			break;
		if (!IsDialogMessage(dis_dialog, &msg))
		{
			TranslateMessage(&msg);
			DispatchMessage(&msg);
		}
	} while (!quit);

	emulating = EMU_QUIT;
	emu_exit = 1;
	while (emu_exit == 1)
		Sleep(1);

	emulate_stop();
	AY_shutdown();
	kill_sound();

	FreeLibrary(rich_lib);

return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned int __stdcall emulation(void *p)
{
	p;
	
	do
	{
		if (emulating==EMU_RUN || emulating == EMU_STEP)
		{
			emulate_next();
			if (check_breakpoints())
			{
				emulating = EMU_STOP;
				update_display();
			}
		}
		else if (emulating==EMU_STEPINTO)
		{
			emulate_next();
			update_display();
			emulating = EMU_STOP;
		}
	} while (emu_exit == 0);

	emu_exit = 0;

return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void set_emu_state(int state)
{
	emulating = state;
}
