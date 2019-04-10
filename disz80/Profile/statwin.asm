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
;	COMDAT ?get_pc_entry@@YAGI@Z
; -- Begin  ?get_pc_entry@@YAGI@Z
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
	PUBLIC ?get_pc_entry@@YAGI@Z

?get_pc_entry@@YAGI@Z	PROC NEAR
; parameter 1(line): 4 + esp
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
$LN2:
        mov       edx, DWORD PTR [esp+4]                        ;58.16
$LN3:

;;; 	return pc_entry[line].pc;

        movzx     eax, WORD PTR ?pc_entry@@4PAUPC_ENTRY@@A[0+edx*2] ;60.9
        ret                                                     ;60.9
        ALIGN     4
                                ; LOE
; mark_end;
?get_pc_entry@@YAGI@Z ENDP
.LN?get_pc_entry@@YAGI@Z:
;?get_pc_entry@@YAGI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_pc_entry@@YAGI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z

?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwnd): 4 + esp
; parameter 2(uMsg): 8 + esp
; parameter 3(wParam): 12 + esp
; parameter 4(lParam): 16 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN4:
$LN5:
        mov       eax, DWORD PTR [esp+8]                        ;66.18
$LN6:

;;; 	switch (uMsg)

        cmp       eax, 20                                       ;73.2
        jne       $B2$3         ; Prob 67%                      ;73.2
                                ; LOE eax ebx ebp esi edi
$B2$2:                          ; Preds $B2$1
$LN7:

;;; 	{
;;; 		case WM_ERASEBKGND:
;;; 			return 1;

        mov       eax, 1                                        ;76.11
        ret       16                                            ;76.11
                                ; LOE
$B2$3:                          ; Preds $B2$1
$LN8:
        cmp       eax, 16                                       ;73.2
        je        $B2$6         ; Prob 50%                      ;73.2
                                ; LOE eax ebx ebp esi edi
$B2$4:                          ; Preds $B2$3
$LN9:
        push      DWORD PTR [esp+16]                            ;72.1
        push      DWORD PTR [esp+16]                            ;72.1
        push      eax                                           ;72.1
        push      DWORD PTR [esp+16]                            ;72.1
$LN10:

;;; 
;;; //		case WM_PAINT:
;;; //			{
;;; //			PAINTSTRUCT paint={0};
;;; //			paint.hdc = (HDC)wParam;
;;; //			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))
;;; //			{
;;; //				BeginPaint(hwnd, &paint);
;;; //				paint_screen(paint.hdc);
;;; //				EndPaint(hwnd, &paint);
;;; //			}
;;; //			}
;;; //			break;
;;; //
;;; //		case WM_KEYDOWN:
;;; //			process_kbd_message(wParam, 1);
;;; //			break;
;;; //		case WM_KEYUP:
;;; //			process_kbd_message(wParam, 0);
;;; //			break;
;;; 
;;; 		case WM_CLOSE:
;;; 			break;
;;; 
;;; 		default:
;;; 			return DefWindowProc(hwnd, uMsg, wParam, lParam);

        call      DWORD PTR __imp__DefWindowProcA@16            ;102.11
                                ; LOE eax ebx ebp esi edi
$B2$5:                          ; Preds $B2$4
        ret       16                                            ;102.11
                                ; LOE
$B2$6:                          ; Preds $B2$3
$LN11:

;;; 	}
;;; return 0;

        xor       eax, eax                                      ;104.8
        ret       16                                            ;104.8
        ALIGN     4
                                ; LOE
; mark_end;
?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z:
;?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z

?RegDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN12:
        push      edi                                           ;116.1
        push      esi                                           ;116.1
        sub       esp, 60                                       ;116.1
$LN13:
        mov       eax, DWORD PTR [esp+76]                       ;110.18
$LN14:

;;; 
;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;120.2
        jne       $B3$5         ; Prob 50%                      ;120.2
                                ; LOE ebx ebp
$B3$2:                          ; Preds $B3$1
$LN15:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;126.4
$LN16:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;134.4
$LN17:
        xor       eax, eax                                      ;128.4
$LN18:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;134.4
$LN19:
        mov       DWORD PTR [esp+4], -1476395008                ;127.4
$LN20:
        mov       DWORD PTR [esp+8], eax                        ;128.4
$LN21:
        mov       DWORD PTR [esp+16], eax                       ;130.4
$LN22:
        mov       DWORD PTR [esp+12], 160                       ;129.4
$LN23:
        mov       DWORD PTR [esp+20], eax                       ;131.4
$LN24:
        mov       BYTE PTR [esp+24], al                         ;132.4
$LN25:
        mov       BYTE PTR [esp+25], al                         ;133.4
$L1:                                                            ;134.4
$LN26:
        mov       dl, BYTE PTR [edi]                            ;134.4
        add       edi, 1                                        ;134.4
        mov       BYTE PTR [esi], dl                            ;134.4
        add       esi, 1                                        ;134.4
        test      dl, dl                                        ;134.4
        jne       $L1           ; Prob 50%                      ;134.4
                                ; LOE ebx ebp
$B3$3:                          ; Preds $B3$2
$LN27:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;136.91
        push      eax                                           ;136.91
        push      4                                             ;136.91
        push      1092                                          ;136.91
        push      1036                                          ;136.91
        mov       edx, DWORD PTR [esp+88]                       ;136.91
        push      edx                                           ;136.91
$LN28:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;136.4
                                ; LOE ebx ebp
$B3$4:                          ; Preds $B3$3
$LN29:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_REGISTERS, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;138.62
        push      0                                             ;138.62
        push      12                                            ;138.62
        push      1036                                          ;138.62
        mov       eax, DWORD PTR [esp+88]                       ;138.62
        push      eax                                           ;138.62
$LN30:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;138.4
                                ; LOE ebx ebp
$B3$5:                          ; Preds $B3$4 $B3$1
$LN31:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;140.11
        add       esp, 60                                       ;140.11
        pop       esi                                           ;140.11
        pop       edi                                           ;140.11
        ret       16                                            ;140.11
        ALIGN     4
                                ; LOE
; mark_end;
?RegDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?RegDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?RegDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z

?MemDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN32:
        push      edi                                           ;154.1
        push      esi                                           ;154.1
        sub       esp, 60                                       ;154.1
$LN33:
        mov       eax, DWORD PTR [esp+76]                       ;148.18
$LN34:

;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;157.2
        jne       $B4$5         ; Prob 50%                      ;157.2
                                ; LOE ebx ebp
$B4$2:                          ; Preds $B4$1
$LN35:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;163.4
$LN36:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;171.4
$LN37:
        xor       eax, eax                                      ;165.4
$LN38:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;171.4
$LN39:
        mov       DWORD PTR [esp+4], -1476395008                ;164.4
$LN40:
        mov       DWORD PTR [esp+8], eax                        ;165.4
$LN41:
        mov       DWORD PTR [esp+16], eax                       ;167.4
$LN42:
        mov       DWORD PTR [esp+12], 160                       ;166.4
$LN43:
        mov       DWORD PTR [esp+20], eax                       ;168.4
$LN44:
        mov       BYTE PTR [esp+24], al                         ;169.4
$LN45:
        mov       BYTE PTR [esp+25], al                         ;170.4
$L2:                                                            ;171.4
$LN46:
        mov       dl, BYTE PTR [edi]                            ;171.4
        add       edi, 1                                        ;171.4
        mov       BYTE PTR [esi], dl                            ;171.4
        add       esi, 1                                        ;171.4
        test      dl, dl                                        ;171.4
        jne       $L2           ; Prob 50%                      ;171.4
                                ; LOE ebx ebp
$B4$3:                          ; Preds $B4$2
$LN47:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_MEMORY, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;173.88
        push      eax                                           ;173.88
        push      4                                             ;173.88
        push      1092                                          ;173.88
        push      1037                                          ;173.88
        mov       edx, DWORD PTR [esp+88]                       ;173.88
        push      edx                                           ;173.88
$LN48:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;173.4
                                ; LOE ebx ebp
$B4$4:                          ; Preds $B4$3
$LN49:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;175.59
        push      0                                             ;175.59
        push      12                                            ;175.59
        push      1037                                          ;175.59
        mov       eax, DWORD PTR [esp+88]                       ;175.59
        push      eax                                           ;175.59
$LN50:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;175.4
                                ; LOE ebx ebp
$B4$5:                          ; Preds $B4$4 $B4$1
$LN51:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;177.11
        add       esp, 60                                       ;177.11
        pop       esi                                           ;177.11
        pop       edi                                           ;177.11
        ret       16                                            ;177.11
        ALIGN     4
                                ; LOE
; mark_end;
?MemDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?MemDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?MemDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z

?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN52:
        push      edi                                           ;191.1
        push      esi                                           ;191.1
        sub       esp, 60                                       ;191.1
$LN53:
        mov       eax, DWORD PTR [esp+76]                       ;185.18
$LN54:

;;; 
;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;195.2
        jne       $B5$5         ; Prob 50%                      ;195.2
                                ; LOE ebx ebp
$B5$2:                          ; Preds $B5$1
$LN55:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;201.4
$LN56:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;209.4
$LN57:
        xor       eax, eax                                      ;203.4
$LN58:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;209.4
$LN59:
        mov       DWORD PTR [esp+4], -1476395008                ;202.4
$LN60:
        mov       DWORD PTR [esp+8], eax                        ;203.4
$LN61:
        mov       DWORD PTR [esp+16], eax                       ;205.4
$LN62:
        mov       DWORD PTR [esp+12], 160                       ;204.4
$LN63:
        mov       DWORD PTR [esp+20], eax                       ;206.4
$LN64:
        mov       BYTE PTR [esp+24], al                         ;207.4
$LN65:
        mov       BYTE PTR [esp+25], al                         ;208.4
$L3:                                                            ;209.4
$LN66:
        mov       dl, BYTE PTR [edi]                            ;209.4
        add       edi, 1                                        ;209.4
        mov       BYTE PTR [esi], dl                            ;209.4
        add       esi, 1                                        ;209.4
        test      dl, dl                                        ;209.4
        jne       $L3           ; Prob 50%                      ;209.4
                                ; LOE ebx ebp
$B5$3:                          ; Preds $B5$2
$LN67:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;211.87
        push      eax                                           ;211.87
        push      4                                             ;211.87
        push      1092                                          ;211.87
        push      1055                                          ;211.87
        mov       edx, DWORD PTR [esp+88]                       ;211.87
        push      edx                                           ;211.87
$LN68:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;211.4
                                ; LOE ebx ebp
$B5$4:                          ; Preds $B5$3
$LN69:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;213.58
        push      0                                             ;213.58
        push      12                                            ;213.58
        push      1055                                          ;213.58
        mov       eax, DWORD PTR [esp+88]                       ;213.58
        push      eax                                           ;213.58
$LN70:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;213.4
                                ; LOE ebx ebp
$B5$5:                          ; Preds $B5$4 $B5$1
$LN71:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;215.11
        add       esp, 60                                       ;215.11
        pop       esi                                           ;215.11
        pop       edi                                           ;215.11
        ret       16                                            ;215.11
        ALIGN     4
                                ; LOE
; mark_end;
?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z

?StackDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN72:
        push      edi                                           ;267.1
        push      esi                                           ;267.1
        sub       esp, 60                                       ;267.1
$LN73:
        mov       eax, DWORD PTR [esp+76]                       ;261.18
$LN74:

;;; 	
;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;271.2
        jne       $B6$5         ; Prob 50%                      ;271.2
                                ; LOE ebx ebp
$B6$2:                          ; Preds $B6$1
$LN75:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;277.4
$LN76:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;285.4
$LN77:
        xor       eax, eax                                      ;279.4
$LN78:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;285.4
$LN79:
        mov       DWORD PTR [esp+4], -1476395008                ;278.4
$LN80:
        mov       DWORD PTR [esp+8], eax                        ;279.4
$LN81:
        mov       DWORD PTR [esp+16], eax                       ;281.4
$LN82:
        mov       DWORD PTR [esp+12], 160                       ;280.4
$LN83:
        mov       DWORD PTR [esp+20], eax                       ;282.4
$LN84:
        mov       BYTE PTR [esp+24], al                         ;283.4
$LN85:
        mov       BYTE PTR [esp+25], al                         ;284.4
$L4:                                                            ;285.4
$LN86:
        mov       dl, BYTE PTR [edi]                            ;285.4
        add       edi, 1                                        ;285.4
        mov       BYTE PTR [esi], dl                            ;285.4
        add       esi, 1                                        ;285.4
        test      dl, dl                                        ;285.4
        jne       $L4           ; Prob 50%                      ;285.4
                                ; LOE ebx ebp
$B6$3:                          ; Preds $B6$2
$LN87:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;287.87
        push      eax                                           ;287.87
        push      4                                             ;287.87
        push      1092                                          ;287.87
        push      1049                                          ;287.87
        mov       edx, DWORD PTR [esp+88]                       ;287.87
        push      edx                                           ;287.87
$LN88:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;287.4
                                ; LOE ebx ebp
$B6$4:                          ; Preds $B6$3
$LN89:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STACK, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;289.58
        push      0                                             ;289.58
        push      12                                            ;289.58
        push      1049                                          ;289.58
        mov       eax, DWORD PTR [esp+88]                       ;289.58
        push      eax                                           ;289.58
$LN90:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;289.4
                                ; LOE ebx ebp
$B6$5:                          ; Preds $B6$4 $B6$1
$LN91:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;291.11
        add       esp, 60                                       ;291.11
        pop       esi                                           ;291.11
        pop       edi                                           ;291.11
        ret       16                                            ;291.11
        ALIGN     4
                                ; LOE
; mark_end;
?StackDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?StackDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?StackDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z

?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B7$1:                          ; Preds $B7$0

