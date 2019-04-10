; -- Machine type PW
; mark_description "Intel(R) C++ Compiler for 32-bit applications, Version 9.0    Build 20051020Z %s";
; mark_description "-Qvc7.1 -Qlocation,link,C:\\Program Files\\Microsoft Visual Studio .NET 2003\\Vc7\\Bin -c -O2 -Og -Ob2 -Oi -";
; mark_description "Ot -Oy -G7 -GA -D WIN32 -D _WINDOWS -D _MBCS -GF -FD -MT -Gy -YXStdAfx.h -Fp.\\Profile/disz80.pch -FAs -Fa.\\";
; mark_description "Profile/ -Fo.\\Profile/ -W3 -nologo -Zd -Gd -Qmultibyte-chars -Qvc7.1 -Qlocation,link,C:\\Program Files\\Mic";
; mark_description "rosoft Visual Studio .NET 2003\\Vc7\\bin";
;ident "Intel(R) C++ Compiler for 32-bit applications, Version 9.0    Build 20051020Z %s"
;ident "-Qvc7.1 -Qlocation,link,C:\\Program Files\\Microsoft Visual Studio .NET 2003\\Vc7\\Bin -c -O2 -Og -Ob2 -Oi -Ot -Oy -G7 -GA -D "
	.486P
 	.387
	OPTION DOTNAME
	ASSUME	CS:FLAT,DS:FLAT,SS:FLAT
;ident "-defaultlib:uuid.lib"
;ident "-defaultlib:uuid.lib"
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?check_breakpoints@@YAHXZ
; -- Begin  ?check_breakpoints@@YAHXZ
; mark_begin;
IF @Version GE 612
  .MMX
  MMWORD TEXTEQU <QWORD>
ENDIF
IF @Version GE 614
  .XMM
  XMMWORD TEXTEQU <OWORD>
ENDIF
       ALIGN     4
	PUBLIC ?check_breakpoints@@YAHXZ

?check_breakpoints@@YAHXZ	PROC NEAR
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        push      esi                                           ;50.1
        push      ebx                                           ;50.1
        push      esi                                           ;50.1
$LN2:

;;; 	int z;
;;; 	BREAKPOINT *bp = breakpoints;

        mov       ebx, OFFSET FLAT: ?breakpoints@@4PAUBREAKPOINT@@A ;52.14
$LN3:

;;; 	REG_PACK *regs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;53.19
                                ; LOE eax ebx ebp esi edi
$B1$2:                          ; Preds $B1$1
$LN4:

;;; 
;;; 	for (z = 0; z < n_breakpoints; z++, bp++)

        mov       edx, DWORD PTR ?n_breakpoints@@4HA            ;55.18
$LN5:
        test      edx, edx                                      ;55.2
        jle       $B1$8         ; Prob 1%                       ;55.2
                                ; LOE eax edx ebx ebp esi edi
$B1$3:                          ; Preds $B1$2
$LN6:

;;; 	{
;;; 		if (bp->pc == regs->pc && (bp->flags&BP_ACTIVE))

        movzx     eax, WORD PTR [eax+10]                        ;57.17
        xor       ecx, ecx                                      ;
        
                                ; LOE eax edx ecx ebx ebp edi
$B1$4:                          ; Preds $B1$6 $B1$3
$LN7:
        movzx     esi, WORD PTR [ebx]                           ;57.7
$LN8:
        cmp       esi, eax                                      ;57.3
        jne       $B1$6         ; Prob 50%                      ;57.3
                                ; LOE eax edx ecx ebx ebp edi
$B1$5:                          ; Preds $B1$4
$LN9:
        mov       esi, DWORD PTR [ebx+4]                        ;57.30
$LN10:
        test      esi, 1                                        ;57.40
$LN11:
        jne       $B1$9         ; Prob 10%                      ;57.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B1$6:                          ; Preds $B1$5 $B1$4
$LN12:
        add       ecx, 1                                        ;55.33
$LN13:
        add       ebx, 8                                        ;55.38
$LN14:
        cmp       ecx, edx                                      ;55.2
        jl        $B1$4         ; Prob 90%                      ;55.2
                                ; LOE eax edx ecx ebx ebp edi
$B1$8:                          ; Preds $B1$6 $B1$2
$LN15:

;;; 		{
;;; 			if (bp->flags & BP_TEMP)
;;; 				remove_breakpoint(z);
;;; 			return 1;
;;; 		}
;;; 	}
;;; return 0;

        xor       eax, eax                                      ;64.8
        pop       ecx                                           ;64.8
        pop       ebx                                           ;64.8
        pop       esi                                           ;64.8
        ret                                                     ;64.8
                                ; LOE
