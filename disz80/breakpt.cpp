//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
#include <windows.h>
#include <stdio.h>
#include <assert.h>

#include "resource.h"

#include "emu.h"
#include "breakpt.h"
#include "statwin.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
extern HINSTANCE dis_instance;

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

static BREAKPOINT breakpoints[100];
static int n_breakpoints;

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
int check_breakpoints(void)
{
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
int toggle_breakpoint_line(unsigned int line)
{
	return toggle_breakpoint(get_pc_entry(line));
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
void set_breakpoint_line(unsigned int line)
{
	set_breakpoint(get_pc_entry(line));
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
					sprintf(txt, "Active   0x%04X", breakpoints[z].pc);
				else
					sprintf(txt, "Inactive 0x%04X", breakpoints[z].pc);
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
					buffer = new char[l+1];
					assert(buffer);
					SendDlgItemMessage(hwndDlg, IDC_BPADDRESS, WM_GETTEXT, l+1, (LPARAM)buffer);
					set_breakpoint((unsigned short)strtoul(buffer, NULL, 16));
					sprintf(txt, "Active   0x%04X", breakpoints[n_breakpoints-1].pc);
					SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_ADDSTRING, 0, (LPARAM)txt);
					delete[] buffer;
					}
					return 1;
			}
			break;
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void do_breakpoint_dialog(HWND hwndDlg)
{
	DialogBox(dis_instance, (LPCTSTR)IDD_BREAKPOINTS, hwndDlg, (DLGPROC)BreakPointProc);
}