;;; {

$LN92:
        push      edi                                           ;305.1
        push      esi                                           ;305.1
        sub       esp, 60                                       ;305.1
$LN93:
        mov       eax, DWORD PTR [esp+76]                       ;299.18
$LN94:

;;; 	
;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;309.2
        jne       $B7$5         ; Prob 50%                      ;309.2
                                ; LOE ebx ebp
$B7$2:                          ; Preds $B7$1
$LN95:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;315.4
$LN96:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;323.4
$LN97:
        xor       eax, eax                                      ;317.4
$LN98:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;323.4
$LN99:
        mov       DWORD PTR [esp+4], -1476395008                ;316.4
$LN100:
        mov       DWORD PTR [esp+8], eax                        ;317.4
$LN101:
        mov       DWORD PTR [esp+16], eax                       ;319.4
$LN102:
        mov       DWORD PTR [esp+12], 160                       ;318.4
$LN103:
        mov       DWORD PTR [esp+20], eax                       ;320.4
$LN104:
        mov       BYTE PTR [esp+24], al                         ;321.4
$LN105:
        mov       BYTE PTR [esp+25], al                         ;322.4
$L5:                                                            ;323.4
$LN106:
        mov       dl, BYTE PTR [edi]                            ;323.4
        add       edi, 1                                        ;323.4
        mov       BYTE PTR [esi], dl                            ;323.4
        add       esi, 1                                        ;323.4
        test      dl, dl                                        ;323.4
        jne       $L5           ; Prob 50%                      ;323.4
                                ; LOE ebx ebp
$B7$3:                          ; Preds $B7$2
$LN107:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;325.89
        push      eax                                           ;325.89
        push      4                                             ;325.89
        push      1092                                          ;325.89
        push      1050                                          ;325.89
        mov       edx, DWORD PTR [esp+88]                       ;325.89
        push      edx                                           ;325.89
$LN108:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;325.4
                                ; LOE ebx ebp
$B7$4:                          ; Preds $B7$3
$LN109:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;327.60
        push      0                                             ;327.60
        push      12                                            ;327.60
        push      1050                                          ;327.60
        mov       eax, DWORD PTR [esp+88]                       ;327.60
        push      eax                                           ;327.60
$LN110:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;327.4
                                ; LOE ebx ebp
$B7$5:                          ; Preds $B7$4 $B7$1
$LN111:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;329.11
        add       esp, 60                                       ;329.11
        pop       esi                                           ;329.11
        pop       edi                                           ;329.11
        ret       16                                            ;329.11
        ALIGN     4
                                ; LOE
; mark_end;
?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?show_startup@@YAXXZ
; -- Begin  ?show_startup@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?show_startup@@YAXXZ

?show_startup@@YAXXZ	PROC NEAR
$B8$1:                          ; Preds $B8$0

;;; {

$LN112:
        mov       eax, 4096                                     ;337.1
        call      __chkstk                                      ;337.1
$LN113:

;;; 	char regs[4096];
;;; 	/*
;;; 	const char name[16][6]=
;;; 	{
;;; 		"I    ",
;;; 		"HL'  ",
;;; 		"DE'  ",
;;; 		"BC'  ",
;;; 		"AF'  ",
;;; 		"HL   ",
;;; 		"DE   ",
;;; 		"BC   ",
;;; 		"IX   ",
;;; 		"IY   ",
;;; 		"Int  ",
;;; 		"R    ",
;;; 		"AF   ",
;;; 		"SP   ",
;;; 		"IM   ",
;;; 		"Bord "
;;; 	};
;;; 
;;; 	sprintf(regs, "%s%02X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%04X\n%s%02X\n%s%04X\n%s%04X\n%s%02X\n%s%02X\n",
;;; 		name[0],  start_regs.I,             
;;; 		name[1],  start_regs.HL_alt,       
;;; 		name[2],  start_regs.DE_alt,       
;;; 		name[3],  start_regs.BC_alt,       
;;; 		name[4],  start_regs.AF_alt,       
;;; 		name[5],  start_regs.HL,           
;;; 		name[6],  start_regs.DE,           
;;; 		name[7],  start_regs.BC,           
;;; 		name[8],  start_regs.IX,           
;;; 		name[9],  start_regs.IY,           
;;; 		name[10], start_regs.interrupt,     
;;; 		name[11], start_regs.R,             
;;; 		name[12], start_regs.AF,           
;;; 		name[13], start_regs.SP,           
;;; 		name[14], start_regs.interrupt_mode,
;;; 		name[15], start_regs.border_colour);
;;; 	*/
;;; 	sprintf(regs, "unfinished :-(");

        lea       eax, DWORD PTR [esp]                          ;378.10
$LN114:
        push      OFFSET FLAT: ??_C@_0P@A@unfinished?5?3?9?$CI?$AA@ ;378.16
        push      eax                                           ;378.16
$LN115:
        call      _sprintf                                      ;378.2
                                ; LOE ebx ebp esi edi
$B8$6:                          ; Preds $B8$1
        add       esp, 8                                        ;378.2
                                ; LOE ebx ebp esi edi
$B8$2:                          ; Preds $B8$6
$LN116:

;;; 	MessageBox(dis_window, regs, "Startup Registers", MB_OK);

        lea       eax, DWORD PTR [esp]                          ;379.25
$LN117:
        push      0                                             ;379.52
        push      OFFSET FLAT: ??_C@_0BC@A@Startup?5Registers?$AA@ ;379.52
        push      eax                                           ;379.52
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;379.52
$LN118:
        call      DWORD PTR __imp__MessageBoxA@16               ;379.2
                                ; LOE ebx ebp esi edi
$B8$3:                          ; Preds $B8$2
$LN119:

;;; 
;;; return;

        add       esp, 4096                                     ;381.1
        ret                                                     ;381.1
        ALIGN     4
                                ; LOE
; mark_end;
?show_startup@@YAXXZ ENDP
.LN?show_startup@@YAXXZ:
;?show_startup@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?show_startup@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?disassemble_plain@@YAXXZ
; -- Begin  ?disassemble_plain@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?disassemble_plain@@YAXXZ

?disassemble_plain@@YAXXZ	PROC NEAR
$B9$1:                          ; Preds $B9$0

;;; {

$LN120:
        push      edi                                           ;840.1
        push      esi                                           ;840.1
        push      ebp                                           ;840.1
        push      ebx                                           ;840.1
        sub       esp, 536                                      ;840.1
$LN121:

;;; 	int type;
;;; 	int target;
;;; 	char line[256];
;;; 	char line2[256];
;;; 	int size;
;;; 	int z;
;;; 	int line_no=0;
;;; 	unsigned short cptr_no;
;;; 	unsigned int cptr_large_no;
;;; 
;;; 	text = (char *)malloc(text_size);

        push      DWORD PTR ?text_size@@4IA                     ;851.24
$LN122:
        call      _malloc                                       ;851.17
                                ; LOE eax ebx ebp esi edi
$B9$30:                         ; Preds $B9$1
        pop       ecx                                           ;851.17
                                ; LOE eax ebx ebp esi edi
$B9$2:                          ; Preds $B9$30
$LN123:
        mov       DWORD PTR ?text@@4PADA, eax                   ;851.2
$LN124:

;;; 	assert(text);

        test      eax, eax                                      ;852.2
        je        $B9$27        ; Prob 4%                       ;852.2
                                ; LOE ebx ebp esi edi
$B9$3:                          ; Preds $B9$37 $B9$2
$LN125:

;;; 	text_pos = 0;

        mov       DWORD PTR ?text_pos@@4IA, 0                   ;853.2
        xor       ecx, ecx                                      ;
        xor       eax, eax                                      ;
        xor       edx, edx                                      ;
        mov       DWORD PTR [esp+528], edx                      ;
        mov       ebx, eax                                      ;
        mov       DWORD PTR [esp+524], ecx                      ;
                                ; LOE ebx
$B9$4:                          ; Preds $B9$22 $B9$3
$LN126:

;;; 
;;; 	cptr_no = 0;
;;; 	cptr_large_no = 0;
;;; 	do
;;; 	{
;;; 		pc_entry[line_no++].pc = cptr_no;

        mov       edx, DWORD PTR [esp+524]                      ;859.3
        mov       WORD PTR ?pc_entry@@4PAUPC_ENTRY@@A[0+edx*2], bx ;859.3
$LN127:

;;; 		size = DAsm(line, cptr_no, &type, &target);

        lea       esi, DWORD PTR [esp+260]                      ;860.15
$LN128:
        lea       ebp, DWORD PTR [esp+520]                      ;860.30
$LN129:
        lea       ecx, DWORD PTR [esp+516]                      ;860.37
$LN130:
        add       edx, 1                                        ;859.12
        mov       DWORD PTR [esp+524], edx                      ;859.12
$LN131:
        push      ecx                                           ;860.37
        push      ebp                                           ;860.37
        push      ebx                                           ;860.37
        push      esi                                           ;860.37
$LN132:
        call      ?DAsm@@YAHPADGPAH1@Z                          ;860.10
                                ; LOE eax ebx
$B9$31:                         ; Preds $B9$4
        mov       ebp, eax                                      ;860.10
                                ; LOE ebx ebp
$B9$5:                          ; Preds $B9$31
$LN133:

;;; 		line[0]='\0';

        mov       BYTE PTR [esp+276], 0                         ;861.3
$LN134:

;;; 		sprintf(line2, "%04X ", cptr_no);

        lea       edx, DWORD PTR [esp+20]                       ;862.11
$LN135:
        push      ebx                                           ;862.27
        push      OFFSET FLAT: ??_C@_05A@?$CF04X?5?$AA@         ;862.27
        push      edx                                           ;862.27
$LN136:
        call      _sprintf                                      ;862.3
                                ; LOE ebx ebp
$B9$32:                         ; Preds $B9$5
        add       esp, 28                                       ;862.3
                                ; LOE ebx ebp
$B9$6:                          ; Preds $B9$32
$LN137:

;;; 		strcat(line, line2);

        lea       edi, DWORD PTR [esp+260]                      ;863.3
        lea       edx, DWORD PTR [esp+4]                        ;863.3
        mov       ecx, -1                                       ;863.3
        xor       eax, eax                                      ;863.3
        repnz scasb                                             ;863.3
        add       edi, -1                                       ;863.3
$L6:                                                            ;
        mov       al, BYTE PTR [edx]                            ;863.3
        add       edx, 1                                        ;863.3
        mov       BYTE PTR [edi], al                            ;863.3
        add       edi, 1                                        ;863.3
        test      al, al                                        ;863.3
        jne       $L6           ; Prob 50%                      ;863.3
                                ; LOE ebx ebp
$B9$7:                          ; Preds $B9$6
$LN138:

;;; 		for (z = 0; z < size; z++)

        test      ebp, ebp                                      ;864.3
        jle       $B9$26        ; Prob 2%                       ;864.3
                                ; LOE ebx ebp
$B9$8:                          ; Preds $B9$7
        mov       DWORD PTR [esp+532], ebp                      ;
        xor       eax, eax                                      ;
        mov       ebp, eax                                      ;
        
                                ; LOE ebx ebp
$B9$9:                          ; Preds $B9$12 $B9$8
$LN139:

;;; 		{
;;; 			sprintf(line2, "%02X ", machine->peek_fast((unsigned short)z+cptr_no));

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;866.37
$LN140:
        lea       edx, DWORD PTR [ebx+ebp]                      ;866.65
        movzx     esi, dx                                       ;866.65
        push      esi                                           ;866.65
$LN141:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;866.37
                                ; LOE eax ebx ebp
$B9$10:                         ; Preds $B9$9
$LN142:
        lea       edx, DWORD PTR [esp+4]                        ;866.12
$LN143:
        movzx     eax, al                                       ;866.37
        push      eax                                           ;866.37
        push      OFFSET FLAT: ??_C@_05A@?$CF02X?5?$AA@         ;866.37
        push      edx                                           ;866.37
$LN144:
        call      _sprintf                                      ;866.4
                                ; LOE ebx ebp
$B9$34:                         ; Preds $B9$10
        add       esp, 12                                       ;866.4
                                ; LOE ebx ebp
$B9$11:                         ; Preds $B9$34
$LN145:

;;; 			strcat(line, line2);

        lea       edi, DWORD PTR [esp+260]                      ;867.4
        lea       edx, DWORD PTR [esp+4]                        ;867.4
        mov       ecx, -1                                       ;867.4
        xor       eax, eax                                      ;867.4
        repnz scasb                                             ;867.4
        add       edi, -1                                       ;867.4
$L7:                                                            ;
        mov       al, BYTE PTR [edx]                            ;867.4
        add       edx, 1                                        ;867.4
        mov       BYTE PTR [edi], al                            ;867.4
        add       edi, 1                                        ;867.4
        test      al, al                                        ;867.4
        jne       $L7           ; Prob 50%                      ;867.4
                                ; LOE ebx ebp
$B9$12:                         ; Preds $B9$11
$LN146:
        mov       edx, DWORD PTR [esp+532]                      ;864.3
$LN147:
        add       ebp, 1                                        ;864.25
$LN148:
        cmp       ebp, edx                                      ;864.3
        jl        $B9$9         ; Prob 90%                      ;864.3
                                ; LOE ebx ebp
$B9$13:                         ; Preds $B9$12
        mov       eax, ebp                                      ;
$LN149:

;;; 		}
;;; 		for (;z < 4; z++)

        cmp       eax, 4                                        ;869.3
        jge       $B9$18        ; Prob 2%                       ;869.3
                                ; LOE eax ebx
$B9$14:                         ; Preds $B9$26 $B9$13
        mov       ebp, eax                                      ;
        
                                ; LOE ebx ebp
$B9$15:                         ; Preds $B9$16 $B9$14
$LN150:

;;; 		{
;;; 			strcat(line, "   ");

        lea       edi, DWORD PTR [esp+260]                      ;871.4
        mov       edx, OFFSET FLAT: ??_C@_03A@?5?5?5?$AA@       ;871.4
        mov       ecx, -1                                       ;871.4
        xor       eax, eax                                      ;871.4
        repnz scasb                                             ;871.4
        add       edi, -1                                       ;871.4
$L8:                                                            ;
        mov       al, BYTE PTR [edx]                            ;871.4
        add       edx, 1                                        ;871.4
        mov       BYTE PTR [edi], al                            ;871.4
        add       edi, 1                                        ;871.4
        test      al, al                                        ;871.4
        jne       $L8           ; Prob 50%                      ;871.4
                                ; LOE ebx ebp
$B9$16:                         ; Preds $B9$15
$LN151:
        add       ebp, 1                                        ;869.16
$LN152:
        cmp       ebp, 4                                        ;869.3
        jl        $B9$15        ; Prob 90%                      ;869.3
                                ; LOE ebx ebp
$B9$18:                         ; Preds $B9$16 $B9$13
$LN153:

;;; 		}
;;; 		size = DAsm(line2, cptr_no, &type, &target);

        lea       ebp, DWORD PTR [esp+4]                        ;873.15
$LN154:
        lea       ecx, DWORD PTR [esp+520]                      ;873.31
$LN155:
        lea       edx, DWORD PTR [esp+516]                      ;873.38
        push      edx                                           ;873.38
        push      ecx                                           ;873.38
        push      ebx                                           ;873.38
        push      ebp                                           ;873.38
$LN156:
        call      ?DAsm@@YAHPADGPAH1@Z                          ;873.10
                                ; LOE eax ebx
$B9$35:                         ; Preds $B9$18
        add       esp, 16                                       ;873.10
        mov       ebp, eax                                      ;873.10
                                ; LOE ebx ebp
$B9$19:                         ; Preds $B9$35
$LN157:

;;; 		strcat(line, line2);

        lea       edi, DWORD PTR [esp+260]                      ;874.3
        lea       edx, DWORD PTR [esp+4]                        ;874.3
        mov       ecx, -1                                       ;874.3
        xor       eax, eax                                      ;874.3
        repnz scasb                                             ;874.3
        add       edi, -1                                       ;874.3
$L9:                                                            ;
        mov       al, BYTE PTR [edx]                            ;874.3
        add       edx, 1                                        ;874.3
        mov       BYTE PTR [edi], al                            ;874.3
        add       edi, 1                                        ;874.3
        test      al, al                                        ;874.3
        jne       $L9           ; Prob 50%                      ;874.3
                                ; LOE ebx ebp
$B9$20:                         ; Preds $B9$19
$LN158:

;;; 		strcat(line, "\n");

        lea       edi, DWORD PTR [esp+260]                      ;875.3
        mov       edx, OFFSET FLAT: ??_C@_01A@?6?$AA@           ;875.3
        mov       ecx, -1                                       ;875.3
        xor       eax, eax                                      ;875.3
        repnz scasb                                             ;875.3
        add       edi, -1                                       ;875.3
$L10:                                                           ;
        mov       al, BYTE PTR [edx]                            ;875.3
        add       edx, 1                                        ;875.3
        mov       BYTE PTR [edi], al                            ;875.3
        add       edi, 1                                        ;875.3
        test      al, al                                        ;875.3
        jne       $L10          ; Prob 50%                      ;875.3
                                ; LOE ebx ebp
$B9$21:                         ; Preds $B9$20
$LN159:

;;; 		addline(line);

        lea       eax, DWORD PTR [esp+260]                      ;876.3
        call      ?addline@@YAXPAD@Z                            ;876.3
                                ; LOE ebx ebp
$B9$22:                         ; Preds $B9$21
$LN160:

;;; 		cptr_no += (unsigned short)size;
;;; 		cptr_large_no += (unsigned int)size;

        mov       edx, DWORD PTR [esp+528]                      ;878.3
$LN161:
        add       ebx, ebp                                      ;877.3
        movzx     ebx, bx                                       ;877.3
$LN162:
        add       edx, ebp                                      ;878.3
        mov       DWORD PTR [esp+528], edx                      ;878.3
$LN163:

;;; 	} while (cptr_large_no < 65536);

        cmp       edx, 65536                                    ;879.27
        jb        $B9$4         ; Prob 90%                      ;879.27
                                ; LOE ebx
$B9$23:                         ; Preds $B9$22
        mov       ecx, DWORD PTR [esp+524]                      ;
$LN164:

;;; 	pc_line_count = line_no;
;;; 
;;; 	SendDlgItemMessage(dis_dialog, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)text);

        push      DWORD PTR ?text@@4PADA                        ;882.73
$LN165:
        mov       DWORD PTR ?pc_line_count@@4HA, ecx            ;880.2
$LN166:
        push      0                                             ;882.73
        push      12                                            ;882.73
        push      1000                                          ;882.73
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;882.73
$LN167:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;882.2
                                ; LOE ebx ebp esi edi
$B9$24:                         ; Preds $B9$23
$LN168:

;;; 	free(text);

        push      DWORD PTR ?text@@4PADA                        ;883.12
$LN169:
        call      _free                                         ;883.2
                                ; LOE ebx ebp esi edi
$B9$25:                         ; Preds $B9$24
$LN170:

;;; }

        add       esp, 540                                      ;884.1
        pop       ebx                                           ;884.1
        pop       ebp                                           ;884.1
        pop       esi                                           ;884.1
        pop       edi                                           ;884.1
        ret                                                     ;884.1
                                ; LOE
$B9$26:                         ; Preds $B9$7                   ; Infreq
        xor       eax, eax                                      ;
        jmp       $B9$14        ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax ebx
$B9$27:                         ; Preds $B9$2                   ; Infreq
$LN171:
        push      852                                           ;852.2
        push      OFFSET FLAT: ??_C@_0O@A@?4?2statwin?4cpp?$AA@ ;852.2
        push      OFFSET FLAT: ??_C@_04A@text?$AA@              ;852.2
        call      __assert                                      ;852.2
                                ; LOE ebx ebp esi edi
$B9$37:                         ; Preds $B9$27                  ; Infreq
        add       esp, 12                                       ;852.2
        jmp       $B9$3         ; Prob 100%                     ;852.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?disassemble_plain@@YAXXZ ENDP
.LN?disassemble_plain@@YAXXZ:
;?disassemble_plain@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?disassemble_plain@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?addline@@YAXPAD@Z
; -- Begin  ?addline@@YAXPAD@Z
; mark_begin;
       ALIGN     4

?addline@@YAXPAD@Z	PROC NEAR PRIVATE
; parameter 1(line): eax
$B10$1:                         ; Preds $B10$0

;;; {

$LN172:
        push      edi                                           ;397.1
        push      esi                                           ;397.1
        push      ebp                                           ;397.1
        push      ebx                                           ;397.1
        push      esi                                           ;397.1
        mov       edi, eax                                      ;397.1
$LN173:

;;; 	size_t l = strlen(line);

        xor       eax, eax                                      ;398.13
        mov       dh, BYTE PTR [edi]                            ;398.13
        mov       ecx, edi                                      ;398.13
        test      dh, dh                                        ;398.13
        je        $L11          ; Prob 50%                      ;398.13
$L12:                                                           ;
        add       ecx, 1                                        ;398.13
        add       eax, 1                                        ;398.13
        mov       dl, BYTE PTR [ecx]                            ;398.13
        test      dl, dl                                        ;398.13
        jne       $L12          ; Prob 50%                      ;398.13
$L11:                                                           ;
                                ; LOE eax edi
$B10$13:                        ; Preds $B10$1
$LN174:

;;; 
;;; 	while (l + text_pos >= text_size)

        mov       esi, DWORD PTR ?text_pos@@4IA                 ;400.13
$LN175:
        mov       ebp, eax                                      ;398.13
$LN176:
        mov       eax, DWORD PTR ?text_size@@4IA                ;400.25
$LN177:
        add       ebp, esi                                      ;400.13
$LN178:
        cmp       eax, ebp                                      ;400.2
        ja        $B10$10       ; Prob 2%                       ;400.2
                                ; LOE eax ebp esi edi
$B10$2:                         ; Preds $B10$13
$LN179:

;;; 	{
;;; 		text_size *= 2;
;;; 		text = (char *)realloc(text, text_size);

        mov       ebx, DWORD PTR ?text@@4PADA                   ;403.42
        mov       DWORD PTR [esp], edi                          ;403.42
        mov       edi, eax                                      ;403.42
        
                                ; LOE ebx ebp esi edi
$B10$3:                         ; Preds $B10$5 $B10$2
$LN180:
        add       edi, edi                                      ;402.3
        mov       DWORD PTR ?text_size@@4IA, edi                ;402.3
        push      edi                                           ;402.3
        push      ebx                                           ;402.3
$LN181:
        call      _realloc                                      ;403.18
                                ; LOE eax ebp esi edi
$B10$14:                        ; Preds $B10$3
        add       esp, 8                                        ;403.18
        mov       ebx, eax                                      ;403.18
                                ; LOE ebx ebp esi edi
$B10$4:                         ; Preds $B10$14
$LN182:
        mov       DWORD PTR ?text@@4PADA, ebx                   ;403.3
$LN183:

;;; 		assert(text);

        test      ebx, ebx                                      ;404.3
        je        $B10$9        ; Prob 4%                       ;404.3
                                ; LOE ebx ebp esi edi
$B10$5:                         ; Preds $B10$15 $B10$4
$LN184:
        cmp       edi, ebp                                      ;400.2
        jbe       $B10$3        ; Prob 90%                      ;400.2
                                ; LOE ebx ebp esi edi
$B10$6:                         ; Preds $B10$5
        mov       edi, DWORD PTR [esp]                          ;
                                ; LOE ebx ebp esi edi
$B10$7:                         ; Preds $B10$6 $B10$10
$LN185:

;;; 	}
;;; 	strcpy(text+text_pos, line);

        add       esi, ebx                                      ;406.9
$L13:                                                           ;406.2
$LN186:
        mov       dl, BYTE PTR [edi]                            ;406.2
        add       edi, 1                                        ;406.2
        mov       BYTE PTR [esi], dl                            ;406.2
        add       esi, 1                                        ;406.2
        test      dl, dl                                        ;406.2
        jne       $L13          ; Prob 50%                      ;406.2
                                ; LOE ebx ebp
$B10$8:                         ; Preds $B10$7
$LN187:

;;; 	text_pos += l;
;;; 	text[text_pos]='\0';

        mov       BYTE PTR [ebx+ebp], 0                         ;408.2
$LN188:
        mov       DWORD PTR ?text_pos@@4IA, ebp                 ;407.2
$LN189:

;;; return;

        pop       ecx                                           ;409.1
        pop       ebx                                           ;409.1
        pop       ebp                                           ;409.1
        pop       esi                                           ;409.1
        pop       edi                                           ;409.1
        ret                                                     ;409.1
                                ; LOE
$B10$9:                         ; Preds $B10$4                  ; Infreq
$LN190:
        push      404                                           ;404.3
        push      OFFSET FLAT: ??_C@_0O@A@?4?2statwin?4cpp?$AA@ ;404.3
        push      OFFSET FLAT: ??_C@_04A@text?$AA@              ;404.3
        call      __assert                                      ;404.3
                                ; LOE ebx ebp esi edi
$B10$15:                        ; Preds $B10$9                  ; Infreq
        add       esp, 12                                       ;404.3
        jmp       $B10$5        ; Prob 100%                     ;404.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
$B10$10:                        ; Preds $B10$13                 ; Infreq
$LN191:
        mov       ebx, DWORD PTR ?text@@4PADA                   ;406.9
        jmp       $B10$7        ; Prob 100%                     ;406.9
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?addline@@YAXPAD@Z ENDP
.LN?addline@@YAXPAD@Z:
;?addline@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?addline@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?find_next_pc@@YAGXZ
; -- Begin  ?find_next_pc@@YAGXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?find_next_pc@@YAGXZ

?find_next_pc@@YAGXZ	PROC NEAR
$B11$1:                         ; Preds $B11$0

;;; {

$LN192:
        push      esi                                           ;890.1
        push      ebx                                           ;890.1
$LN193:

;;; 	unsigned short curr_pc;
;;; 	PC_ENTRY *pce = pc_entry;

        mov       ebx, OFFSET FLAT: ?pc_entry@@4PAUPC_ENTRY@@A  ;892.12
$LN194:

;;; 	int x;
;;; 
;;; 	curr_pc = get_regs()->pc;

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;895.12
                                ; LOE eax ebx ebp esi edi
$B11$2:                         ; Preds $B11$1
$LN195:

;;; 
;;; 	for (x = 0; x < pc_line_count; x++, pce++)

        mov       edx, DWORD PTR ?pc_line_count@@4HA            ;897.18
$LN196:
        movzx     ecx, WORD PTR [eax+10]                        ;895.12
$LN197:
        test      edx, edx                                      ;897.2
        jle       $B11$7        ; Prob 1%                       ;897.2
                                ; LOE edx ecx ebx ebp esi edi
$B11$3:                         ; Preds $B11$2
        xor       eax, eax                                      ;
        
                                ; LOE eax edx ecx ebx ebp edi
$B11$4:                         ; Preds $B11$5 $B11$3
$LN198:

;;; 	{
;;; 		if (pce->pc > curr_pc)

        movzx     esi, WORD PTR [ebx]                           ;899.7
$LN199:
        cmp       esi, ecx                                      ;899.3
        jg        $B11$8        ; Prob 4%                       ;899.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B11$5:                         ; Preds $B11$4
$LN200:
        add       ebx, 2                                        ;897.38
$LN201:
        add       eax, 1                                        ;897.33
$LN202:
        cmp       eax, edx                                      ;897.2
        jl        $B11$4        ; Prob 90%                      ;897.2
                                ; LOE eax edx ecx ebx ebp edi
$B11$7:                         ; Preds $B11$5 $B11$2
$LN203:

;;; 			return pce->pc;
;;; 	}
;;; return 0;

        xor       eax, eax                                      ;902.8
        pop       ebx                                           ;902.8
        pop       esi                                           ;902.8
        ret                                                     ;902.8
                                ; LOE
$B11$8:                         ; Preds $B11$4                  ; Infreq
        mov       eax, esi                                      ;
$LN204:
        pop       ebx                                           ;900.11
        pop       esi                                           ;900.11
        ret                                                     ;900.11
        ALIGN     4
                                ; LOE
; mark_end;
?find_next_pc@@YAGXZ ENDP
.LN?find_next_pc@@YAGXZ:
;?find_next_pc@@YAGXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?find_next_pc@@YAGXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z
; -- Begin  ?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z

?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z	PROC NEAR
; parameter 1(hInstance): 72 + esp
$B12$1:                         ; Preds $B12$0

;;; {

$LN205:
        push      ebp                                           ;909.1
        sub       esp, 64                                       ;909.1
$LN206:
        mov       ebp, DWORD PTR [esp+72]                       ;908.6
$LN207:

;;; 	WNDCLASSEX clas;
;;; 	DWORD ex_style, style;
;;; 	RECT rect;
;;; 
;;; 	clas.cbSize = sizeof(WNDCLASSEX);
;;; 	clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
;;; //	clas.lpfnWndProc = WindowProc;
;;; 	clas.cbClsExtra = 0;

        xor       eax, eax                                      ;917.2
$LN208:
        mov       DWORD PTR [esp], 48                           ;914.2
$LN209:
        mov       DWORD PTR [esp+12], eax                       ;917.2
$LN210:

;;; 	clas.cbWndExtra = 0;

        mov       DWORD PTR [esp+16], eax                       ;918.2
$LN211:
        mov       DWORD PTR [esp+4], 35                         ;915.2
$LN212:

;;; 	clas.hInstance = hInstance;

        mov       DWORD PTR [esp+20], ebp                       ;919.2
$LN213:

;;; 	clas.hIcon = NULL;
;;; 	clas.hCursor = NULL;
;;; //	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
;;; 	clas.lpszMenuName = NULL;
;;; //	clas.lpszClassName = specconv_class;
;;; 	clas.hIconSm = 0;
;;; //	RegisterClassEx(&clas);
;;; 
;;; 	clas.lpfnWndProc = CoverageWindowProc;

        mov       DWORD PTR [esp+8], OFFSET FLAT: ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z ;928.2
$LN214:
        mov       DWORD PTR [esp+24], eax                       ;920.2
$LN215:

;;; 	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);

        mov       DWORD PTR [esp+32], 6                         ;929.2
$LN216:
        mov       DWORD PTR [esp+28], eax                       ;921.2
$LN217:

;;; 	clas.lpszClassName = coverage_class;

        mov       DWORD PTR [esp+40], OFFSET FLAT: ?coverage_class@@4PADA ;930.2
$LN218:
        mov       DWORD PTR [esp+36], eax                       ;923.2
$LN219:
        mov       DWORD PTR [esp+44], eax                       ;925.2
$LN220:

;;; 	RegisterClassEx(&clas);

        lea       edx, DWORD PTR [esp]                          ;931.19
        push      edx                                           ;931.19
$LN221:
        call      DWORD PTR __imp__RegisterClassExA@4           ;931.2
                                ; LOE ebx ebp esi edi
$B12$2:                         ; Preds $B12$1
$LN222:

;;; 	ex_style = WS_EX_TOOLWINDOW|WS_EX_TOPMOST;
;;; 	style = WS_CAPTION|WS_VISIBLE;
;;; 	rect.top=rect.left=0;
;;; 	rect.right=256;
;;; 	rect.bottom=256;
;;; 	AdjustWindowRectEx(&rect, style , FALSE, ex_style);

        lea       ecx, DWORD PTR [esp+48]                       ;937.21
$LN223:
        xor       edx, edx                                      ;934.11
        mov       DWORD PTR [esp+48], edx                       ;934.11
$LN224:
        mov       DWORD PTR [esp+52], edx                       ;934.2
$LN225:
        mov       eax, 256                                      ;935.2
        mov       DWORD PTR [esp+56], eax                       ;935.2
$LN226:
        mov       DWORD PTR [esp+60], eax                       ;936.2
$LN227:
        push      136                                           ;932.2
        push      edx                                           ;932.2
        push      281018368                                     ;932.2
        push      ecx                                           ;932.2
$LN228:
        call      DWORD PTR __imp__AdjustWindowRectEx@16        ;937.2
                                ; LOE ebx ebp esi edi
$B12$3:                         ; Preds $B12$2
$LN229:

;;; 	coverage_window = CreateWindowEx(ex_style, coverage_class, "Coverage", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top,NULL, NULL, hInstance, 0);

        mov       ecx, DWORD PTR [esp+56]                       ;938.109
$LN230:
        sub       ecx, DWORD PTR [esp+48]                       ;938.122
$LN231:
        mov       edx, DWORD PTR [esp+60]                       ;938.133
$LN232:
        sub       edx, DWORD PTR [esp+52]                       ;938.147
$LN233:
        xor       eax, eax                                      ;938.20
$LN234:
        push      eax                                           ;938.179
        push      ebp                                           ;938.179
        push      eax                                           ;938.179
        push      eax                                           ;938.179
        push      edx                                           ;938.179
        push      ecx                                           ;938.179
        mov       eax, -2147483648                              ;938.179
        push      eax                                           ;938.179
        push      eax                                           ;938.179
        push      281018368                                     ;938.179
        push      OFFSET FLAT: ??_C@_08A@Coverage?$AA@          ;938.179
        push      OFFSET FLAT: ?coverage_class@@4PADA           ;938.179
        push      136                                           ;938.179
$LN235:
        call      DWORD PTR __imp__CreateWindowExA@48           ;938.20
                                ; LOE eax ebx ebp esi edi
$B12$4:                         ; Preds $B12$3
$LN236:
        mov       DWORD PTR ?coverage_window@@4PAUHWND__@@A, eax ;938.2
$LN237:

;;; 
;;; 	reg_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_REGISTERS, dis_window, (DLGPROC)RegDialogProc);

        push      0                                             ;940.15
        push      OFFSET FLAT: ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z ;940.15
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;940.15
        push      107                                           ;940.15
        push      ebp                                           ;940.15
        call      DWORD PTR __imp__CreateDialogParamA@20        ;940.15
                                ; LOE eax ebx ebp esi edi
$B12$5:                         ; Preds $B12$4
$LN238:
        mov       DWORD PTR ?reg_dialog@@4PAUHWND__@@A, eax     ;940.2
$LN239:

;;; 	mem_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_MEMORY, dis_window, (DLGPROC)MemDialogProc);

        push      0                                             ;941.15
        push      OFFSET FLAT: ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z ;941.15
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;941.15
        push      108                                           ;941.15
        push      ebp                                           ;941.15
        call      DWORD PTR __imp__CreateDialogParamA@20        ;941.15
                                ; LOE eax ebx ebp esi edi
$B12$6:                         ; Preds $B12$5
$LN240:
        mov       DWORD PTR ?mem_dialog@@4PAUHWND__@@A, eax     ;941.2
$LN241:

;;; 	stats_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STATS, dis_window, (DLGPROC)StatsDialogProc);

        push      0                                             ;942.17
        push      OFFSET FLAT: ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z ;942.17
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;942.17
        push      113                                           ;942.17
        push      ebp                                           ;942.17
        call      DWORD PTR __imp__CreateDialogParamA@20        ;942.17
                                ; LOE eax ebx ebp esi edi