$B1$9:                          ; Preds $B1$5                   ; Infreq
        mov       eax, esi                                      ;
$LN16:
        test      al, 2                                         ;59.20
$LN17:
        je        $B1$11        ; Prob 78%                      ;59.4
                                ; LOE ecx ebp esi edi
$B1$10:                         ; Preds $B1$9                   ; Infreq
$LN18:
        mov       eax, ecx                                      ;60.5
        call      ?remove_breakpoint$@@YAXH@Z                   ;60.5
                                ; LOE ebp esi edi
$B1$11:                         ; Preds $B1$10 $B1$9            ; Infreq
$LN19:
        mov       eax, 1                                        ;61.11
        pop       ecx                                           ;61.11
        pop       ebx                                           ;61.11
        pop       esi                                           ;61.11
        ret                                                     ;61.11
        ALIGN     4
                                ; LOE
; mark_end;
?check_breakpoints@@YAHXZ ENDP
.LN?check_breakpoints@@YAHXZ:
;?check_breakpoints@@YAHXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?check_breakpoints@@YAHXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?remove_breakpoint@@YAXH@Z
; -- Begin  ?remove_breakpoint@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?remove_breakpoint@@YAXH@Z

?remove_breakpoint@@YAXH@Z	PROC NEAR
; parameter 1(z): eax
$B2$1:                          ; Preds $B2$0

;;; {

$LN20:
        mov       eax, DWORD PTR [esp+4]                        ;37.1
	PUBLIC   ?remove_breakpoint$@@YAXH@Z
?remove_breakpoint$@@YAXH@Z::                                   ;
        push      esi                                           ;37.1
        push      ebx                                           ;37.1
$LN21:

;;; 	if (n_breakpoints==0)

        mov       ebx, DWORD PTR ?n_breakpoints@@4HA            ;38.6
$LN22:
        test      ebx, ebx                                      ;38.2
        je        $B2$5         ; Prob 28%                      ;38.2
                                ; LOE eax ebx ebp edi
$B2$2:                          ; Preds $B2$1
$LN23:

;;; 		return;
;;; 	if (z < 0)

        test      eax, eax                                      ;40.2
        jl        $B2$5         ; Prob 20%                      ;40.2
                                ; LOE eax ebx ebp edi
$B2$3:                          ; Preds $B2$2
        lea       ecx, DWORD PTR [eax+eax]                      ;
        add       ecx, ecx                                      ;
$LN24:

;;; 		return;
;;; 	memmove(breakpoints+z, breakpoints+z+1, sizeof(BREAKPOINT)*n_breakpoints-z-1);

        lea       edx, DWORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[ecx+ecx] ;42.2
$LN25:
        lea       ecx, DWORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[ecx+ecx+8] ;42.25
$LN26:
        lea       esi, DWORD PTR [ebx+ebx]                      ;42.74
        add       esi, esi                                      ;42.74
        add       esi, esi                                      ;42.74
$LN27:
        sub       esi, eax                                      ;42.75
$LN28:
        add       esi, -1                                       ;42.77
        push      esi                                           ;42.77
        push      ecx                                           ;42.77
        push      edx                                           ;42.77
$LN29:
        call      _memmove                                      ;42.2
                                ; LOE ebx ebp edi
$B2$4:                          ; Preds $B2$3
$LN30:

;;; 	n_breakpoints--;

        add       ebx, -1                                       ;43.2
        mov       DWORD PTR ?n_breakpoints@@4HA, ebx            ;43.2
$LN31:

;;; }

        add       esp, 12                                       ;44.1
        pop       ebx                                           ;44.1
        pop       esi                                           ;44.1
        ret                                                     ;44.1
                                ; LOE
$B2$5:                          ; Preds $B2$2 $B2$1
$LN32:
        pop       ebx                                           ;39.3
        pop       esi                                           ;39.3
        ret                                                     ;39.3
        ALIGN     4
                                ; LOE
; mark_end;
?remove_breakpoint@@YAXH@Z ENDP
.LN?remove_breakpoint@@YAXH@Z:
;?remove_breakpoint@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?remove_breakpoint@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_breakpoint_line@@YAHI@Z
; -- Begin  ?toggle_breakpoint_line@@YAHI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_breakpoint_line@@YAHI@Z