$B12$7:                         ; Preds $B12$6
$LN242:
        mov       DWORD PTR ?stats_dialog@@4PAUHWND__@@A, eax   ;942.2
$LN243:

;;; 	pctrace_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_PCTRACE, dis_window, (DLGPROC)TraceDialogProc);

        push      0                                             ;943.19
        push      OFFSET FLAT: ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z ;943.19
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;943.19
        push      114                                           ;943.19
        push      ebp                                           ;943.19
        call      DWORD PTR __imp__CreateDialogParamA@20        ;943.19
                                ; LOE eax ebx ebp esi edi
$B12$8:                         ; Preds $B12$7
$LN244:
        mov       DWORD PTR ?pctrace_dialog@@4PAUHWND__@@A, eax ;943.2
$LN245:

;;; 
;;; 	stack_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_STACK, dis_window, (DLGPROC)StackDialogProc);

        push      0                                             ;945.17
        push      OFFSET FLAT: ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z ;945.17
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;945.17
        push      111                                           ;945.17
        push      ebp                                           ;945.17
        call      DWORD PTR __imp__CreateDialogParamA@20        ;945.17
                                ; LOE eax ebx ebp esi edi
$B12$9:                         ; Preds $B12$8
$LN246:
        mov       DWORD PTR ?stack_dialog@@4PAUHWND__@@A, eax   ;945.2
$LN247:

;;; 	fpu_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_FPSTACK, dis_window, (DLGPROC)FPStackDialogProc);

        push      0                                             ;946.15
        push      OFFSET FLAT: ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z ;946.15
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;946.15
        push      112                                           ;946.15
        push      ebp                                           ;946.15
        call      DWORD PTR __imp__CreateDialogParamA@20        ;946.15
                                ; LOE eax ebx esi edi
$B12$10:                        ; Preds $B12$9
$LN248:
        mov       DWORD PTR ?fpu_dialog@@4PAUHWND__@@A, eax     ;946.2
$LN249:

;;; }

        add       esp, 64                                       ;947.1
        pop       ebp                                           ;947.1
        ret                                                     ;947.1
        ALIGN     4
                                ; LOE