?toggle_breakpoint_line@@YAHI@Z	PROC NEAR
; parameter 1(line): 8 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN33:
        push      esi                                           ;71.1
        push      DWORD PTR [esp+8]                             ;71.1
$LN34:

;;; 	return toggle_breakpoint(get_pc_entry(line));

        call      ?get_pc_entry@@YAGI@Z                         ;72.27
                                ; LOE eax ebx ebp esi edi
$B3$6:                          ; Preds $B3$1
        pop       ecx                                           ;72.27
                                ; LOE eax ebx ebp esi edi
$B3$2:                          ; Preds $B3$6
$LN35:
        call      ?toggle_breakpoint$@@YAHG@Z                   ;72.9
                                ; LOE eax ebx ebp esi edi
$B3$3:                          ; Preds $B3$2
        pop       ecx                                           ;72.9
        ret                                                     ;72.9
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_breakpoint_line@@YAHI@Z ENDP
.LN?toggle_breakpoint_line@@YAHI@Z:
;?toggle_breakpoint_line@@YAHI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_breakpoint_line@@YAHI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_breakpoint@@YAHG@Z
; -- Begin  ?toggle_breakpoint@@YAHG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_breakpoint@@YAHG@Z

?toggle_breakpoint@@YAHG@Z	PROC NEAR
; parameter 1(pc): eax
$B4$1:                          ; Preds $B4$0

;;; {

$LN36:
        movzx     eax, WORD PTR [esp+4]                         ;79.1
	PUBLIC   ?toggle_breakpoint$@@YAHG@Z
?toggle_breakpoint$@@YAHG@Z::                                   ;
        push      esi                                           ;79.1
        push      ebx                                           ;79.1
$LN37:

;;; 	int x;
;;; 	BREAKPOINT *bp = breakpoints;
;;; 	for (x = 0; x < n_breakpoints; x++, bp++)

        mov       ecx, DWORD PTR ?n_breakpoints@@4HA            ;82.18
$LN38:
        mov       ebx, OFFSET FLAT: ?breakpoints@@4PAUBREAKPOINT@@A ;81.14
$LN39:
        test      ecx, ecx                                      ;82.2
        jle       $B4$6         ; Prob 1%                       ;82.2
                                ; LOE eax ecx ebx ebp esi edi
$B4$2:                          ; Preds $B4$1
        xor       edx, edx                                      ;
$LN40:

;;; 	{
;;; 		if (bp->pc == pc)

        movzx     eax, ax                                       ;84.17
        
                                ; LOE eax edx ecx ebx ebp edi
$B4$3:                          ; Preds $B4$4 $B4$2
$LN41:
        movzx     esi, WORD PTR [ebx]                           ;84.7
$LN42:
        cmp       esi, eax                                      ;84.3
        je        $B4$7         ; Prob 4%                       ;84.3
                                ; LOE eax edx ecx ebx ebp edi
$B4$4:                          ; Preds $B4$3
$LN43:
        add       ebx, 8                                        ;82.38
$LN44:
        add       edx, 1                                        ;82.33
$LN45:
        cmp       edx, ecx                                      ;82.2
        jl        $B4$3         ; Prob 90%                      ;82.2
                                ; LOE eax edx ecx ebx ebp edi
$B4$6:                          ; Preds $B4$4 $B4$1
$LN46:

;;; 		{
;;; 			bp->flags ^= BP_ACTIVE;
;;; 			return 1;
;;; 		}
;;; 	}
;;; return 0;

        xor       eax, eax                                      ;90.8
        pop       ebx                                           ;90.8
        pop       esi                                           ;90.8
        ret                                                     ;90.8
                                ; LOE
$B4$7:                          ; Preds $B4$3                   ; Infreq
$LN47:
        xor       DWORD PTR [ebx+4], 1                          ;86.4
$LN48:
        mov       eax, 1                                        ;87.11
        pop       ebx                                           ;87.11
        pop       esi                                           ;87.11
        ret                                                     ;87.11
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_breakpoint@@YAHG@Z ENDP
.LN?toggle_breakpoint@@YAHG@Z:
;?toggle_breakpoint@@YAHG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_breakpoint@@YAHG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_breakpoint_line@@YAXI@Z
; -- Begin  ?set_breakpoint_line@@YAXI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_breakpoint_line@@YAXI@Z

?set_breakpoint_line@@YAXI@Z	PROC NEAR
; parameter 1(line): 8 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN49:
        push      esi                                           ;107.1
        push      DWORD PTR [esp+8]                             ;107.1
$LN50:

;;; 	set_breakpoint(get_pc_entry(line));

        call      ?get_pc_entry@@YAGI@Z                         ;108.17
                                ; LOE eax ebx ebp esi edi
$B5$6:                          ; Preds $B5$1
        pop       ecx                                           ;108.17
                                ; LOE eax ebx ebp esi edi
$B5$2:                          ; Preds $B5$6
$LN51:
        call      ?set_breakpoint$@@YAXG@Z                      ;108.2
                                ; LOE ebx ebp esi edi
$B5$3:                          ; Preds $B5$2
$LN52:

;;; }

        pop       ecx                                           ;109.1
        ret                                                     ;109.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_breakpoint_line@@YAXI@Z ENDP