; mark_end;
?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z ENDP
.LN?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z:
;?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_mem_dialog@@YAXH@Z
; -- Begin  ?toggle_mem_dialog@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_mem_dialog@@YAXH@Z

?toggle_mem_dialog@@YAXH@Z	PROC NEAR
; parameter 1(show_mem): 4 + esp
$B13$1:                         ; Preds $B13$0

;;; void toggle_mem_dialog(int show_mem) {ShowWindow(mem_dialog, show_mem?SW_SHOW:SW_HIDE);}

$LN250:
$LN251:
        mov       eax, DWORD PTR [esp+4]                        ;1161.6
$LN252:
        test      eax, eax                                      ;1161.62
        je        $B13$3        ; Prob 50%                      ;1161.62
                                ; LOE ebx ebp esi edi
$B13$2:                         ; Preds $B13$1
        mov       eax, 5                                        ;1161.62
        jmp       $B13$4        ; Prob 100%                     ;1161.62
                                ; LOE eax ebx ebp esi edi
$B13$3:                         ; Preds $B13$1
        xor       eax, eax                                      ;1161.62
                                ; LOE eax ebx ebp esi edi
$B13$4:                         ; Preds $B13$2 $B13$3
$LN253:
        push      eax                                           ;1161.39
        push      DWORD PTR ?mem_dialog@@4PAUHWND__@@A          ;1161.39
        call      DWORD PTR __imp__ShowWindow@8                 ;1161.39
                                ; LOE ebx ebp esi edi
$B13$5:                         ; Preds $B13$4
$LN254:
        ret                                                     ;1161.88
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_mem_dialog@@YAXH@Z ENDP
.LN?toggle_mem_dialog@@YAXH@Z:
;?toggle_mem_dialog@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_mem_dialog@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_reg_dialog@@YAXH@Z
; -- Begin  ?toggle_reg_dialog@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_reg_dialog@@YAXH@Z

?toggle_reg_dialog@@YAXH@Z	PROC NEAR
; parameter 1(show_reg): 4 + esp
$B14$1:                         ; Preds $B14$0

;;; void toggle_reg_dialog(int show_reg) {ShowWindow(reg_dialog, show_reg?SW_SHOW:SW_HIDE);}

$LN255:
$LN256:
        mov       eax, DWORD PTR [esp+4]                        ;1162.6
$LN257:
        test      eax, eax                                      ;1162.62
        je        $B14$3        ; Prob 50%                      ;1162.62
                                ; LOE ebx ebp esi edi
$B14$2:                         ; Preds $B14$1
        mov       eax, 5                                        ;1162.62
        jmp       $B14$4        ; Prob 100%                     ;1162.62
                                ; LOE eax ebx ebp esi edi
$B14$3:                         ; Preds $B14$1
        xor       eax, eax                                      ;1162.62
                                ; LOE eax ebx ebp esi edi
$B14$4:                         ; Preds $B14$2 $B14$3
$LN258:
        push      eax                                           ;1162.39
        push      DWORD PTR ?reg_dialog@@4PAUHWND__@@A          ;1162.39
        call      DWORD PTR __imp__ShowWindow@8                 ;1162.39
                                ; LOE ebx ebp esi edi
$B14$5:                         ; Preds $B14$4
$LN259:
        ret                                                     ;1162.88
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_reg_dialog@@YAXH@Z ENDP
.LN?toggle_reg_dialog@@YAXH@Z:
;?toggle_reg_dialog@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_reg_dialog@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_stk_dialog@@YAXH@Z
; -- Begin  ?toggle_stk_dialog@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_stk_dialog@@YAXH@Z

?toggle_stk_dialog@@YAXH@Z	PROC NEAR
; parameter 1(show_stk): 4 + esp
$B15$1:                         ; Preds $B15$0

;;; void toggle_stk_dialog(int show_stk) {ShowWindow(stack_dialog, show_stk?SW_SHOW:SW_HIDE);}

$LN260:
$LN261:
        mov       eax, DWORD PTR [esp+4]                        ;1163.6
$LN262:
        test      eax, eax                                      ;1163.64
        je        $B15$3        ; Prob 50%                      ;1163.64
                                ; LOE ebx ebp esi edi
$B15$2:                         ; Preds $B15$1
        mov       eax, 5                                        ;1163.64
        jmp       $B15$4        ; Prob 100%                     ;1163.64
                                ; LOE eax ebx ebp esi edi
$B15$3:                         ; Preds $B15$1
        xor       eax, eax                                      ;1163.64
                                ; LOE eax ebx ebp esi edi
$B15$4:                         ; Preds $B15$2 $B15$3
$LN263:
        push      eax                                           ;1163.39
        push      DWORD PTR ?stack_dialog@@4PAUHWND__@@A        ;1163.39
        call      DWORD PTR __imp__ShowWindow@8                 ;1163.39
                                ; LOE ebx ebp esi edi
$B15$5:                         ; Preds $B15$4
$LN264:
        ret                                                     ;1163.90
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_stk_dialog@@YAXH@Z ENDP
.LN?toggle_stk_dialog@@YAXH@Z:
;?toggle_stk_dialog@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_stk_dialog@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_fpu_dialog@@YAXH@Z
; -- Begin  ?toggle_fpu_dialog@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_fpu_dialog@@YAXH@Z

?toggle_fpu_dialog@@YAXH@Z	PROC NEAR
; parameter 1(show_fpu): 4 + esp
$B16$1:                         ; Preds $B16$0

;;; void toggle_fpu_dialog(int show_fpu) {ShowWindow(fpu_dialog, show_fpu?SW_SHOW:SW_HIDE);}

$LN265:
$LN266:
        mov       eax, DWORD PTR [esp+4]                        ;1164.6
$LN267:
        test      eax, eax                                      ;1164.62
        je        $B16$3        ; Prob 50%                      ;1164.62
                                ; LOE ebx ebp esi edi
$B16$2:                         ; Preds $B16$1
        mov       eax, 5                                        ;1164.62
        jmp       $B16$4        ; Prob 100%                     ;1164.62
                                ; LOE eax ebx ebp esi edi
$B16$3:                         ; Preds $B16$1
        xor       eax, eax                                      ;1164.62
                                ; LOE eax ebx ebp esi edi
$B16$4:                         ; Preds $B16$2 $B16$3
$LN268:
        push      eax                                           ;1164.39
        push      DWORD PTR ?fpu_dialog@@4PAUHWND__@@A          ;1164.39
        call      DWORD PTR __imp__ShowWindow@8                 ;1164.39
                                ; LOE ebx ebp esi edi
$B16$5:                         ; Preds $B16$4
$LN269:
        ret                                                     ;1164.88
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_fpu_dialog@@YAXH@Z ENDP
.LN?toggle_fpu_dialog@@YAXH@Z:
;?toggle_fpu_dialog@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_fpu_dialog@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_cov_dialog@@YAXH@Z
; -- Begin  ?toggle_cov_dialog@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_cov_dialog@@YAXH@Z

?toggle_cov_dialog@@YAXH@Z	PROC NEAR
; parameter 1(show_cov): 8 + esp
$B17$1:                         ; Preds $B17$0

;;; {

$LN270:
        push      ebp                                           ;1166.1
$LN271:
        mov       ebp, DWORD PTR [esp+8]                        ;1165.6
$LN272:

;;; 	ShowWindow(coverage_window, show_cov?SW_SHOW:SW_HIDE);

        test      ebp, ebp                                      ;1167.30
        je        $B17$3        ; Prob 50%                      ;1167.30
                                ; LOE ebx ebp esi edi
$B17$2:                         ; Preds $B17$1
        mov       eax, 5                                        ;1167.30
        jmp       $B17$4        ; Prob 100%                     ;1167.30
                                ; LOE eax ebx ebp esi edi
$B17$3:                         ; Preds $B17$1
        xor       eax, eax                                      ;1167.30
                                ; LOE eax ebx ebp esi edi
$B17$4:                         ; Preds $B17$2 $B17$3
$LN273:
        push      eax                                           ;1167.2
        push      DWORD PTR ?coverage_window@@4PAUHWND__@@A     ;1167.2
        call      DWORD PTR __imp__ShowWindow@8                 ;1167.2
                                ; LOE ebx ebp esi edi
$B17$5:                         ; Preds $B17$4
$LN274:

;;; 	ShowWindow(stats_dialog, show_cov?SW_SHOW:SW_HIDE);

        test      ebp, ebp                                      ;1168.27
        je        $B17$7        ; Prob 50%                      ;1168.27
                                ; LOE ebx esi edi
$B17$6:                         ; Preds $B17$5
        mov       eax, 5                                        ;1168.27
        jmp       $B17$8        ; Prob 100%                     ;1168.27
                                ; LOE eax ebx esi edi
$B17$7:                         ; Preds $B17$5
        xor       eax, eax                                      ;1168.27
                                ; LOE eax ebx esi edi
$B17$8:                         ; Preds $B17$6 $B17$7
$LN275:
        push      eax                                           ;1168.2
        push      DWORD PTR ?stats_dialog@@4PAUHWND__@@A        ;1168.2
        call      DWORD PTR __imp__ShowWindow@8                 ;1168.2
                                ; LOE ebx esi edi
$B17$9:                         ; Preds $B17$8

;;; }

$LN276:
        pop       ebp                                           ;1169.1
        ret                                                     ;1169.1
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_cov_dialog@@YAXH@Z ENDP
.LN?toggle_cov_dialog@@YAXH@Z:
;?toggle_cov_dialog@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_cov_dialog@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_display@@YAXXZ
; -- Begin  ?update_display@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?update_display@@YAXXZ

?update_display@@YAXXZ	PROC NEAR
$B18$1:                         ; Preds $B18$0

;;; {

$LN277:
        push      ebp                                           ;1175.1
        push      ebx                                           ;1175.1
        sub       esp, 68                                       ;1175.1
$LN278:

;;; 	int x;
;;; 	int line;
;;; 	int charidx;
;;; 	int charidx2;
;;; 	CHARFORMAT charf;
;;; 	REG_PACK *regs;
;;; 
;;; 	regs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;1183.9
                                ; LOE eax esi edi
$B18$2:                         ; Preds $B18$1
$LN279:

;;; 
;;; 	charf.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;1185.2
$LN280:

;;; 	charf.dwMask = CFM_COLOR;
;;; 	charf.dwEffects = 0;

        xor       edx, edx                                      ;1187.2
        mov       DWORD PTR [esp+8], edx                        ;1187.2
$LN281:
        mov       DWORD PTR [esp+4], 1073741824                 ;1186.2
$LN282:

;;; 	charf.yHeight = 0;

        mov       DWORD PTR [esp+12], edx                       ;1188.2
$LN283:

;;; 	charf.yOffset = 0;
;;; 	charf.crTextColor = 0xffff00;

        mov       DWORD PTR [esp+20], 16776960                  ;1190.2
$LN284:
        mov       DWORD PTR [esp+16], edx                       ;1189.2
$LN285:

;;; 	charf.bCharSet = 0;

        mov       BYTE PTR [esp+24], dl                         ;1191.2
$LN286:

;;; 	charf.bPitchAndFamily = 0;

        mov       BYTE PTR [esp+25], dl                         ;1192.2
$LN287:

;;; 	charf.szFaceName[0] = '\0';

        mov       BYTE PTR [esp+26], dl                         ;1193.2
$LN288:

;;; 
;;; 	line = 0;
;;; 	for (x = 0; x < pc_line_count; x++)

        mov       edx, DWORD PTR ?pc_line_count@@4HA            ;1196.18
$LN289:
        test      edx, edx                                      ;1196.2
        jle       $B18$27       ; Prob 2%                       ;1196.2
                                ; LOE eax edx esi edi
$B18$3:                         ; Preds $B18$2
$LN290:

;;; 	{
;;; 		if (pc_entry[x].pc >= regs->pc)

        movzx     eax, WORD PTR [eax+10]                        ;1198.25
        xor       ebp, ebp                                      ;
        
                                ; LOE eax edx ebp esi edi
$B18$4:                         ; Preds $B18$5 $B18$3
$LN291:
        movzx     ecx, WORD PTR ?pc_entry@@4PAUPC_ENTRY@@A[0+ebp*2] ;1198.7
$LN292:
        cmp       ecx, eax                                      ;1198.3
        jge       $B18$7        ; Prob 10%                      ;1198.3
                                ; LOE eax edx ebp esi edi
$B18$5:                         ; Preds $B18$4
$LN293:
        add       ebp, 1                                        ;1196.33
$LN294:
        cmp       ebp, edx                                      ;1196.2
        jl        $B18$4        ; Prob 90%                      ;1196.2
                                ; LOE eax edx ebp esi edi
$B18$6:                         ; Preds $B18$5
        xor       ebp, ebp                                      ;
                                ; LOE ebp esi edi
$B18$7:                         ; Preds $B18$4 $B18$6 $B18$27
$LN295:

;;; 		{
;;; 			line = x;
;;; 			break;
;;; 		}
;;; 	}
;;; 
;;; 	update_registers();

        call      ?update_registers@@YAXXZ                      ;1205.2
                                ; LOE ebp esi edi
$B18$8:                         ; Preds $B18$7
$LN296:

;;; 	update_memory_window();

        call      ?update_memory_window@@YAXXZ                  ;1206.2
                                ; LOE ebp esi edi
$B18$9:                         ; Preds $B18$8
$LN297:

;;; 	update_stack_window();

        call      ?update_stack_window@@YAXXZ                   ;1207.2
                                ; LOE ebp esi edi
$B18$10:                        ; Preds $B18$9
$LN298:

;;; 	update_fp_stack_window();

        call      ?update_fp_stack_window@@YAXXZ                ;1208.2
                                ; LOE ebp esi edi
$B18$11:                        ; Preds $B18$10
$LN299:

;;; 
;;; 	//scroll text window
;;; 	charf.crTextColor = 0;
;;; 	last_range.cpMin = 0;
;;; 	last_range.cpMax = -1;

        mov       DWORD PTR ?last_range@@4U_charrange@@A+4, -1  ;1213.2
$LN300:
        xor       eax, eax                                      ;1211.2
        mov       DWORD PTR [esp+20], eax                       ;1211.2
$LN301:

;;; 	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&last_range);

        push      OFFSET FLAT: ?last_range@@4U_charrange@@A     ;1214.62
        push      eax                                           ;1214.62
$LN302:
        mov       DWORD PTR ?last_range@@4U_charrange@@A, eax   ;1212.2
$LN303:
        push      1079                                          ;1214.62
        push      1000                                          ;1214.62
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1214.62
$LN304:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1214.2
                                ; LOE ebp esi edi
$B18$12:                        ; Preds $B18$11
$LN305:

;;; 	SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);

        lea       eax, DWORD PTR [esp]                          ;1215.88
        push      eax                                           ;1215.88
        push      1                                             ;1215.88
        push      1092                                          ;1215.88
        push      1000                                          ;1215.88
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1215.88
$LN306:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1215.2
                                ; LOE ebp esi edi
$B18$13:                        ; Preds $B18$12
$LN307:

;;; 
;;; 	charidx = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line, 0);

        push      0                                             ;1217.81
        push      ebp                                           ;1217.81
        push      187                                           ;1217.81
        push      1000                                          ;1217.81
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1217.81
$LN308:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1217.17
                                ; LOE eax ebp esi edi
$B18$31:                        ; Preds $B18$13
        mov       ebx, eax                                      ;1217.17
                                ; LOE ebx ebp esi edi
$B18$14:                        ; Preds $B18$31
$LN309:

;;; 	charidx2 = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEINDEX, line+1, 0);

        push      0                                             ;1218.84
$LN310:
        add       ebp, 1                                        ;1218.81
$LN311:
        push      ebp                                           ;1218.84
        push      187                                           ;1218.84
        push      1000                                          ;1218.84
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1218.84
$LN312:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1218.18
                                ; LOE eax ebx esi edi
$B18$15:                        ; Preds $B18$14
$LN313:

;;; 	if (charidx >= 0)

        test      ebx, ebx                                      ;1219.2
        jl        $B18$23       ; Prob 16%                      ;1219.2
                                ; LOE eax ebx esi edi
$B18$16:                        ; Preds $B18$15
$LN314:

;;; 	{
;;; 		CHARRANGE range;
;;; 		range.cpMin = max(charidx,1);

        cmp       ebx, 1                                        ;1222.3
        jg        $B18$19       ; Prob 50%                      ;1222.3
                                ; LOE eax ebx esi edi
$B18$18:                        ; Preds $B18$16
        mov       ebx, 1                                        ;1222.3
                                ; LOE eax ebx esi edi
$B18$19:                        ; Preds $B18$16 $B18$18
$LN315:

;;; 		range.cpMax = charidx2-1;
;;; 		last_range = range;
;;; 
;;; 		charf.crTextColor = 0xffff00;

        mov       DWORD PTR [esp+20], 16776960                  ;1226.3
$LN316:
        mov       DWORD PTR [esp+60], ebx                       ;1222.3
$LN317:
        add       eax, -1                                       ;1223.26
$LN318:
        mov       DWORD PTR [esp+64], eax                       ;1223.3
$LN319:
        mov       DWORD PTR ?last_range@@4U_charrange@@A, ebx   ;1224.3
        mov       DWORD PTR ?last_range@@4U_charrange@@A+4, eax ;1224.3
$LN320:

;;; 		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_EXSETSEL, 0, (LPARAM)&range);

        lea       eax, DWORD PTR [esp+60]                       ;1227.72
        push      eax                                           ;1227.72
        push      0                                             ;1227.72
        push      1079                                          ;1227.72
        push      1000                                          ;1227.72
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1227.72
$LN321:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1227.3
                                ; LOE esi edi