.LN?set_breakpoint_line@@YAXI@Z:
;?set_breakpoint_line@@YAXI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_breakpoint_line@@YAXI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_breakpoint@@YAXG@Z
; -- Begin  ?set_breakpoint@@YAXG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_breakpoint@@YAXG@Z

?set_breakpoint@@YAXG@Z	PROC NEAR
; parameter 1(pc): eax
$B6$1:                          ; Preds $B6$0

;;; {

$LN53:
        movzx     eax, WORD PTR [esp+4]                         ;97.1
	PUBLIC   ?set_breakpoint$@@YAXG@Z
?set_breakpoint$@@YAXG@Z::                                      ;
$LN54:

;;; 	breakpoints[n_breakpoints].pc = pc;

        mov       edx, DWORD PTR ?n_breakpoints@@4HA            ;98.14
$LN55:
        mov       WORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+edx*8], ax ;98.2
$LN56:

;;; 	breakpoints[n_breakpoints].flags = BP_ACTIVE;

        mov       DWORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+edx*8+4], 1 ;99.2
$LN57:

;;; 	n_breakpoints++;

        add       edx, 1                                        ;100.2
        mov       DWORD PTR ?n_breakpoints@@4HA, edx            ;100.2

;;; }

$LN58:
        ret                                                     ;101.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_breakpoint@@YAXG@Z ENDP
.LN?set_breakpoint@@YAXG@Z:
;?set_breakpoint@@YAXG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_breakpoint@@YAXG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_temp_breakpoint@@YAXG@Z
; -- Begin  ?set_temp_breakpoint@@YAXG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_temp_breakpoint@@YAXG@Z

?set_temp_breakpoint@@YAXG@Z	PROC NEAR
; parameter 1(pc): 4 + esp
$B7$1:                          ; Preds $B7$0

;;; {

$LN59:
$LN60:
        movzx     eax, WORD PTR [esp+4]                         ;114.6
$LN61:

;;; 	breakpoints[n_breakpoints].pc = pc;

        mov       edx, DWORD PTR ?n_breakpoints@@4HA            ;116.14
$LN62:
        mov       WORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+edx*8], ax ;116.2
$LN63:

;;; 	breakpoints[n_breakpoints].flags = BP_ACTIVE|BP_TEMP;

        mov       DWORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+edx*8+4], 3 ;117.2
$LN64:

;;; 	n_breakpoints++;

        add       edx, 1                                        ;118.2
        mov       DWORD PTR ?n_breakpoints@@4HA, edx            ;118.2

;;; }

$LN65:
        ret                                                     ;119.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_temp_breakpoint@@YAXG@Z ENDP
.LN?set_temp_breakpoint@@YAXG@Z:
;?set_temp_breakpoint@@YAXG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_temp_breakpoint@@YAXG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z

?BreakPointProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 40 + esp
; parameter 2(uMsg): 44 + esp
; parameter 3(wParam): 48 + esp
; parameter 4(lParam): 52 + esp
$B8$1:                          ; Preds $B8$0