$B18$20:                        ; Preds $B18$19
$LN322:

;;; 		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETCHARFORMAT, SCF_SELECTION, (LPARAM)&charf);

        lea       eax, DWORD PTR [esp]                          ;1228.89
        push      eax                                           ;1228.89
        push      1                                             ;1228.89
        push      1092                                          ;1228.89
        push      1000                                          ;1228.89
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1228.89
$LN323:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1228.3
                                ; LOE esi edi
$B18$21:                        ; Preds $B18$20
$LN324:

;;; 		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SCROLLCARET, 0, 0);

        xor       eax, eax                                      ;1229.3
$LN325:
        push      eax                                           ;1229.66
        push      eax                                           ;1229.66
        push      183                                           ;1229.66
        push      1000                                          ;1229.66
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1229.66
$LN326:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1229.3
                                ; LOE esi edi
$B18$22:                        ; Preds $B18$21
$LN327:

;;; 		SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_SETSEL, (WPARAM)-1, 0);

        push      0                                             ;1230.70
        push      -1                                            ;1230.70
        push      177                                           ;1230.70
        push      1000                                          ;1230.70
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;1230.70
$LN328:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1230.3
                                ; LOE esi edi
$B18$23:                        ; Preds $B18$22 $B18$15
$LN329:

;;; 	}
;;; 
;;; 	update_coverage_window();

        call      ?update_coverage_window@@YAXXZ                ;1233.2
                                ; LOE esi edi
$B18$24:                        ; Preds $B18$23
$LN330:

;;; 	update_pc_trace_window();

        call      ?update_pc_trace_window@@YAXXZ                ;1234.2
                                ; LOE esi edi
$B18$25:                        ; Preds $B18$24
$LN331:

;;; 	//update_screen();
;;; return;

        add       esp, 68                                       ;1236.1
        pop       ebx                                           ;1236.1
        pop       ebp                                           ;1236.1
        ret                                                     ;1236.1
                                ; LOE
$B18$27:                        ; Preds $B18$2                  ; Infreq
        xor       ebp, ebp                                      ;
        jmp       $B18$7        ; Prob 100%                     ;
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
?update_display@@YAXXZ ENDP
.LN?update_display@@YAXXZ:
;?update_display@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_display@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_registers@@YAXXZ
; -- Begin  ?update_registers@@YAXXZ
; mark_begin;
       ALIGN     4

?update_registers@@YAXXZ	PROC NEAR PRIVATE
$B19$1:                         ; Preds $B19$0

;;; {

$LN332:
        sub       esp, 100                                      ;953.1
$LN333:

;;; 	REG_PACK *regs;
;;; 	regs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;955.9
                                ; LOE eax ebx ebp esi edi
$B19$2:                         ; Preds $B19$1
$LN334:

;;; 
;;; 	//registers window
;;; 	sprintf(regs_text,  "BC = %04X BC' = %04X\x0d\x0a"
;;; 						"DE = %04X DE' = %04X\x0d\x0a"
;;; 						"HL = %04X HL' = %04X\x0d\x0a"
;;; 						"AF = %04X AF' = %04X\x0d\x0a"
;;; 						"IX = %04X  IY = %04X\x0d\x0a"
;;; 						"SP = %04X  PC = %04X\x0d\x0a"
;;; 						"I = %02X  R = %02X R7=%d\x0d\x0a"
;;; 						"S Z 5 H 3 V N C\x0d\x0a"
;;; 						"%d %d %d %d %d %d %d %d\x0d\x0a",
;;; 
;;; 						regs->w.bc, regs->exregs.bc,
;;; 						regs->w.de, regs->exregs.de,
;;; 						regs->w.hl, regs->exregs.hl,
;;; 						regs->w.af, regs->exregs.af,
;;; 						regs->ix[0].i, regs->ix[1].i,
;;; 						regs->sp, regs->pc,
;;; 						regs->i, regs->r, !!(regs->r7),
;;; 						!!(regs->b.f&FLAGS_SF),

        movzx     edx, BYTE PTR [eax]                           ;975.10
$LN335:
        movzx     ecx, WORD PTR [eax+2]                         ;968.7
$LN336:
        mov       DWORD PTR [esp], OFFSET FLAT: ?regs_text@@4PADA ;958.10
$LN337:
        mov       DWORD PTR [esp+4], OFFSET FLAT: ??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@ ;958.22
$LN338:
        mov       DWORD PTR [esp+8], ecx                        ;968.7
$LN339:
        movzx     ecx, WORD PTR [eax+26]                        ;968.19
        mov       DWORD PTR [esp+12], ecx                       ;968.19
$LN340:
        movzx     ecx, WORD PTR [eax+4]                         ;969.7
        mov       DWORD PTR [esp+16], ecx                       ;969.7
$LN341:
        movzx     ecx, WORD PTR [eax+28]                        ;969.19
        mov       DWORD PTR [esp+20], ecx                       ;969.19
$LN342:
        movzx     ecx, WORD PTR [eax+6]                         ;970.7
        mov       DWORD PTR [esp+24], ecx                       ;970.7
$LN343:
        movzx     ecx, WORD PTR [eax+30]                        ;970.19
        mov       DWORD PTR [esp+28], ecx                       ;970.19
$LN344:
        movzx     ecx, WORD PTR [eax]                           ;971.7
        mov       DWORD PTR [esp+32], ecx                       ;971.7
$LN345:
        movzx     ecx, WORD PTR [eax+24]                        ;971.19
        mov       DWORD PTR [esp+36], ecx                       ;971.19
$LN346:
        movzx     ecx, WORD PTR [eax+20]                        ;972.7
        mov       DWORD PTR [esp+40], ecx                       ;972.7
$LN347:
        movzx     ecx, WORD PTR [eax+22]                        ;972.22
        mov       DWORD PTR [esp+44], ecx                       ;972.22
$LN348:
        movzx     ecx, WORD PTR [eax+8]                         ;973.7
        mov       DWORD PTR [esp+48], ecx                       ;973.7
$LN349:
        movzx     ecx, WORD PTR [eax+10]                        ;973.17
        mov       DWORD PTR [esp+52], ecx                       ;973.17
$LN350:
        movzx     ecx, BYTE PTR [eax+12]                        ;974.7
        mov       DWORD PTR [esp+56], ecx                       ;974.7
$LN351:
        movzx     ecx, BYTE PTR [eax+13]                        ;974.16
$LN352:
        movzx     eax, BYTE PTR [eax+14]                        ;974.28
$LN353:
        mov       DWORD PTR [esp+60], ecx                       ;974.16
$LN354:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN355:
        mov       DWORD PTR [esp+64], ecx                       ;974.28
$LN356:
        mov       eax, edx                                      ;975.20
        and       eax, 128                                      ;975.20
$LN357:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN358:
        mov       DWORD PTR [esp+68], ecx                       ;975.20
$LN359:

;;; 						!!(regs->b.f&FLAGS_ZF),

        mov       eax, edx                                      ;976.20
        and       eax, 64                                       ;976.20
$LN360:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN361:
        mov       DWORD PTR [esp+72], ecx                       ;976.20
$LN362:

;;; 						!!(regs->b.f&FLAGS_YF),

        mov       eax, edx                                      ;977.20
        and       eax, 32                                       ;977.20
$LN363:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN364:
        mov       DWORD PTR [esp+76], ecx                       ;977.20
$LN365:

;;; 						!!(regs->b.f&FLAGS_HF),

        mov       eax, edx                                      ;978.20
        and       eax, 16                                       ;978.20
$LN366:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN367:
        mov       DWORD PTR [esp+80], ecx                       ;978.20
$LN368:

;;; 						!!(regs->b.f&FLAGS_XF),

        mov       eax, edx                                      ;979.20
        and       eax, 8                                        ;979.20
$LN369:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN370:
        mov       DWORD PTR [esp+84], ecx                       ;979.20
$LN371:

;;; 						!!(regs->b.f&FLAGS_PF),

        mov       eax, edx                                      ;980.20
        and       eax, 4                                        ;980.20
$LN372:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN373:
        mov       DWORD PTR [esp+88], ecx                       ;980.20
$LN374:

;;; 						!!(regs->b.f&FLAGS_NF),

        mov       eax, edx                                      ;981.20
        and       eax, 2                                        ;981.20
$LN375:

;;; 						!!(regs->b.f&FLAGS_CF)

        and       edx, 1                                        ;982.20
        mov       DWORD PTR [esp+96], edx                       ;982.20
$LN376:
        xor       ecx, ecx                                      ;958.2
        test      eax, eax                                      ;958.2
        setne     cl                                            ;958.2
$LN377:
        mov       DWORD PTR [esp+92], ecx                       ;981.20
$LN378:
        call      _sprintf                                      ;958.2
                                ; LOE ebx ebp esi edi
$B19$3:                         ; Preds $B19$2
$LN379:

;;; 						);
;;; 	SendDlgItemMessage(reg_dialog, IDC_REGISTERS, WM_SETTEXT, 0, (LPARAM)regs_text);

        push      OFFSET FLAT: ?regs_text@@4PADA                ;984.63
        push      0                                             ;984.63
        push      12                                            ;984.63
        push      1036                                          ;984.63
        push      DWORD PTR ?reg_dialog@@4PAUHWND__@@A          ;984.63
$LN380:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;984.2
                                ; LOE ebx ebp esi edi
$B19$4:                         ; Preds $B19$3
$LN381:

;;; }

        add       esp, 100                                      ;985.1
        ret                                                     ;985.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_registers@@YAXXZ ENDP
.LN?update_registers@@YAXXZ:
;?update_registers@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_registers@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_memory_window@@YAXXZ
; -- Begin  ?update_memory_window@@YAXXZ
; mark_begin;
       ALIGN     4

?update_memory_window@@YAXXZ	PROC NEAR PRIVATE
$B20$1:                         ; Preds $B20$0

;;; {

$LN382:
        push      edi                                           ;991.1
        push      esi                                           ;991.1
        push      ebp                                           ;991.1
        push      ebx                                           ;991.1
        push      esi                                           ;991.1
$LN383:

;;; 	unsigned short mem;
;;; 	char *out;
;;; 	int x, y;
;;; 
;;; 	//memory window
;;; 	mem = 0;
;;; 	out = mem_text;

        mov       ecx, OFFSET FLAT: ?mem_text@@4PADA            ;998.8
        xor       edx, edx                                      ;
        xor       eax, eax                                      ;
        mov       ebx, eax                                      ;
        mov       ebp, edx                                      ;
        mov       edi, ecx                                      ;
                                ; LOE ebx ebp edi
$B20$2:                         ; Preds $B20$20 $B20$1
$LN384:

;;; 	for (y = 0; y < 512; y++)
;;; 	{
;;; 		out += sprintf(out, "%04X ", mem);

        movzx     esi, bp                                       ;1001.32
        push      esi                                           ;1001.32
        push      OFFSET FLAT: ??_C@_05A@?$CF04X?5?$AA@         ;1001.32
        push      edi                                           ;1001.32
$LN385:
        call      _sprintf                                      ;1001.10
                                ; LOE eax ebx ebp edi
$B20$25:                        ; Preds $B20$2
        add       esp, 12                                       ;1001.10
        mov       esi, eax                                      ;1001.10
                                ; LOE ebx ebp esi edi
$B20$3:                         ; Preds $B20$25
$LN386:
        add       esi, edi                                      ;1001.3
$LN387:

;;; 		for (x = 0; x < 128; x++)

        xor       edi, edi                                      ;1002.8
        
                                ; LOE ebx ebp esi edi
$B20$4:                         ; Preds $B20$6 $B20$3
$LN388:

;;; 		{
;;; 			out += sprintf(out, "%02X ", machine->peek_fast(mem++));

        mov       ecx, ebp                                      ;1004.52
        push      ecx                                           ;1004.52
$LN389:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1004.42
$LN390:
        add       ebp, 1                                        ;1004.52
$LN391:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1004.42
                                ; LOE eax ebx ebp esi edi
$B20$5:                         ; Preds $B20$4
        movzx     eax, al                                       ;1004.42
        push      eax                                           ;1004.42
        push      OFFSET FLAT: ??_C@_05A@?$CF02X?5?$AA@         ;1004.42
        push      esi                                           ;1004.42
$LN392:
        call      _sprintf                                      ;1004.11
                                ; LOE eax ebx ebp esi edi
$B20$27:                        ; Preds $B20$5
        add       esp, 12                                       ;1004.11
                                ; LOE eax ebx ebp esi edi
$B20$6:                         ; Preds $B20$27
$LN393:
        add       esi, eax                                      ;1004.4
$LN394:
        add       edi, 1                                        ;1002.24
$LN395:
        cmp       edi, 128                                      ;1002.3
        jl        $B20$4        ; Prob 99%                      ;1002.3
                                ; LOE ebx ebp esi edi
$B20$7:                         ; Preds $B20$6
$LN396:

;;; 		}
;;; 		if ((y%16)==0)

        mov       ecx, ebx                                      ;1006.10
        and       ecx, 15                                       ;1006.10
$LN397:
        test      ecx, ecx                                      ;1006.3
        jne       $B20$19       ; Prob 78%                      ;1006.3
                                ; LOE ebx ebp esi
$B20$8:                         ; Preds $B20$7
$LN398:

;;; 		{
;;; 			out += sprintf(out, "\x0d\x0a");

        push      OFFSET FLAT: ??_C@_02A@?$AN?6?$AA@            ;1008.24
        push      esi                                           ;1008.24
$LN399:
        call      _sprintf                                      ;1008.11
                                ; LOE eax ebx ebp esi
$B20$9:                         ; Preds $B20$8
$LN400:

;;; 			out += sprintf(out, "     ");

        push      OFFSET FLAT: ??_C@_05A@?5?5?5?5?5?$AA@        ;1009.24
$LN401:
        add       esi, eax                                      ;1008.4
$LN402:
        push      esi                                           ;1009.24
$LN403:
        call      _sprintf                                      ;1009.11
                                ; LOE eax ebx ebp esi
$B20$29:                        ; Preds $B20$9
        add       esp, 16                                       ;1009.11
                                ; LOE eax ebx ebp esi
$B20$10:                        ; Preds $B20$29
$LN404:

;;; 			for (x = 0; x < 128; x++)
;;; 				out += sprintf(out, "%02X ", (mem+x)&0x7f);

        mov       DWORD PTR [esp], ebp                          ;1011.35
$LN405:
        add       esi, eax                                      ;1009.4
$LN406:
        xor       eax, eax                                      ;1010.9
$LN407:
        mov       edi, ebp                                      ;1011.35
        mov       ebp, eax                                      ;1011.35
        
                                ; LOE ebx ebp esi edi
$B20$11:                        ; Preds $B20$12 $B20$10
$LN408:
        mov       edx, edi                                      ;1011.42
        and       edx, 127                                      ;1011.42
        push      edx                                           ;1011.42
        push      OFFSET FLAT: ??_C@_05A@?$CF02X?5?$AA@         ;1011.42
        push      esi                                           ;1011.42
$LN409:
        call      _sprintf                                      ;1011.12
                                ; LOE eax ebx ebp esi edi
$B20$30:                        ; Preds $B20$11
        add       esp, 12                                       ;1011.12
                                ; LOE eax ebx ebp esi edi
$B20$12:                        ; Preds $B20$30
$LN410:
        add       esi, eax                                      ;1011.5
$LN411:
        add       edi, 1                                        ;1010.25
        add       ebp, 1                                        ;1010.25
$LN412:
        cmp       ebp, 128                                      ;1010.4
        jl        $B20$11       ; Prob 99%                      ;1010.4
                                ; LOE ebx ebp esi edi
$B20$13:                        ; Preds $B20$12
        mov       ebp, DWORD PTR [esp]                          ;
$LN413:

;;; 			out += sprintf(out, "\x0d\x0a");

        push      OFFSET FLAT: ??_C@_02A@?$AN?6?$AA@            ;1012.24
        push      esi                                           ;1012.24
$LN414:
        call      _sprintf                                      ;1012.11
                                ; LOE eax ebx ebp esi
$B20$14:                        ; Preds $B20$13
$LN415:

;;; 			out += sprintf(out, "     ");

        push      OFFSET FLAT: ??_C@_05A@?5?5?5?5?5?$AA@        ;1013.24
$LN416:
        add       esi, eax                                      ;1012.4
$LN417:
        push      esi                                           ;1013.24
$LN418:
        call      _sprintf                                      ;1013.11
                                ; LOE eax ebx ebp esi
$B20$32:                        ; Preds $B20$14
        add       esp, 16                                       ;1013.11
                                ; LOE eax ebx ebp esi
$B20$15:                        ; Preds $B20$32
$LN419:

;;; 			for (x = 0; x < 128; x++)

        mov       DWORD PTR [esp], ebp                          ;1014.9
$LN420:
        add       esi, eax                                      ;1013.4
$LN421:
        xor       eax, eax                                      ;1014.9
        mov       edi, ebp                                      ;1014.9
        mov       ebp, eax                                      ;1014.9
        
                                ; LOE ebx ebp esi edi
$B20$16:                        ; Preds $B20$17 $B20$15
$LN422:

;;; 				out += sprintf(out, "%02X ", (mem+x));

        push      edi                                           ;1015.39
        push      OFFSET FLAT: ??_C@_05A@?$CF02X?5?$AA@         ;1015.39
        push      esi                                           ;1015.39
$LN423:
        call      _sprintf                                      ;1015.12
                                ; LOE eax ebx ebp esi edi
$B20$33:                        ; Preds $B20$16
        add       esp, 12                                       ;1015.12
                                ; LOE eax ebx ebp esi edi
$B20$17:                        ; Preds $B20$33
$LN424:
        add       esi, eax                                      ;1015.5
$LN425:
        add       edi, 1                                        ;1014.25
        add       ebp, 1                                        ;1014.25
$LN426:
        cmp       ebp, 128                                      ;1014.4
        jl        $B20$16       ; Prob 99%                      ;1014.4
                                ; LOE ebx ebp esi edi
$B20$18:                        ; Preds $B20$17
        mov       ebp, DWORD PTR [esp]                          ;
                                ; LOE ebx ebp esi
$B20$19:                        ; Preds $B20$18 $B20$7
$LN427:

;;; 		}
;;; 		out += sprintf(out, "\x0d\x0a");

        push      OFFSET FLAT: ??_C@_02A@?$AN?6?$AA@            ;1017.23
        push      esi                                           ;1017.23
$LN428:
        call      _sprintf                                      ;1017.10
                                ; LOE eax ebx ebp esi
$B20$34:                        ; Preds $B20$19
        add       esp, 8                                        ;1017.10
        mov       edi, eax                                      ;1017.10
                                ; LOE ebx ebp esi edi
$B20$20:                        ; Preds $B20$34
$LN429:
        add       edi, esi                                      ;1017.3
$LN430:
        add       ebx, 1                                        ;999.23
$LN431:
        cmp       ebx, 512                                      ;999.2
        jl        $B20$2        ; Prob 99%                      ;999.2
                                ; LOE ebx ebp edi
$B20$21:                        ; Preds $B20$20
$LN432:

;;; 	}
;;; 	SendDlgItemMessage(mem_dialog, IDC_MEMORY, WM_SETTEXT, 0, (LPARAM)mem_text);

        push      OFFSET FLAT: ?mem_text@@4PADA                 ;1019.60
        push      0                                             ;1019.60
        push      12                                            ;1019.60
        push      1037                                          ;1019.60
        push      DWORD PTR ?mem_dialog@@4PAUHWND__@@A          ;1019.60
$LN433:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1019.2
                                ; LOE ebx ebp esi edi
$B20$22:                        ; Preds $B20$21
$LN434:

;;; }

        pop       ecx                                           ;1020.1
        pop       ebx                                           ;1020.1
        pop       ebp                                           ;1020.1
        pop       esi                                           ;1020.1
        pop       edi                                           ;1020.1
        ret                                                     ;1020.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_memory_window@@YAXXZ ENDP
.LN?update_memory_window@@YAXXZ:
;?update_memory_window@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_memory_window@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_stack_window@@YAXXZ
; -- Begin  ?update_stack_window@@YAXXZ
; mark_begin;
       ALIGN     4

?update_stack_window@@YAXXZ	PROC NEAR PRIVATE
$B21$1:                         ; Preds $B21$0

;;; {

$LN435:
        push      edi                                           ;1026.1
        push      esi                                           ;1026.1
        push      ebp                                           ;1026.1
        push      ebx                                           ;1026.1
$LN436:

;;; 	unsigned short mem;
;;; 	char *out;
;;; 	int y;
;;; 	REG_PACK *regs;
;;; 
;;; 	//stack window (last 16 stack entries)
;;; 	regs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;1033.9
                                ; LOE eax ebx ebp esi edi
$B21$11:                        ; Preds $B21$1
        mov       edx, eax                                      ;1033.9
                                ; LOE edx ebx ebp esi edi
$B21$2:                         ; Preds $B21$11
$LN437:

;;; 
;;; 	out = mem_text;
;;; 	mem = regs->sp;

        movzx     ecx, WORD PTR [edx+8]                         ;1036.8
$LN438:
        mov       eax, OFFSET FLAT: ?mem_text@@4PADA            ;1035.8
$LN439:

;;; 	for (y = 0; y < 16; y++)

        xor       edx, edx                                      ;1037.7
        mov       esi, eax                                      ;1037.7
        mov       ebx, edx                                      ;1037.7
        mov       ebp, ecx                                      ;1037.7
        
                                ; LOE ebx ebp esi
$B21$3:                         ; Preds $B21$6 $B21$2
$LN440:

;;; 	{
;;; 		out += sprintf(out, "%04X : %04X\x0d\x0a", mem, machine->peek_fast(mem)+256*machine->peek_fast(mem+1));

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1039.60
        push      ebp                                           ;1039.60
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1039.60
                                ; LOE eax ebx ebp esi
$B21$12:                        ; Preds $B21$3
        mov       edi, eax                                      ;1039.60
                                ; LOE ebx ebp esi edi
$B21$4:                         ; Preds $B21$12
$LN441:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1039.88
$LN442:
        lea       eax, DWORD PTR [ebp+1]                        ;1039.102
        movzx     eax, ax                                       ;1039.102
        push      eax                                           ;1039.102
$LN443:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1039.88
                                ; LOE eax ebx ebp esi edi
$B21$5:                         ; Preds $B21$4
$LN444:
        and       edi, 255                                      ;1039.60
$LN445:
        movzx     eax, al                                       ;1039.88
        shl       eax, 8                                        ;1039.88
        add       edi, eax                                      ;1039.88
        push      edi                                           ;1039.88
        push      ebp                                           ;1039.88
        push      OFFSET FLAT: ??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@ ;1039.88
        push      esi                                           ;1039.88
$LN446:
        call      _sprintf                                      ;1039.10
                                ; LOE eax ebx ebp esi
$B21$14:                        ; Preds $B21$5
        add       esp, 16                                       ;1039.10
                                ; LOE eax ebx ebp esi
$B21$6:                         ; Preds $B21$14
$LN447:
        add       esi, eax                                      ;1039.3
$LN448:

;;; 		mem += 2;

        add       ebp, 2                                        ;1040.3
        movzx     ebp, bp                                       ;1040.3
$LN449:
        add       ebx, 1                                        ;1037.22
$LN450:
        cmp       ebx, 16                                       ;1037.2
        jl        $B21$3        ; Prob 93%                      ;1037.2
                                ; LOE ebx ebp esi
$B21$7:                         ; Preds $B21$6
$LN451:

;;; 	}
;;; 	SendDlgItemMessage(stack_dialog, IDC_STACK, WM_SETTEXT, 0, (LPARAM)mem_text);

        push      OFFSET FLAT: ?mem_text@@4PADA                 ;1042.61
        push      0                                             ;1042.61
        push      12                                            ;1042.61
        push      1049                                          ;1042.61
        push      DWORD PTR ?stack_dialog@@4PAUHWND__@@A        ;1042.61
$LN452:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1042.2
                                ; LOE ebx ebp esi edi
$B21$8:                         ; Preds $B21$7

;;; }

$LN453:
        pop       ebx                                           ;1043.1
        pop       ebp                                           ;1043.1
        pop       esi                                           ;1043.1
        pop       edi                                           ;1043.1
        ret                                                     ;1043.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_stack_window@@YAXXZ ENDP
.LN?update_stack_window@@YAXXZ:
;?update_stack_window@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_stack_window@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_fp_stack_window@@YAXXZ
; -- Begin  ?update_fp_stack_window@@YAXXZ
; mark_begin;
       ALIGN     4

?update_fp_stack_window@@YAXXZ	PROC NEAR PRIVATE
$B22$1:                         ; Preds $B22$0

;;; {

$LN454:
        push      edi                                           ;1049.1
        push      esi                                           ;1049.1
        push      ebp                                           ;1049.1
        push      ebx                                           ;1049.1
        sub       esp, 12                                       ;1049.1
$LN455:

;;; 	unsigned short mem;
;;; 	char *out;
;;; 	int y;
;;; 
;;; 	//fp-stack window
;;; 	out = mem_text;
;;; 	mem = machine->peek_fast(23656)+256*machine->peek_fast(23657);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1056.17
$LN456:
        mov       esi, OFFSET FLAT: ?mem_text@@4PADA            ;1055.8
$LN457:
        push      23656                                         ;1056.27
$LN458:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1056.17
                                ; LOE eax ebp esi edi
$B22$15:                        ; Preds $B22$1
        mov       ebx, eax                                      ;1056.17
                                ; LOE ebx ebp esi edi
$B22$2:                         ; Preds $B22$15
$LN459:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1056.47
$LN460:
        push      23657                                         ;1056.57
$LN461:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1056.47
                                ; LOE eax ebx ebp esi edi
$B22$3:                         ; Preds $B22$2
$LN462:
        movzx     ebx, bl                                       ;1056.17
$LN463:
        shl       eax, 8                                        ;1056.47
        add       ebx, eax                                      ;1056.47
        movzx     ebx, bx                                       ;1056.47
$LN464:

;;; 	for (y = 0; y < 6; y++)

        xor       eax, eax                                      ;1057.7
        mov       DWORD PTR [esp], eax                          ;1057.7
        
                                ; LOE ebx esi
$B22$4:                         ; Preds $B22$10 $B22$3
$LN465:

;;; 	{
;;; 		//out += sprintf(out, "%04X : %02X %02X %02X %02X %02X\x0d\x0a", mem, machine->peek_fast(mem-1), machine->peek_fast(mem-2), machine->peek_fast(mem-3), machine->peek_fast(mem-4), machine->peek_fast(mem-5));
;;; 		//mem -= 5;
;;; 		out += sprintf(out, "%04X : %02X %02X %02X %02X %02X\x0d\x0a", mem, machine->peek_fast(mem), machine->peek_fast(mem+1), machine->peek_fast(mem+2), machine->peek_fast(mem+3), machine->peek_fast(mem+4));

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1061.80
        push      ebx                                           ;1061.80
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1061.80
                                ; LOE eax ebx esi
$B22$17:                        ; Preds $B22$4
        mov       DWORD PTR [esp+8], eax                        ;1061.80
                                ; LOE ebx esi
$B22$5:                         ; Preds $B22$17
$LN466:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1061.105
$LN467:
        lea       eax, DWORD PTR [ebx+1]                        ;1061.119
        movzx     edx, ax                                       ;1061.119
        push      edx                                           ;1061.119
$LN468:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1061.105
                                ; LOE eax ebx esi
$B22$18:                        ; Preds $B22$5
        mov       DWORD PTR [esp+4], eax                        ;1061.105
                                ; LOE ebx esi
$B22$6:                         ; Preds $B22$18
$LN469:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1061.132
$LN470:
        lea       eax, DWORD PTR [ebx+2]                        ;1061.146
        movzx     edx, ax                                       ;1061.146
        push      edx                                           ;1061.146
$LN471:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1061.132
                                ; LOE eax ebx esi
$B22$19:                        ; Preds $B22$6
        mov       edi, eax                                      ;1061.132
                                ; LOE ebx esi edi
$B22$7:                         ; Preds $B22$19
$LN472:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1061.159
$LN473:
        lea       edx, DWORD PTR [ebx+3]                        ;1061.173
        movzx     ebp, dx                                       ;1061.173
        push      ebp                                           ;1061.173
$LN474:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1061.159
                                ; LOE eax ebx esi edi
$B22$20:                        ; Preds $B22$7
        mov       ebp, eax                                      ;1061.159
                                ; LOE ebx ebp esi edi
$B22$8:                         ; Preds $B22$20
$LN475:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1061.186
$LN476:
        lea       edx, DWORD PTR [ebx+4]                        ;1061.200
        movzx     edx, dx                                       ;1061.200
        push      edx                                           ;1061.200
$LN477:
        call      ?peek_fast@MACHINE@@QAEEG@Z                   ;1061.186
                                ; LOE eax ebx ebp esi edi
$B22$9:                         ; Preds $B22$8
$LN478:
        mov       ecx, DWORD PTR [esp+8]                        ;1061.80
$LN479:
        mov       edx, DWORD PTR [esp+4]                        ;1061.105
$LN480:
        movzx     ecx, cl                                       ;1061.80
$LN481:
        movzx     edx, dl                                       ;1061.105
$LN482:
        and       edi, 255                                      ;1061.132
$LN483:
        and       ebp, 255                                      ;1061.159
$LN484:
        movzx     eax, al                                       ;1061.186
        push      eax                                           ;1061.186
        push      ebp                                           ;1061.186
        push      edi                                           ;1061.186
        push      edx                                           ;1061.186
        push      ecx                                           ;1061.186
        push      ebx                                           ;1061.186
        push      OFFSET FLAT: ??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@ ;1061.186
        push      esi                                           ;1061.186
$LN485:
        call      _sprintf                                      ;1061.10
                                ; LOE eax ebx esi
$B22$22:                        ; Preds $B22$9
        add       esp, 32                                       ;1061.10
                                ; LOE eax ebx esi
$B22$10:                        ; Preds $B22$22
$LN486:
        add       esi, eax                                      ;1061.3
$LN487:
        mov       eax, DWORD PTR [esp]                          ;1057.21
$LN488:

;;; 		mem += 5;

        add       ebx, 5                                        ;1062.3
        movzx     ebx, bx                                       ;1062.3
$LN489:
        add       eax, 1                                        ;1057.21
$LN490:
        cmp       eax, 6                                        ;1057.2
$LN491:
        mov       DWORD PTR [esp], eax                          ;1057.21
$LN492:
        jl        $B22$4        ; Prob 83%                      ;1057.2
                                ; LOE ebx esi
$B22$11:                        ; Preds $B22$10
$LN493:

;;; 	}
;;; 	SendDlgItemMessage(fpu_dialog, IDC_FPSTACK, WM_SETTEXT, 0, (LPARAM)mem_text);

        push      OFFSET FLAT: ?mem_text@@4PADA                 ;1064.61
        push      0                                             ;1064.61
        push      12                                            ;1064.61
        push      1050                                          ;1064.61
        push      DWORD PTR ?fpu_dialog@@4PAUHWND__@@A          ;1064.61
$LN494:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1064.2
                                ; LOE ebp edi
$B22$12:                        ; Preds $B22$11
$LN495:

;;; }

        add       esp, 12                                       ;1065.1
        pop       ebx                                           ;1065.1
        pop       ebp                                           ;1065.1
        pop       esi                                           ;1065.1
        pop       edi                                           ;1065.1
        ret                                                     ;1065.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_fp_stack_window@@YAXXZ ENDP
.LN?update_fp_stack_window@@YAXXZ:
;?update_fp_stack_window@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_fp_stack_window@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_coverage_window@@YAXXZ
; -- Begin  ?update_coverage_window@@YAXXZ
; mark_begin;
       ALIGN     4

?update_coverage_window@@YAXXZ	PROC NEAR PRIVATE
$B23$1:                         ; Preds $B23$0