;;; {

$LN66:
        push      esi                                           ;130.1
        push      ebx                                           ;130.1
        sub       esp, 28                                       ;130.1
$LN67:
        mov       eax, DWORD PTR [esp+44]                       ;124.18
$LN68:

;;; 	char txt[18];
;;; 	lParam; wParam;
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;133.2
        je        $B8$23        ; Prob 25%                      ;133.2
                                ; LOE eax ebp edi
$B8$2:                          ; Preds $B8$1
        cmp       eax, 78                                       ;133.2
        je        $B8$32        ; Prob 33%                      ;133.2
                                ; LOE eax ebp edi
$B8$3:                          ; Preds $B8$2
        cmp       eax, 273                                      ;133.2
        jne       $B8$32        ; Prob 50%                      ;133.2
                                ; LOE ebp edi
$B8$4:                          ; Preds $B8$3
$LN69:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			int z;
;;; 			SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_RESETCONTENT, 0,0);
;;; 			for (z = 0; z < n_breakpoints; z++)
;;; 			{
;;; 				if (breakpoints[z].flags & BP_ACTIVE)
;;; 					sprintf(txt, "Active   0x%04X", breakpoints[z].pc);
;;; 				else
;;; 					sprintf(txt, "Inactive 0x%04X", breakpoints[z].pc);
;;; 				SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_ADDSTRING, 0, (LPARAM)txt);
;;; 			}
;;; 			}
;;; 			return 0;
;;; 			break;
;;; 
;;; 		case WM_NOTIFY:
;;; 			break;
;;; 
;;; 		case WM_COMMAND:
;;; 			switch (LOWORD(wParam))

        movzx     eax, WORD PTR [esp+48]                        ;155.12
$LN70:
        cmp       eax, 2                                        ;155.4
        je        $B8$20        ; Prob 25%                      ;155.4
                                ; LOE eax ebp edi
$B8$5:                          ; Preds $B8$4
        cmp       eax, 1043                                     ;155.4
        jne       $B8$9         ; Prob 67%                      ;155.4
                                ; LOE eax ebp edi
$B8$6:                          ; Preds $B8$5
$LN71:

;;; 			{
;;; 				case IDCANCEL:
;;; 					EndDialog(hwndDlg, 0);
;;; 					return 1;
;;; 
;;; 				case IDC_DELETE:
;;; 					{
;;; 					int i;
;;; 					i = (int)SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_GETCURSEL,0,0);

        xor       eax, eax                                      ;164.15
$LN72:
        push      eax                                           ;164.70
        push      eax                                           ;164.70
        push      392                                           ;164.70
        push      1040                                          ;164.70
        mov       edx, DWORD PTR [esp+56]                       ;164.70
        push      edx                                           ;164.70
$LN73:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;164.15
                                ; LOE eax ebp edi
$B8$37:                         ; Preds $B8$6
        mov       ebx, eax                                      ;164.15
                                ; LOE ebx ebp edi
$B8$7:                          ; Preds $B8$37
$LN74:

;;; 					SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_DELETESTRING, i,0);

        push      0                                             ;165.65
        push      ebx                                           ;165.65
        push      386                                           ;165.65
        push      1040                                          ;165.65
        mov       edx, DWORD PTR [esp+56]                       ;165.65
        push      edx                                           ;165.65
$LN75:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;165.6
                                ; LOE ebx ebp edi
$B8$8:                          ; Preds $B8$7
$LN76:

;;; 					//memmove(&breakpoints[i], &breakpoints[i+1], (n_breakpoints-i-1)*sizeof(BREAKPOINT));
;;; 					//n_breakpoints--;
;;; 					remove_breakpoint(i);

        mov       eax, ebx                                      ;168.6
        call      ?remove_breakpoint$@@YAXH@Z                   ;168.6
        jmp       $B8$32        ; Prob 100%                     ;168.6
                                ; LOE ebp edi
$B8$9:                          ; Preds $B8$5
$LN77:
        cmp       eax, 1041                                     ;155.4
        jne       $B8$32        ; Prob 50%                      ;155.4
                                ; LOE ebp edi
$B8$10:                         ; Preds $B8$9
$LN78:

;;; 					}
;;; 					break;
;;; 
;;; 				case IDC_NEW:
;;; 					{
;;; 					int l;
;;; 					char *buffer;
;;; 					l=(int)SendDlgItemMessage(hwndDlg, IDC_BPADDRESS, WM_GETTEXTLENGTH, 0,0);

        xor       eax, eax                                      ;176.13
$LN79:
        push      eax                                           ;176.76
        push      eax                                           ;176.76
        push      14                                            ;176.76
        push      1042                                          ;176.76
        mov       edx, DWORD PTR [esp+56]                       ;176.76
        push      edx                                           ;176.76
$LN80:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;176.13
                                ; LOE eax ebp edi
$B8$38:                         ; Preds $B8$10
        mov       esi, eax                                      ;176.13
                                ; LOE ebp esi edi
$B8$11:                         ; Preds $B8$38
$LN81:

;;; 					buffer = new char[l+1];

        add       esi, 1                                        ;177.26
        push      esi                                           ;177.26
        call      ??2@YAPAXI@Z                                  ;177.26
                                ; LOE eax ebp esi edi
$B8$39:                         ; Preds $B8$11
        pop       ecx                                           ;177.26
        mov       ebx, eax                                      ;177.26
                                ; LOE ebx ebp esi edi
$B8$12:                         ; Preds $B8$39
$LN82:

;;; 					assert(buffer);

        test      ebx, ebx                                      ;178.6
        je        $B8$33        ; Prob 4%                       ;178.6
                                ; LOE ebx ebp esi edi
$B8$13:                         ; Preds $B8$45 $B8$12
$LN83:
        push      ebx                                           ;177.26
        push      esi                                           ;177.26
        push      13                                            ;177.26
        push      1042                                          ;177.26
        mov       edx, DWORD PTR [esp+56]                       ;177.26
        push      edx                                           ;177.26
$LN84:

;;; 					SendDlgItemMessage(hwndDlg, IDC_BPADDRESS, WM_GETTEXT, l+1, (LPARAM)buffer);

        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;179.6
                                ; LOE ebx ebp edi
$B8$14:                         ; Preds $B8$13
$LN85:

;;; 					set_breakpoint((unsigned short)strtoul(buffer, NULL, 16));

        push      16                                            ;180.59
        push      0                                             ;180.59
        push      ebx                                           ;180.59
$LN86:
        call      _strtoul                                      ;180.37
                                ; LOE eax ebx ebp edi
$B8$40:                         ; Preds $B8$14
        add       esp, 12                                       ;180.37
                                ; LOE eax ebx ebp edi
$B8$15:                         ; Preds $B8$40
        movzx     eax, ax                                       ;180.37
$LN87:
        call      ?set_breakpoint$@@YAXG@Z                      ;180.6
                                ; LOE ebx ebp edi
$B8$16:                         ; Preds $B8$15
$LN88:

;;; 					sprintf(txt, "Active   0x%04X", breakpoints[n_breakpoints-1].pc);

        mov       edx, DWORD PTR ?n_breakpoints@@4HA            ;181.50
$LN89:
        movzx     ecx, WORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+edx*8-8] ;181.38
$LN90:
        lea       esi, DWORD PTR [esp+8]                        ;181.14
$LN91:
        push      ecx                                           ;181.38
        push      OFFSET FLAT: ??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@ ;181.38
        push      esi                                           ;181.38
$LN92:
        call      _sprintf                                      ;181.6
                                ; LOE ebx ebp edi
$B8$41:                         ; Preds $B8$16
        add       esp, 12                                       ;181.6
                                ; LOE ebx ebp edi
$B8$17:                         ; Preds $B8$41
$LN93:

;;; 					SendDlgItemMessage(hwndDlg, IDC_BPLIST, LB_ADDSTRING, 0, (LPARAM)txt);

        lea       edx, DWORD PTR [esp+8]                        ;182.71
        push      edx                                           ;182.71
        push      0                                             ;182.71
        push      384                                           ;182.71
        push      1040                                          ;182.71
        mov       ecx, DWORD PTR [esp+56]                       ;182.71
        push      ecx                                           ;182.71
$LN94:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;182.6
                                ; LOE ebx ebp edi
$B8$18:                         ; Preds $B8$17
$LN95:
        push      ebx                                           ;177.26
$LN96:

;;; 					delete[] buffer;

        call      ??3@YAXPAX@Z                                  ;183.15
                                ; LOE ebp edi
$B8$19:                         ; Preds $B8$18
$LN97:

;;; 					}
;;; 					return 1;

        mov       eax, 1                                        ;185.13
        add       esp, 32                                       ;185.13
        pop       ebx                                           ;185.13
        pop       esi                                           ;185.13
        ret       16                                            ;185.13
                                ; LOE
$B8$20:                         ; Preds $B8$4
$LN98:
        push      0                                             ;158.25
        mov       eax, DWORD PTR [esp+44]                       ;158.25
        push      eax                                           ;158.25
$LN99:
        call      DWORD PTR __imp__EndDialog@8                  ;158.6
                                ; LOE ebp edi
$B8$21:                         ; Preds $B8$20
$LN100:
        mov       eax, 1                                        ;159.13
        add       esp, 28                                       ;159.13
        pop       ebx                                           ;159.13
        pop       esi                                           ;159.13
        ret       16                                            ;159.13
                                ; LOE