;;; {

$LN496:
        push      edi                                           ;1071.1
        mov       eax, 262168                                   ;1071.1
        call      __chkstk                                      ;1071.1
$LN497:

;;; 	char *out;
;;; 	//coverage bitmap
;;; 
;;; 	static const BITMAPINFO coverage_bmi=
;;; 	{
;;; 		sizeof(BITMAPINFOHEADER),
;;; 		256,
;;; 		-256,
;;; 		1,
;;; 		32,
;;; 		BI_RGB,
;;; 		0,
;;; 		75,
;;; 		75,
;;; 		0,
;;; 		0,
;;; 	};
;;; 	//1 - code
;;; 	//2 - read
;;; 	//4 - wrote
;;; 	static const unsigned int cols[8]=
;;; 	{
;;; 		0xffffff,//0
;;; 		0x00ff00,//1
;;; 		0xff0000,//2
;;; 		0xffff00,//3
;;; 		0x0000ff,//4
;;; 		0x00ffff,//5
;;; 		0xff00ff,//6
;;; 		0x000000,//7
;;; 	};
;;; 
;;; 	int screen_out[65536];
;;; 	HDC hdc;
;;; 	int x, y;
;;; 	for (x = 0; x < 65536; x++)

        xor       eax, eax                                      ;1107.7
        
                                ; LOE eax ebx ebp esi
$B23$2:                         ; Preds $B23$2 $B23$1
$LN498:

;;; 	{
;;; 		screen_out[x] = cols[coverage[x]&7];

        mov       edx, DWORD PTR ?coverage@@3PAHA[0+eax*4]      ;1109.24
$LN499:
        and       edx, 7                                        ;1109.36
$LN500:
        mov       ecx, DWORD PTR cols$9541$0$17[0+edx*4]        ;1109.19
$LN501:
        mov       DWORD PTR [esp+eax*4], ecx                    ;1109.3
$LN502:
        add       eax, 1                                        ;1107.25
$LN503:
        cmp       eax, 65536                                    ;1107.2
        jl        $B23$2        ; Prob 99%                      ;1107.2
                                ; LOE eax ebx ebp esi
$B23$3:                         ; Preds $B23$2
$LN504:

;;; 	}
;;; 	hdc = GetDC(coverage_window);

        push      DWORD PTR ?coverage_window@@4PAUHWND__@@A     ;1111.14
$LN505:
        call      DWORD PTR __imp__GetDC@4                      ;1111.8
                                ; LOE eax ebx ebp esi
$B23$34:                        ; Preds $B23$3
        mov       edi, eax                                      ;1111.8
                                ; LOE ebx ebp esi edi
$B23$4:                         ; Preds $B23$34
$LN506:

;;; 	SetDIBitsToDevice(hdc, 0,0, 256,256, 0,0, 0,256, screen_out, &coverage_bmi, DIB_RGB_COLORS);

        lea       edx, DWORD PTR [esp]                          ;1112.51
$LN507:
        xor       eax, eax                                      ;1112.2
$LN508:
        push      eax                                           ;1112.78
$LN509:
        mov       ecx, 256                                      ;1112.2
$LN510:
        push      OFFSET FLAT: coverage_bmi$9541$0$17           ;1112.78
        push      edx                                           ;1112.78
        push      ecx                                           ;1112.78
        push      eax                                           ;1112.78
        push      eax                                           ;1112.78
        push      eax                                           ;1112.78
        push      ecx                                           ;1112.78
        push      ecx                                           ;1112.78
        push      eax                                           ;1112.78
        push      eax                                           ;1112.78
        push      edi                                           ;1112.78
$LN511:
        call      DWORD PTR __imp__SetDIBitsToDevice@48         ;1112.2
                                ; LOE ebx ebp esi edi
$B23$5:                         ; Preds $B23$4
$LN512:
        push      edi                                           ;1111.8
        push      DWORD PTR ?coverage_window@@4PAUHWND__@@A     ;1111.8
$LN513:

;;; 	ReleaseDC(coverage_window, hdc);

        call      DWORD PTR __imp__ReleaseDC@8                  ;1113.2
                                ; LOE ebx ebp esi
$B23$6:                         ; Preds $B23$5
$LN514:

;;; 
;;; 	//instruction stats
;;; 	out = mem_text;
;;; 	for (y = 0; y < 256; y++)

        mov       DWORD PTR [esp+262152], ebx                   ;1117.7
        mov       DWORD PTR [esp+262148], esi                   ;1117.7
        mov       DWORD PTR [esp+262144], ebp                   ;1117.7
$LN515:
        mov       edi, OFFSET FLAT: ?mem_text@@4PADA            ;1116.8
$LN516:
        xor       eax, eax                                      ;1117.7
        mov       ebx, eax                                      ;1117.7
                                ; LOE ebx edi
$B23$7:                         ; Preds $B23$29 $B23$6
$LN517:

;;; 	{
;;; 		for (x = 0; x < 7; x++)

        mov       DWORD PTR [esp+262156], ebx                   ;1119.8
        mov       ebp, -3                                       ;1119.8
        xor       edx, edx                                      ;1119.8
        xor       ecx, ecx                                      ;1119.8
        mov       DWORD PTR [esp+262164], ecx                   ;1119.8
        mov       DWORD PTR [esp+262160], edx                   ;1119.8
        
                                ; LOE ebp edi
$B23$8:                         ; Preds $B23$27 $B23$7
$LN518:

;;; 		{
;;; 			char *p;
;;; 			char *last;
;;; 
;;; 			last = out;
;;; 			//out += sprintf(out, "%-8.8s %4d ", mnemtab[x][y], code_stats[x][y]);
;;; 			out += sprintf(out, "%-*.*s %7d | ", 12,12, mnemtab[x][y], code_stats[x][y]);

        mov       edx, DWORD PTR [esp+262164]                   ;1126.48
        mov       esi, DWORD PTR ?mnemtab@@3PAPBQBDA[edx]       ;1126.48
$LN519:
        mov       edx, DWORD PTR [esp+262156]                   ;1126.63
        mov       ecx, DWORD PTR [esp+262160]                   ;1126.63
$LN520:
        mov       ebx, edi                                      ;1124.4
$LN521:
        mov       eax, 12                                       ;1126.11
$LN522:
        push      DWORD PTR ?code_stats@@3PAY0BAA@HA[ecx+edx*4] ;1126.63
        push      DWORD PTR [esi+edx*4]                         ;1126.63
        push      eax                                           ;1126.63
        push      eax                                           ;1126.63
        push      OFFSET FLAT: ??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@ ;1126.63
        push      edi                                           ;1126.63
$LN523:
        call      _sprintf                                      ;1126.11
                                ; LOE eax ebx ebp edi
$B23$9:                         ; Preds $B23$8
$LN524:

;;; 
;;; 			if (p=strstr(last, "*h")) *p = 'N', *(p+1)=' ';

        push      OFFSET FLAT: ??_C@_02A@?$CKh?$AA@             ;1128.23
        push      ebx                                           ;1128.23
$LN525:
        add       edi, eax                                      ;1126.4
$LN526:
        call      _strstr                                       ;1128.10
                                ; LOE eax ebx ebp edi
$B23$36:                        ; Preds $B23$9
        add       esp, 32                                       ;1128.10
$LN527:
        test      eax, eax                                      ;1128.4
        je        $B23$11       ; Prob 12%                      ;1128.4
                                ; LOE eax ebx ebp edi
$B23$10:                        ; Preds $B23$36
$LN528:
        mov       BYTE PTR [eax], 78                            ;1128.30
$LN529:
        mov       BYTE PTR [eax+1], 32                          ;1128.42
                                ; LOE ebx ebp edi
$B23$11:                        ; Preds $B23$36 $B23$10
$LN530:

;;; 			if (p=strstr(last, "#h")) *p = 'N', *(p+1)='N';

        push      OFFSET FLAT: ??_C@_02A@?$CDh?$AA@             ;1129.23
        push      ebx                                           ;1129.23
$LN531:
        call      _strstr                                       ;1129.10
                                ; LOE eax ebx ebp edi
$B23$37:                        ; Preds $B23$11
        add       esp, 8                                        ;1129.10
$LN532:
        test      eax, eax                                      ;1129.4
        je        $B23$13       ; Prob 12%                      ;1129.4
                                ; LOE eax ebx ebp edi
$B23$12:                        ; Preds $B23$37
$LN533:
        mov       edx, 78                                       ;1129.30
        mov       BYTE PTR [eax], dl                            ;1129.30
$LN534:
        mov       BYTE PTR [eax+1], dl                          ;1129.42
                                ; LOE ebx ebp edi
$B23$13:                        ; Preds $B23$37 $B23$12
$LN535:

;;; 			if (p=strstr(last, "i%")) *(p+1)=((x-3)&1)?'y':'x';

        push      OFFSET FLAT: ??_C@_02A@i?$CF?$AA@             ;1130.23
        push      ebx                                           ;1130.23
$LN536:
        call      _strstr                                       ;1130.10
                                ; LOE eax ebx ebp edi
$B23$38:                        ; Preds $B23$13
        add       esp, 8                                        ;1130.10
$LN537:
        test      eax, eax                                      ;1130.4
        je        $B23$18       ; Prob 12%                      ;1130.4
                                ; LOE eax ebx ebp edi
$B23$14:                        ; Preds $B23$38
$LN538:
        test      ebp, 1                                        ;1130.44
$LN539:
        je        $B23$16       ; Prob 60%                      ;1130.32
                                ; LOE eax ebx ebp edi
$B23$15:                        ; Preds $B23$14
        mov       edx, 121                                      ;1130.32
        jmp       $B23$17       ; Prob 100%                     ;1130.32
        ALIGN     4
                                ; LOE eax edx ebx ebp edi
$B23$16:                        ; Preds $B23$14
        mov       edx, 120                                      ;1130.32
                                ; LOE eax edx ebx ebp edi
$B23$17:                        ; Preds $B23$15 $B23$16
        mov       BYTE PTR [eax+1], dl                          ;1130.32
                                ; LOE ebx ebp edi
$B23$18:                        ; Preds $B23$38 $B23$17
$LN540:

;;; 			if (p=strstr(last, "i%")) *(p+1)=((x-3)&1)?'y':'x';//can be in twice

        push      OFFSET FLAT: ??_C@_02A@i?$CF?$AA@             ;1131.23
        push      ebx                                           ;1131.23
$LN541:
        call      _strstr                                       ;1131.10
                                ; LOE eax ebx ebp edi
$B23$39:                        ; Preds $B23$18
        add       esp, 8                                        ;1131.10
$LN542:
        test      eax, eax                                      ;1131.4
        je        $B23$23       ; Prob 12%                      ;1131.4
                                ; LOE eax ebx ebp edi
$B23$19:                        ; Preds $B23$39
$LN543:
        test      ebp, 1                                        ;1131.44
$LN544:
        je        $B23$21       ; Prob 60%                      ;1131.32
                                ; LOE eax ebx ebp edi
$B23$20:                        ; Preds $B23$19
        mov       edx, 121                                      ;1131.32
        jmp       $B23$22       ; Prob 100%                     ;1131.32
        ALIGN     4
                                ; LOE eax edx ebx ebp edi
$B23$21:                        ; Preds $B23$19
        mov       edx, 120                                      ;1131.32
                                ; LOE eax edx ebx ebp edi
$B23$22:                        ; Preds $B23$20 $B23$21
        mov       BYTE PTR [eax+1], dl                          ;1131.32
                                ; LOE ebx ebp edi
$B23$23:                        ; Preds $B23$39 $B23$22
$LN545:

;;; 			if (p=strstr(last, "@h")) *p = '+', *(p+1)='d';

        push      OFFSET FLAT: ??_C@_02A@?$EAh?$AA@             ;1132.23
        push      ebx                                           ;1132.23
$LN546:
        call      _strstr                                       ;1132.10
                                ; LOE eax ebx ebp edi
$B23$40:                        ; Preds $B23$23
        add       esp, 8                                        ;1132.10
$LN547:
        test      eax, eax                                      ;1132.4
        je        $B23$25       ; Prob 12%                      ;1132.4
                                ; LOE eax ebx ebp edi
$B23$24:                        ; Preds $B23$40
$LN548:
        mov       BYTE PTR [eax], 43                            ;1132.30
$LN549:
        mov       BYTE PTR [eax+1], 100                         ;1132.42
                                ; LOE ebx ebp edi
$B23$25:                        ; Preds $B23$40 $B23$24
$LN550:

;;; 			if (p=strstr(last, "^h")) *p = '+', *p='d', *(p+1)=')', *(p+2)=' ';

        push      OFFSET FLAT: ??_C@_02A@?$FOh?$AA@             ;1133.23
        push      ebx                                           ;1133.23
$LN551:
        call      _strstr                                       ;1133.10
                                ; LOE eax ebp edi
$B23$41:                        ; Preds $B23$25
        add       esp, 8                                        ;1133.10
$LN552:
        test      eax, eax                                      ;1133.4
        je        $B23$27       ; Prob 12%                      ;1133.4
                                ; LOE eax ebp edi
$B23$26:                        ; Preds $B23$41
$LN553:
        mov       BYTE PTR [eax], 100                           ;1133.40
$LN554:
        mov       BYTE PTR [eax+1], 41                          ;1133.50
$LN555:
        mov       BYTE PTR [eax+2], 32                          ;1133.62
                                ; LOE ebp edi
$B23$27:                        ; Preds $B23$41 $B23$26
$LN556:
        mov       eax, DWORD PTR [esp+262164]                   ;1119.22
        add       DWORD PTR [esp+262160], 1024                  ;1119.22
        add       ebp, 1                                        ;1119.22
        add       eax, 4                                        ;1119.22
        mov       DWORD PTR [esp+262164], eax                   ;1119.22
$LN557:
        cmp       eax, 28                                       ;1119.3
        jl        $B23$8        ; Prob 85%                      ;1119.3
                                ; LOE ebp edi
$B23$28:                        ; Preds $B23$27
        mov       ebx, DWORD PTR [esp+262156]                   ;
$LN558:

;;; 		}
;;; 		out -= 3;
;;; 		out += sprintf(out, "\x0d\x0a");

        push      OFFSET FLAT: ??_C@_02A@?$AN?6?$AA@            ;1136.23
$LN559:
        add       edi, -3                                       ;1135.3
$LN560:
        push      edi                                           ;1136.23
$LN561:
        call      _sprintf                                      ;1136.10
                                ; LOE eax ebx edi bl bh
$B23$42:                        ; Preds $B23$28
        add       esp, 8                                        ;1136.10
                                ; LOE eax ebx edi bl bh
$B23$29:                        ; Preds $B23$42
$LN562:
        add       edi, eax                                      ;1136.3
$LN563:
        add       ebx, 1                                        ;1117.23
$LN564:
        cmp       ebx, 256                                      ;1117.2
        jl        $B23$7        ; Prob 99%                      ;1117.2
                                ; LOE ebx edi
$B23$30:                        ; Preds $B23$29
        mov       ebx, DWORD PTR [esp+262152]                   ;
        mov       esi, DWORD PTR [esp+262148]                   ;
        mov       ebp, DWORD PTR [esp+262144]                   ;
$LN565:

;;; 	}
;;; 	SendDlgItemMessage(stats_dialog, IDC_STATS, WM_SETTEXT, 0, (LPARAM)mem_text);

        push      OFFSET FLAT: ?mem_text@@4PADA                 ;1138.61
        push      0                                             ;1138.61
        push      12                                            ;1138.61
        push      1055                                          ;1138.61
        push      DWORD PTR ?stats_dialog@@4PAUHWND__@@A        ;1138.61
$LN566:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1138.2
                                ; LOE ebx ebp esi bl bh
$B23$31:                        ; Preds $B23$30

;;; }

$LN567:
        add       esp, 262168                                   ;1139.1
        pop       edi                                           ;1139.1
        ret                                                     ;1139.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_coverage_window@@YAXXZ ENDP
.LN?update_coverage_window@@YAXXZ:
;?update_coverage_window@@YAXXZ	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
cols$9541$0$17	DD	16777215
	DD	65280
	DD	16711680
	DD	16776960
	DD	255
	DD	65535
	DD	16711935
	DD	0
coverage_bmi$9541$0$17	DD	40
	DD	256
	DD	-256
	DW	1
	DW	32
	DD	0
	DD	0
	DD	75
	DD	75
	DD	0
	DD	0
	DB	0
	DB	0
	DB	0
	DB	0
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_coverage_window@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_pc_trace_window@@YAXXZ
; -- Begin  ?update_pc_trace_window@@YAXXZ
; mark_begin;
       ALIGN     4

?update_pc_trace_window@@YAXXZ	PROC NEAR PRIVATE
$B24$1:                         ; Preds $B24$0

;;; {

$LN568:
        push      esi                                           ;1145.1
        push      ebx                                           ;1145.1
$LN569:

;;; 	char *out;
;;; 	int x;
;;; 
;;; 	//pc trace
;;; 	out = mem_text;

        mov       eax, OFFSET FLAT: ?mem_text@@4PADA            ;1150.8
$LN570:

;;; 	for (x = pc_track_pos-1; x >= 0; x--)

        mov       ecx, DWORD PTR ?pc_track_pos@@3HA             ;1151.11
$LN571:
        lea       edx, DWORD PTR [ecx-1]                        ;1151.24
$LN572:
        test      edx, edx                                      ;1151.2
        jl        $B24$6        ; Prob 2%                       ;1151.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B24$2:                         ; Preds $B24$1
        add       edx, edx                                      ;
        mov       esi, eax                                      ;
        mov       ebx, edx                                      ;
        
                                ; LOE ebx ebp esi edi
$B24$3:                         ; Preds $B24$4 $B24$2
$LN573:

;;; 		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);

        movzx     ecx, WORD PTR ?pc_track@@3PAGA[ebx]           ;1152.39
        push      ecx                                           ;1152.39
        push      OFFSET FLAT: ??_C@_06A@?$CF04X?$AN?6?$AA@     ;1152.39
        push      esi                                           ;1152.39
$LN574:
        call      _sprintf                                      ;1152.10
                                ; LOE eax ebx ebp esi edi
$B24$15:                        ; Preds $B24$3
        add       esp, 12                                       ;1152.10
                                ; LOE eax ebx ebp esi edi
$B24$4:                         ; Preds $B24$15
$LN575:
        add       esi, eax                                      ;1152.3
$LN576:
        add       ebx, -2                                       ;1151.35
$LN577:
        test      ebx, ebx                                      ;1151.2
        jge       $B24$3        ; Prob 90%                      ;1151.2
                                ; LOE ebx ebp esi edi
$B24$5:                         ; Preds $B24$4
$LN578:

;;; 	for (x = 511; x >= pc_track_pos; x--)

        mov       ecx, DWORD PTR ?pc_track_pos@@3HA             ;1153.21
        mov       eax, esi                                      ;
                                ; LOE eax ecx ebx ebp esi edi
$B24$6:                         ; Preds $B24$5 $B24$1
$LN579:
        cmp       ecx, 511                                      ;1153.2
        jg        $B24$11       ; Prob 2%                       ;1153.2
                                ; LOE eax ebx ebp esi edi
$B24$7:                         ; Preds $B24$6
        mov       edx, 511                                      ;
        mov       esi, eax                                      ;
        mov       ebx, edx                                      ;
        
                                ; LOE ebx ebp esi edi
$B24$8:                         ; Preds $B24$9 $B24$7
$LN580:

;;; 		out += sprintf(out, "%04X\x0d\x0a", pc_track[x]);

        movzx     ecx, WORD PTR ?pc_track@@3PAGA[0+ebx*2]       ;1154.39
        push      ecx                                           ;1154.39
        push      OFFSET FLAT: ??_C@_06A@?$CF04X?$AN?6?$AA@     ;1154.39
        push      esi                                           ;1154.39
$LN581:
        call      _sprintf                                      ;1154.10
                                ; LOE eax ebx ebp esi edi
$B24$16:                        ; Preds $B24$8
        add       esp, 12                                       ;1154.10
                                ; LOE eax ebx ebp esi edi
$B24$9:                         ; Preds $B24$16
$LN582:
        add       esi, eax                                      ;1154.3
$LN583:
        add       ebx, -1                                       ;1153.35
$LN584:
        cmp       ebx, DWORD PTR ?pc_track_pos@@3HA             ;1153.2
        jge       $B24$8        ; Prob 90%                      ;1153.2
                                ; LOE ebx ebp esi edi
$B24$11:                        ; Preds $B24$9 $B24$6
$LN585:

;;; 	SendDlgItemMessage(pctrace_dialog, IDC_PCTRACE, WM_SETTEXT, 0, (LPARAM)mem_text);

        push      OFFSET FLAT: ?mem_text@@4PADA                 ;1155.65
        push      0                                             ;1155.65
        push      12                                            ;1155.65
        push      1056                                          ;1155.65
        push      DWORD PTR ?pctrace_dialog@@4PAUHWND__@@A      ;1155.65
$LN586:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;1155.2
                                ; LOE ebx ebp esi edi
$B24$12:                        ; Preds $B24$11

;;; }

$LN587:
        pop       ebx                                           ;1156.1
        pop       esi                                           ;1156.1
        ret                                                     ;1156.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_pc_trace_window@@YAXXZ ENDP
.LN?update_pc_trace_window@@YAXXZ:
;?update_pc_trace_window@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_pc_trace_window@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z

?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 72 + esp
; parameter 2(uMsg): 76 + esp
; parameter 3(wParam): 80 + esp
; parameter 4(lParam): 84 + esp
$B25$1:                         ; Preds $B25$0

;;; {

$LN588:
        push      edi                                           ;229.1
        push      esi                                           ;229.1
        sub       esp, 60                                       ;229.1
$LN589:
        mov       eax, DWORD PTR [esp+76]                       ;223.18
$LN590:

;;; 
;;; 	lParam; wParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;233.2
        jne       $B25$5        ; Prob 50%                      ;233.2
                                ; LOE ebx ebp
$B25$2:                         ; Preds $B25$1
$LN591:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);

        mov       DWORD PTR [esp], 60                           ;239.4
$LN592:

;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");

        lea       esi, DWORD PTR [esp+26]                       ;247.4
$LN593:
        xor       eax, eax                                      ;241.4
$LN594:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;247.4
$LN595:
        mov       DWORD PTR [esp+4], -1476395008                ;240.4
$LN596:
        mov       DWORD PTR [esp+8], eax                        ;241.4
$LN597:
        mov       DWORD PTR [esp+16], eax                       ;243.4
$LN598:
        mov       DWORD PTR [esp+12], 160                       ;242.4
$LN599:
        mov       DWORD PTR [esp+20], eax                       ;244.4
$LN600:
        mov       BYTE PTR [esp+24], al                         ;245.4
$LN601:
        mov       BYTE PTR [esp+25], al                         ;246.4
$L14:                                                           ;247.4
$LN602:
        mov       dl, BYTE PTR [edi]                            ;247.4
        add       edi, 1                                        ;247.4
        mov       BYTE PTR [esi], dl                            ;247.4
        add       esi, 1                                        ;247.4
        test      dl, dl                                        ;247.4
        jne       $L14          ; Prob 50%                      ;247.4
                                ; LOE ebx ebp
$B25$3:                         ; Preds $B25$2
$LN603:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STATS, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);

        lea       eax, DWORD PTR [esp]                          ;249.87
        push      eax                                           ;249.87
        push      4                                             ;249.87
        push      1092                                          ;249.87
        push      1055                                          ;249.87
        mov       edx, DWORD PTR [esp+88]                       ;249.87
        push      edx                                           ;249.87
$LN604:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;249.4
                                ; LOE ebx ebp
$B25$4:                         ; Preds $B25$3
$LN605:

;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_STATS, WM_SETTEXT, 0, (LPARAM)"");

        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;251.58
        push      0                                             ;251.58
        push      12                                            ;251.58
        push      1055                                          ;251.58
        mov       eax, DWORD PTR [esp+88]                       ;251.58
        push      eax                                           ;251.58
$LN606:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;251.4
                                ; LOE ebx ebp
$B25$5:                         ; Preds $B25$4 $B25$1
$LN607:

;;; 			}
;;; 			return 0;

        xor       eax, eax                                      ;253.11
        add       esp, 60                                       ;253.11
        pop       esi                                           ;253.11
        pop       edi                                           ;253.11
        ret       16                                            ;253.11
        ALIGN     4
                                ; LOE
; mark_end;
?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?pc_entry@@4PAUPC_ENTRY@@A	DB ?	; pad
	ORG $+131070	; pad
	DB ?	; pad
	DB ?	; pad
	ORG $+510	; pad
	DB ?	; pad
?regs_text@@4PADA	DB ?	; pad
	ORG $+1022	; pad
	DB ?	; pad
?mem_text@@4PADA	DB ?	; pad
	ORG $+309998	; pad
	DB ?	; pad
?text@@4PADA	DD 1 DUP (?)	; pad
?text_pos@@4IA	DD 1 DUP (?)	; pad
?pc_line_count@@4HA	DD 1 DUP (?)	; pad
?coverage_window@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?reg_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?mem_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?stats_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?pctrace_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?stack_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?fpu_dialog@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?last_range@@4U_charrange@@A	DD 2 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?text_size@@4IA	DD	1024000
?coverage_class@@4PADA	DB	115
	DB	112
	DB	101
	DB	99
	DB	99
	DB	111
	DB	118
	DB	67
	DB	76
	DB	65
	DB	83
	DB	83
	DB	0
_DATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Courier?5New?$AA@
;??_C@_0M@A@Courier?5New?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@Courier?5New?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Courier?5New?$AA@
??_C@_0M@A@Courier?5New?$AA@	DB	67
	DB	111
	DB	117
	DB	114
	DB	105
	DB	101
	DB	114
	DB	32
	DB	78
	DB	101
	DB	119
	DB	0
;??_C@_0M@A@Courier?5New?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_00A@?$AA@
;??_C@_00A@?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_00A@?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_00A@?$AA@
??_C@_00A@?$AA@	DB	0
;??_C@_00A@?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@unfinished?5?3?9?$CI?$AA@
;??_C@_0P@A@unfinished?5?3?9?$CI?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@unfinished?5?3?9?$CI?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@unfinished?5?3?9?$CI?$AA@
??_C@_0P@A@unfinished?5?3?9?$CI?$AA@	DB	117
	DB	110
	DB	102
	DB	105
	DB	110
	DB	105
	DB	115
	DB	104
	DB	101
	DB	100
	DB	32
	DB	58
	DB	45
	DB	40
	DB	0
;??_C@_0P@A@unfinished?5?3?9?$CI?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Startup?5Registers?$AA@
;??_C@_0BC@A@Startup?5Registers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@Startup?5Registers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Startup?5Registers?$AA@
??_C@_0BC@A@Startup?5Registers?$AA@	DB	83
	DB	116
	DB	97
	DB	114
	DB	116
	DB	117
	DB	112
	DB	32
	DB	82
	DB	101
	DB	103
	DB	105
	DB	115
	DB	116
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_0BC@A@Startup?5Registers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@text?$AA@
;??_C@_04A@text?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@text?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@text?$AA@
??_C@_04A@text?$AA@	DB	116
	DB	101
	DB	120
	DB	116
	DB	0
;??_C@_04A@text?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2statwin?4cpp?$AA@
;??_C@_0O@A@?4?2statwin?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?4?2statwin?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2statwin?4cpp?$AA@
??_C@_0O@A@?4?2statwin?4cpp?$AA@	DB	46
	DB	92
	DB	115
	DB	116
	DB	97
	DB	116
	DB	119
	DB	105
	DB	110
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0O@A@?4?2statwin?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?$CF04X?5?$AA@
;??_C@_05A@?$CF04X?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?$CF04X?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?$CF04X?5?$AA@
??_C@_05A@?$CF04X?5?$AA@	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	0
;??_C@_05A@?$CF04X?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?$CF02X?5?$AA@
;??_C@_05A@?$CF02X?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?$CF02X?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?$CF02X?5?$AA@
??_C@_05A@?$CF02X?5?$AA@	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	0
;??_C@_05A@?$CF02X?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?5?5?5?$AA@
;??_C@_03A@?5?5?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?5?5?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?5?5?5?$AA@
??_C@_03A@?5?5?5?$AA@	DB	32
	DB	32
	DB	32
	DB	0
;??_C@_03A@?5?5?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?6?$AA@
;??_C@_01A@?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?6?$AA@
??_C@_01A@?6?$AA@	DB	10
	DB	0
;??_C@_01A@?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Coverage?$AA@
;??_C@_08A@Coverage?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@Coverage?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Coverage?$AA@
??_C@_08A@Coverage?$AA@	DB	67
	DB	111
	DB	118
	DB	101
	DB	114
	DB	97
	DB	103
	DB	101
	DB	0
;??_C@_08A@Coverage?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@
;??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@
??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@	DB	66
	DB	67
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	66
	DB	67
	DB	39
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	68
	DB	69
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	68
	DB	69
	DB	39
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	72
	DB	76
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	72
	DB	76
	DB	39
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	65
	DB	70
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	65
	DB	70
	DB	39
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	73
	DB	88
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	32
	DB	73
	DB	89
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	83
	DB	80
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	32
	DB	80
	DB	67
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	73
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	32
	DB	82
	DB	32
	DB	61
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	82
	DB	55
	DB	61
	DB	37
	DB	100
	DB	13
	DB	10
	DB	83
	DB	32
	DB	90
	DB	32
	DB	53
	DB	32
	DB	72
	DB	32
	DB	51
	DB	32
	DB	86
	DB	32
	DB	78
	DB	32
	DB	67
	DB	13
	DB	10
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	32
	DB	37
	DB	100
	DB	13
	DB	10
	DB	0
;??_C@_0MJ@A@BC?5?$DN?5?$CF04X?5BC?8?5?$DN?5?$CF04X?$AN?6DE?5?$DN?5?$CF04X?5DE?8?5?$DN?5?$CF04X?$AN?6HL?5?$DN?5?$CF04X?5HL?8?5?$DN?5?$CF04X?$AN?6AF?5?$DN?5?$CF04X?5AF?8?5?$DN?5?$CF04X?$AN?6IX?5?$DN?5?$CF04X?5?5IY?5?$DN?5?$CF04X?$AN?6SP?5?$DN?5?$CF04X?5?5PC?5?$DN?5?$CF04X?$AN?6I?5?$DN?5?$CF02X?5?5R?5?$DN?5?$CF02X?5R7?$DN?$CFd?$AN?6S?5Z?55?5H?53?5V?5N?5C?$AN?6?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?5?$CFd?$AN?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$AN?6?$AA@
;??_C@_02A@?$AN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$AN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$AN?6?$AA@
??_C@_02A@?$AN?6?$AA@	DB	13
	DB	10
	DB	0
;??_C@_02A@?$AN?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?5?5?5?5?5?$AA@
;??_C@_05A@?5?5?5?5?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?5?5?5?5?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?5?5?5?5?5?$AA@
??_C@_05A@?5?5?5?5?5?$AA@	DB	32
	DB	32
	DB	32
	DB	32
	DB	32
	DB	0
;??_C@_05A@?5?5?5?5?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@
;??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@
??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	58
	DB	32
	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	0
;??_C@_0O@A@?$CF04X?5?3?5?$CF04X?$AN?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@
;??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@
??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@	DB	37
	DB	48
	DB	52
	DB	88
	DB	32
	DB	58
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	13
	DB	10
	DB	0
;??_C@_0CC@A@?$CF04X?5?3?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?5?$CF02X?$AN?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@
;??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@
??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@	DB	37
	DB	45
	DB	42
	DB	46
	DB	42
	DB	115
	DB	32
	DB	37
	DB	55
	DB	100
	DB	32
	DB	124
	DB	32
	DB	0
;??_C@_0O@A@?$CF?9?$CK?4?$CKs?5?$CF7d?5?$HM?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CKh?$AA@
;??_C@_02A@?$CKh?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$CKh?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CKh?$AA@
??_C@_02A@?$CKh?$AA@	DB	42
	DB	104
	DB	0
;??_C@_02A@?$CKh?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CDh?$AA@
;??_C@_02A@?$CDh?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$CDh?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CDh?$AA@
??_C@_02A@?$CDh?$AA@	DB	35
	DB	104
	DB	0
;??_C@_02A@?$CDh?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@i?$CF?$AA@
;??_C@_02A@i?$CF?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@i?$CF?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@i?$CF?$AA@
??_C@_02A@i?$CF?$AA@	DB	105
	DB	37
	DB	0
;??_C@_02A@i?$CF?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$EAh?$AA@
;??_C@_02A@?$EAh?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$EAh?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$EAh?$AA@
??_C@_02A@?$EAh?$AA@	DB	64
	DB	104
	DB	0
;??_C@_02A@?$EAh?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$FOh?$AA@
;??_C@_02A@?$FOh?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$FOh?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$FOh?$AA@
??_C@_02A@?$FOh?$AA@	DB	94
	DB	104
	DB	0
;??_C@_02A@?$FOh?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?$CF04X?$AN?6?$AA@
;??_C@_06A@?$CF04X?$AN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@?$CF04X?$AN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?$CF04X?$AN?6?$AA@
??_C@_06A@?$CF04X?$AN?6?$AA@	DB	37
	DB	48
	DB	52
	DB	88
	DB	13
	DB	10
	DB	0
;??_C@_06A@?$CF04X?$AN?6?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__SetDIBitsToDevice@48:BYTE
EXTRN	__imp__DefWindowProcA@16:BYTE
EXTRN	__imp__RegisterClassExA@4:BYTE
EXTRN	__imp__CreateWindowExA@48:BYTE
EXTRN	__imp__ShowWindow@8:BYTE
EXTRN	__imp__CreateDialogParamA@20:BYTE
EXTRN	__imp__SendDlgItemMessageA@20:BYTE
EXTRN	__imp__GetDC@4:BYTE
EXTRN	__imp__ReleaseDC@8:BYTE
EXTRN	__imp__AdjustWindowRectEx@16:BYTE
EXTRN	__imp__MessageBoxA@16:BYTE
EXTRN	?dis_dialog@@3PAUHWND__@@A:BYTE
EXTRN	?dis_window@@3PAUHWND__@@A:BYTE
EXTRN	?code_stats@@3PAY0BAA@HA:BYTE
EXTRN	?coverage@@3PAHA:BYTE
EXTRN	?mnemtab@@3PAPBQBDA:BYTE
EXTRN	?pc_track@@3PAGA:BYTE
EXTRN	?pc_track_pos@@3HA:BYTE
EXTRN	?machine@@3PAVMACHINE@@A:BYTE
_DATA	ENDS
EXTRN	?peek_fast@MACHINE@@QAEEG@Z:PROC
; mark_proc_addr_taken ?FPStackDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?StackDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?TraceDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?StatsDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?MemDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?RegDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?CoverageWindowProc@@YGJPAUHWND__@@IIJ@Z;
EXTRN	?DAsm@@YAHPADGPAH1@Z:PROC
EXTRN	?get_regs@@YAPAUREG_PACK@@XZ:PROC
EXTRN	__assert:PROC
EXTRN	_sprintf:PROC
EXTRN	_realloc:PROC
EXTRN	_malloc:PROC
EXTRN	_free:PROC
EXTRN	_strstr:PROC
EXTRN	__chkstk:PROC
	END