$B8$23:                         ; Preds $B8$1
$LN101:
        xor       eax, eax                                      ;138.4
$LN102:
        push      eax                                           ;138.63
        push      eax                                           ;138.63
        push      388                                           ;138.63
        push      1040                                          ;138.63
        mov       edx, DWORD PTR [esp+56]                       ;138.63
        push      edx                                           ;138.63
$LN103:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;138.4
                                ; LOE ebp edi
$B8$24:                         ; Preds $B8$23
$LN104:
        mov       eax, DWORD PTR ?n_breakpoints@@4HA            ;139.20
$LN105:
        test      eax, eax                                      ;139.4
        jle       $B8$32        ; Prob 2%                       ;139.4
                                ; LOE ebp edi
$B8$25:                         ; Preds $B8$24
        mov       DWORD PTR [esp+4], edi                        ;
        mov       edi, DWORD PTR [esp+40]                       ;
        xor       esi, esi                                      ;
        xor       ebx, ebx                                      ;
        
                                ; LOE ebx ebp esi edi
$B8$26:                         ; Preds $B8$30 $B8$25
$LN106:
        mov       eax, DWORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[0+esi*8+4] ;141.9
$LN107:
        test      al, 1                                         ;141.32
$LN108:
        je        $B8$28        ; Prob 50%                      ;141.5
                                ; LOE ebx ebp esi edi
$B8$27:                         ; Preds $B8$26
$LN109:
        movzx     eax, WORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[ebx] ;142.38
$LN110:
        lea       edx, DWORD PTR [esp+8]                        ;142.14
$LN111:
        push      eax                                           ;142.38
        push      OFFSET FLAT: ??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@ ;142.38
        push      edx                                           ;142.38
$LN112:
        call      _sprintf                                      ;142.6
                                ; LOE ebx ebp esi edi
$B8$43:                         ; Preds $B8$27
        add       esp, 12                                       ;142.6
        jmp       $B8$29        ; Prob 100%                     ;142.6
        ALIGN     4
                                ; LOE ebx ebp esi edi
$B8$28:                         ; Preds $B8$26
$LN113:
        movzx     eax, WORD PTR ?breakpoints@@4PAUBREAKPOINT@@A[ebx] ;144.38
$LN114:
        lea       edx, DWORD PTR [esp+8]                        ;144.14
$LN115:
        push      eax                                           ;144.38
        push      OFFSET FLAT: ??_C@_0BA@A@Inactive?50x?$CF04X?$AA@ ;144.38
        push      edx                                           ;144.38
$LN116:
        call      _sprintf                                      ;144.6
                                ; LOE ebx ebp esi edi
$B8$44:                         ; Preds $B8$28
        add       esp, 12                                       ;144.6
                                ; LOE ebx ebp esi edi
$B8$29:                         ; Preds $B8$44 $B8$43
$LN117:
        lea       eax, DWORD PTR [esp+8]                        ;145.70
        push      eax                                           ;145.70
        push      0                                             ;145.70
        push      384                                           ;145.70
        push      1040                                          ;145.70
        push      edi                                           ;145.70
$LN118:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;145.5
                                ; LOE ebx ebp esi edi
$B8$30:                         ; Preds $B8$29
$LN119:
        add       ebx, 8                                        ;139.35
        add       esi, 1                                        ;139.35
$LN120:
        cmp       esi, DWORD PTR ?n_breakpoints@@4HA            ;139.4
        jl        $B8$26        ; Prob 90%                      ;139.4
                                ; LOE ebx ebp esi edi
$B8$31:                         ; Preds $B8$30
        mov       edi, DWORD PTR [esp+4]                        ;
                                ; LOE ebp edi
$B8$32:                         ; Preds $B8$8 $B8$2 $B8$3 $B8$9 $B8$31
                                ;       $B8$24
$LN121:
        xor       eax, eax                                      ;148.11
        add       esp, 28                                       ;148.11
        pop       ebx                                           ;148.11
        pop       esi                                           ;148.11
        ret       16                                            ;148.11
                                ; LOE
$B8$33:                         ; Preds $B8$12                  ; Infreq
$LN122:
        push      178                                           ;178.6
        push      OFFSET FLAT: ??_C@_0O@A@?4?2breakpt?4cpp?$AA@ ;178.6
        push      OFFSET FLAT: ??_C@_06A@buffer?$AA@            ;178.6
        call      __assert                                      ;178.6
                                ; LOE ebx ebp esi edi
$B8$45:                         ; Preds $B8$33                  ; Infreq
        add       esp, 12                                       ;178.6
        jmp       $B8$13        ; Prob 100%                     ;178.6
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?BreakPointProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?BreakPointProc@@YGJPAUHWND__@@IIJ@Z:
;?BreakPointProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?do_breakpoint_dialog@@YAXPAUHWND__@@@Z
; -- Begin  ?do_breakpoint_dialog@@YAXPAUHWND__@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?do_breakpoint_dialog@@YAXPAUHWND__@@@Z

?do_breakpoint_dialog@@YAXPAUHWND__@@@Z	PROC NEAR
; parameter 1(hwndDlg): 4 + esp
$B9$1:                          ; Preds $B9$0

;;; {

$LN123:
$LN124:

;;; 	DialogBox(dis_instance, (LPCTSTR)IDD_BREAKPOINTS, hwndDlg, (DLGPROC)BreakPointProc);

        push      0                                             ;197.2
        push      OFFSET FLAT: ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z ;197.2
        push      DWORD PTR [esp+12]                            ;197.2
        push      109                                           ;197.2
        push      DWORD PTR ?dis_instance@@3PAUHINSTANCE__@@A   ;197.2
        call      DWORD PTR __imp__DialogBoxParamA@20           ;197.2
                                ; LOE ebx ebp esi edi
$B9$2:                          ; Preds $B9$1

;;; }

$LN125:
        ret                                                     ;198.1
        ALIGN     4
                                ; LOE
; mark_end;
?do_breakpoint_dialog@@YAXPAUHWND__@@@Z ENDP
.LN?do_breakpoint_dialog@@YAXPAUHWND__@@@Z:
;?do_breakpoint_dialog@@YAXPAUHWND__@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?do_breakpoint_dialog@@YAXPAUHWND__@@@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?breakpoints@@4PAUBREAKPOINT@@A	DB ?	; pad
	ORG $+798	; pad
	DB ?	; pad
?n_breakpoints@@4HA	DD 1 DUP (?)	; pad
_BSS	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@
;??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@
??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@	DB	65
	DB	99
	DB	116
	DB	105
	DB	118
	DB	101
	DB	32
	DB	32
	DB	32
	DB	48
	DB	120
	DB	37
	DB	48
	DB	52
	DB	88
	DB	0
;??_C@_0BA@A@Active?5?5?50x?$CF04X?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Inactive?50x?$CF04X?$AA@
;??_C@_0BA@A@Inactive?50x?$CF04X?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@Inactive?50x?$CF04X?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Inactive?50x?$CF04X?$AA@
??_C@_0BA@A@Inactive?50x?$CF04X?$AA@	DB	73
	DB	110
	DB	97
	DB	99
	DB	116
	DB	105
	DB	118
	DB	101
	DB	32
	DB	48
	DB	120
	DB	37
	DB	48
	DB	52
	DB	88
	DB	0
;??_C@_0BA@A@Inactive?50x?$CF04X?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@buffer?$AA@
;??_C@_06A@buffer?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@buffer?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@buffer?$AA@
??_C@_06A@buffer?$AA@	DB	98
	DB	117
	DB	102
	DB	102
	DB	101
	DB	114
	DB	0
;??_C@_06A@buffer?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2breakpt?4cpp?$AA@
;??_C@_0O@A@?4?2breakpt?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?4?2breakpt?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2breakpt?4cpp?$AA@
??_C@_0O@A@?4?2breakpt?4cpp?$AA@	DB	46
	DB	92
	DB	98
	DB	114
	DB	101
	DB	97
	DB	107
	DB	112
	DB	116
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0O@A@?4?2breakpt?4cpp?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__DialogBoxParamA@20:BYTE
EXTRN	__imp__EndDialog@8:BYTE
EXTRN	__imp__SendDlgItemMessageA@20:BYTE
EXTRN	?dis_instance@@3PAUHINSTANCE__@@A:BYTE
_DATA	ENDS
; mark_proc_addr_taken ?BreakPointProc@@YGJPAUHWND__@@IIJ@Z;
EXTRN	?get_pc_entry@@YAGI@Z:PROC
EXTRN	?get_regs@@YAPAUREG_PACK@@XZ:PROC
EXTRN	__assert:PROC
EXTRN	_sprintf:PROC
EXTRN	_strtoul:PROC
EXTRN	_memmove:PROC
EXTRN	??3@YAXPAX@Z:PROC
EXTRN	??2@YAPAXI@Z:PROC
	END
