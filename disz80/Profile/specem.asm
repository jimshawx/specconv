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
;	COMDAT _WinMain@16
; -- Begin  _WinMain@16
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
	PUBLIC _WinMain@16

_WinMain@16	PROC NEAR
; parameter 1(hInstance): 8 + ebp
; parameter 2(hPrevInstance): 12 + ebp
; parameter 3(lpCmdLine): 16 + ebp
; parameter 4(nCmdShow): 20 + ebp
$B1$1:                          ; Preds $B1$0
$LN1:

;;; {

        push      ebp                                           ;745.1
        mov       ebp, esp                                      ;745.1
        sub       esp, 3                                        ;745.1
        and       esp, -8                                       ;745.1
        add       esp, 4                                        ;745.1
        push      edi                                           ;745.1
        push      esi                                           ;745.1
        push      ebx                                           ;745.1
        sub       esp, 116                                      ;745.1
$LN2:
        mov       edi, DWORD PTR [ebp+8]                        ;744.14
$LN3:
        push      3                                             ;745.1
        call      ___intel_new_proc_init                        ;745.1
                                ; LOE edi
$B1$63:                         ; Preds $B1$1
        pop       ecx                                           ;745.1
$LN4:

;;; 
;;; 	WNDCLASSEX clas;
;;; 	MSG msg;
;;; 	int style, ex_style;
;;; 	RECT rect;
;;; 	HINSTANCE rich_lib;
;;; 
;;; 	lpCmdLine;
;;; 	hPrevInstance;
;;; 
;;; 	CoInitializeEx(NULL, COINIT_MULTITHREADED);

        xor       eax, eax                                      ;756.2
$LN5:
        push      eax                                           ;756.23
        push      eax                                           ;756.23
$LN6:
        call      DWORD PTR __imp__CoInitializeEx@8             ;756.2
                                ; LOE edi
$B1$2:                          ; Preds $B1$63
$LN7:

;;; 	InitCommonControls();

        call      DWORD PTR __imp__InitCommonControls@0         ;757.2
                                ; LOE edi
$B1$3:                          ; Preds $B1$2
$LN8:

;;;     rich_lib = LoadLibrary("RICHED32.DLL");

        push      OFFSET FLAT: ??_C@_0N@A@RICHED32?4DLL?$AA@    ;758.28
$LN9:
        call      DWORD PTR __imp__LoadLibraryA@4               ;758.16
                                ; LOE eax edi
$B1$64:                         ; Preds $B1$3
        mov       DWORD PTR [esp+84], eax                       ;758.16
                                ; LOE edi
$B1$4:                          ; Preds $B1$64
$LN10:

;;; 
;;; 	GetCurrentDirectory(_MAX_PATH, working_directory);

        push      OFFSET FLAT: ?working_directory@@4PADA        ;760.33
        push      260                                           ;760.33
$LN11:
        call      DWORD PTR __imp__GetCurrentDirectoryA@8       ;760.2
                                ; LOE edi
$B1$5:                          ; Preds $B1$4
$LN12:

;;; 
;;; 	dis_instance = hInstance;
;;; 
;;; 	//main class
;;; 	clas.cbSize = sizeof(WNDCLASSEX);

        mov       DWORD PTR [esp], 48                           ;765.2
$LN13:
        mov       DWORD PTR ?dis_instance@@3PAUHINSTANCE__@@A, edi ;762.2
$LN14:

;;; 	clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
;;; 	clas.lpfnWndProc = WindowProc;
;;; 	clas.cbClsExtra = 0;

        xor       eax, eax                                      ;768.2
$LN15:
        mov       DWORD PTR [esp+4], 35                         ;766.2
$LN16:
        mov       DWORD PTR [esp+12], eax                       ;768.2
$LN17:

;;; 	clas.cbWndExtra = 0;

        mov       DWORD PTR [esp+16], eax                       ;769.2
$LN18:
        mov       DWORD PTR [esp+8], OFFSET FLAT: ?WindowProc@@YGJPAUHWND__@@IIJ@Z ;767.2
$LN19:

;;; 	clas.hInstance = hInstance;

        mov       DWORD PTR [esp+20], edi                       ;770.2
$LN20:

;;; 	clas.hIcon = NULL;
;;; 	clas.hCursor = NULL;
;;; 	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);

        mov       DWORD PTR [esp+32], 6                         ;773.2
$LN21:
        mov       DWORD PTR [esp+24], eax                       ;771.2
$LN22:

;;; 	clas.lpszMenuName = NULL;
;;; 	clas.lpszClassName = specconv_class;

        mov       DWORD PTR [esp+40], OFFSET FLAT: ?specconv_class@@4PADA ;775.2
$LN23:
        mov       DWORD PTR [esp+28], eax                       ;772.2
$LN24:
        mov       DWORD PTR [esp+36], eax                       ;774.2
$LN25:

;;; 	clas.hIconSm = 0;

        mov       DWORD PTR [esp+44], eax                       ;776.2
$LN26:

;;; 	RegisterClassEx(&clas);

        lea       edx, DWORD PTR [esp]                          ;777.19
        push      edx                                           ;777.19
$LN27:
        call      DWORD PTR __imp__RegisterClassExA@4           ;777.2
                                ; LOE edi
$B1$6:                          ; Preds $B1$5
$LN28:

;;; 
;;; 	hourglass = LoadCursor(NULL, IDC_WAIT);

        push      32514                                         ;779.31
        push      0                                             ;779.31
$LN29:
        call      DWORD PTR __imp__LoadCursorA@8                ;779.14
                                ; LOE eax edi
$B1$7:                          ; Preds $B1$6
$LN30:
        mov       DWORD PTR ?hourglass@@4PAUHICON__@@A, eax     ;779.2
$LN31:

;;; 
;;; 	//main window
;;; 	ex_style=0;
;;; 	style = WS_CAPTION|WS_SYSMENU|WS_MINIMIZEBOX|WS_VISIBLE;
;;; 	dis_window = CreateWindowEx(ex_style, specconv_class, "Speccy Decompiler", style, 50,50, CW_USEDEFAULT, CW_USEDEFAULT, NULL, NULL, hInstance, 0);

        xor       ecx, ecx                                      ;784.15
$LN32:
        push      ecx                                           ;784.144
$LN33:
        mov       edx, 50                                       ;784.15
$LN34:
        push      edi                                           ;784.144
        push      ecx                                           ;784.144
$LN35:
        mov       eax, -2147483648                              ;784.15
$LN36:
        push      ecx                                           ;784.144
        push      eax                                           ;784.144
        push      eax                                           ;784.144
        push      edx                                           ;784.144
        push      edx                                           ;784.144
        push      281673728                                     ;784.144
        push      OFFSET FLAT: ??_C@_0BC@A@Speccy?5Decompiler?$AA@ ;784.144
        push      OFFSET FLAT: ?specconv_class@@4PADA           ;784.144
        push      ecx                                           ;784.144
$LN37:
        call      DWORD PTR __imp__CreateWindowExA@48           ;784.15
                                ; LOE eax edi
$B1$8:                          ; Preds $B1$7
$LN38:
        mov       DWORD PTR ?dis_window@@3PAUHWND__@@A, eax     ;784.2
$LN39:

;;; 	main_menu = LoadMenu(hInstance, (LPCTSTR)IDR_MENU1);

        push      101                                           ;785.34
        push      edi                                           ;785.34
$LN40:
        call      DWORD PTR __imp__LoadMenuA@8                  ;785.14
                                ; LOE eax edi
$B1$9:                          ; Preds $B1$8
$LN41:
        mov       DWORD PTR ?main_menu@@4PAUHMENU__@@A, eax     ;785.2
$LN42:

;;; 	SetMenu(dis_window, main_menu);

        push      eax                                           ;786.22
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;786.22
$LN43:
        call      DWORD PTR __imp__SetMenu@8                    ;786.2
                                ; LOE edi
$B1$10:                         ; Preds $B1$9
$LN44:

;;; 
;;; 	//dis dialog
;;; 	dis_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_DISDIALOG, dis_window, (DLGPROC)DialogProc);

        push      0                                             ;789.15
        push      OFFSET FLAT: ?DialogProc@@YGJPAUHWND__@@IIJ@Z ;789.15
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;789.15
        push      102                                           ;789.15
        push      edi                                           ;789.15
        call      DWORD PTR __imp__CreateDialogParamA@20        ;789.15
                                ; LOE eax edi
$B1$11:                         ; Preds $B1$10
$LN45:
        mov       DWORD PTR ?dis_dialog@@3PAUHWND__@@A, eax     ;789.2
$LN46:

;;; 	GetWindowRect(dis_dialog, &rect);

        lea       edx, DWORD PTR [esp+68]                       ;790.28
        push      edx                                           ;790.28
        push      eax                                           ;790.28
$LN47:
        call      DWORD PTR __imp__GetWindowRect@8              ;790.2
                                ; LOE edi
$B1$12:                         ; Preds $B1$11
$LN48:

;;; 	AdjustWindowRectEx(&rect, style , TRUE, ex_style);

        lea       eax, DWORD PTR [esp+68]                       ;791.21
$LN49:
        push      0                                             ;791.42
        push      1                                             ;791.42
        push      281673728                                     ;791.42
        push      eax                                           ;791.42
$LN50:
        call      DWORD PTR __imp__AdjustWindowRectEx@16        ;791.2
                                ; LOE edi
$B1$13:                         ; Preds $B1$12
$LN51:

;;; 	SetWindowPos(dis_window, NULL, 0,0, rect.right - rect.left, rect.bottom - rect.top, SWP_NOMOVE|SWP_NOZORDER);

        mov       edx, DWORD PTR [esp+76]                       ;792.38
$LN52:
        sub       edx, DWORD PTR [esp+68]                       ;792.51
$LN53:
        mov       eax, DWORD PTR [esp+80]                       ;792.62
$LN54:
        sub       eax, DWORD PTR [esp+72]                       ;792.76
$LN55:
        push      6                                             ;792.86
$LN56:
        xor       ecx, ecx                                      ;792.2
$LN57:
        push      eax                                           ;792.86
        push      edx                                           ;792.86
        push      ecx                                           ;792.86
        push      ecx                                           ;792.86
        push      ecx                                           ;792.86
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;792.86
$LN58:
        call      DWORD PTR __imp__SetWindowPos@28              ;792.2
                                ; LOE edi
$B1$14:                         ; Preds $B1$13
$LN59:

;;; 
;;; 	old_richedit_drop_proc = (WNDPROC)GetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWL_WNDPROC);

        push      1000                                          ;794.76
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;794.76
$LN60:
        call      DWORD PTR __imp__GetDlgItem@8                 ;794.53
                                ; LOE eax edi
$B1$15:                         ; Preds $B1$14
$LN61:
        push      -4                                            ;794.90
        push      eax                                           ;794.90
$LN62:
        call      DWORD PTR __imp__GetWindowLongA@8             ;794.36
                                ; LOE eax edi
$B1$16:                         ; Preds $B1$15
$LN63:
        mov       DWORD PTR ?old_richedit_drop_proc@@4P6GJPAUHWND__@@IIJ@ZA, eax ;794.2
$LN64:

;;; 	SetWindowLongPtr(GetDlgItem(dis_dialog, IDC_LISTING), GWL_WNDPROC, (LONG_PTR)RichEditDialogProc);

        push      1000                                          ;795.42
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;795.42
$LN65:
        call      DWORD PTR __imp__GetDlgItem@8                 ;795.19
                                ; LOE eax edi
$B1$17:                         ; Preds $B1$16
$LN66:
        push      OFFSET FLAT: ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z ;795.69
        push      -4                                            ;795.69
        push      eax                                           ;795.69
$LN67:
        call      DWORD PTR __imp__SetWindowLongA@12            ;795.2
                                ; LOE edi
$B1$18:                         ; Preds $B1$17
$LN68:

;;; 
;;; 	//emu class
;;; 	clas.lpfnWndProc = EmuWindowProc;

        mov       DWORD PTR [esp+8], OFFSET FLAT: ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z ;798.2
$LN69:

;;; 	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
;;; 	clas.lpszClassName = emu_class;
;;; 	RegisterClassEx(&clas);

        lea       eax, DWORD PTR [esp]                          ;801.19
$LN70:
        mov       DWORD PTR [esp+32], 6                         ;799.2
$LN71:
        mov       DWORD PTR [esp+40], OFFSET FLAT: ?emu_class@@4PADA ;800.2
$LN72:
        push      eax                                           ;801.19
$LN73:
        call      DWORD PTR __imp__RegisterClassExA@4           ;801.2
                                ; LOE edi
$B1$19:                         ; Preds $B1$18
$LN74:

;;; 
;;; 	//status window
;;; 	{
;;; 	int parts[5];
;;; 	int status_height;
;;; 	status_window = CreateStatusWindow(WS_VISIBLE|WS_CHILD, "", dis_window, 0);

        push      0                                             ;807.74
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;807.74
        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;807.74
        push      1342177280                                    ;807.74
$LN75:
        call      DWORD PTR __imp__CreateStatusWindowA@16       ;807.18
                                ; LOE eax edi
$B1$20:                         ; Preds $B1$19
$LN76:
        mov       DWORD PTR ?status_window@@4PAUHWND__@@A, eax  ;807.2
$LN77:

;;; 	GetWindowRect(status_window, &rect);

        lea       edx, DWORD PTR [esp+68]                       ;808.31
        push      edx                                           ;808.31
        push      eax                                           ;808.31
$LN78:
        call      DWORD PTR __imp__GetWindowRect@8              ;808.2
                                ; LOE edi
$B1$21:                         ; Preds $B1$20
$LN79:

;;; 	status_height = rect.bottom-rect.top;
;;; 
;;; 	parts[0]=100;

        mov       DWORD PTR [esp+48], 100                       ;811.2
$LN80:

;;; 	parts[1]=200;
;;; 	parts[2]=300;
;;; 
;;; 	SendMessage(status_window, SB_SETPARTS, 3, (LPARAM)&parts);

        lea       eax, DWORD PTR [esp+48]                       ;815.54
$LN81:
        mov       DWORD PTR [esp+52], 200                       ;812.2
$LN82:
        mov       DWORD PTR [esp+56], 300                       ;813.2
$LN83:
        push      eax                                           ;815.54
        push      3                                             ;815.54
        push      1028                                          ;815.54
        push      DWORD PTR ?status_window@@4PAUHWND__@@A       ;815.54
$LN84:
        call      DWORD PTR __imp__SendMessageA@16              ;815.2
                                ; LOE edi
$B1$22:                         ; Preds $B1$21
$LN85:

;;; 	SendMessage(status_window, SB_SETTEXT, 2, (LPARAM)"\tFor Rent\t");

        push      OFFSET FLAT: ??_C@_0L@A@?7For?5Rent?7?$AA@    ;816.44
        push      2                                             ;816.44
        push      1025                                          ;816.44
        push      DWORD PTR ?status_window@@4PAUHWND__@@A       ;816.44
$LN86:
        call      DWORD PTR __imp__SendMessageA@16              ;816.2
                                ; LOE edi
$B1$23:                         ; Preds $B1$22
$LN87:

;;; 	GetWindowRect(dis_window, &rect);

        lea       eax, DWORD PTR [esp+68]                       ;817.28
        push      eax                                           ;817.28
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;817.28
$LN88:
        call      DWORD PTR __imp__GetWindowRect@8              ;817.2
                                ; LOE edi
$B1$24:                         ; Preds $B1$23
$LN89:

;;; 	MoveWindow(status_window, 0, rect.bottom, 0,0, TRUE);

        push      1                                             ;818.49
$LN90:
        xor       eax, eax                                      ;818.2
$LN91:
        push      eax                                           ;818.49
        push      eax                                           ;818.49
        push      DWORD PTR [esp+92]                            ;818.49
        push      eax                                           ;818.49
        push      DWORD PTR ?status_window@@4PAUHWND__@@A       ;818.49
$LN92:
        call      DWORD PTR __imp__MoveWindow@24                ;818.2
                                ; LOE edi
$B1$25:                         ; Preds $B1$24
$LN93:

;;; 	}
;;; 
;;; 	init_sound(dis_window);

        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;821.13
$LN94:
        call      ?init_sound@@YAXPAUHWND__@@@Z                 ;821.2
                                ; LOE edi
$B1$73:                         ; Preds $B1$25
        pop       ecx                                           ;821.2
                                ; LOE edi
$B1$26:                         ; Preds $B1$73
$LN95:

;;; 	AY_init();

        call      ?AY_init@@YAXXZ                               ;822.2
                                ; LOE edi
$B1$27:                         ; Preds $B1$26
$LN96:

;;; 
;;; //	init_machine(SPEC_128K);
;;; 	//set_machine_rate(1);
;;; 	//emulate_init();
;;; 
;;; 	//emu window
;;; 	machine = CreateMachine(SPEC_128K);

        push      2                                             ;829.26
$LN97:
        call      ?CreateMachine@@YAPAVMACHINE@@H@Z             ;829.12
                                ; LOE eax edi
$B1$74:                         ; Preds $B1$27
        pop       ecx                                           ;829.12
                                ; LOE eax edi
$B1$28:                         ; Preds $B1$74
$LN98:
        mov       DWORD PTR ?machine@@3PAVMACHINE@@A, eax       ;829.2
$LN99:

;;; 	ex_style = WS_EX_TOOLWINDOW|WS_EX_TOPMOST;
;;; 	style = WS_CAPTION|WS_VISIBLE|WS_SIZEBOX;
;;; 	rect.top=rect.left=0;
;;; 	machine->get_screen_size((unsigned int *)&rect.right, (unsigned int *)&rect.bottom);

        lea       esi, DWORD PTR [esp+76]                       ;833.44
$LN100:
        lea       ebx, DWORD PTR [esp+80]                       ;833.73
$LN101:
        xor       edx, edx                                      ;832.11
        mov       DWORD PTR [esp+68], edx                       ;832.11
$LN102:
        mov       DWORD PTR [esp+72], edx                       ;832.2
$LN103:
        push      ebx                                           ;833.73
$LN104:
        mov       ecx, DWORD PTR [eax+248]                      ;833.11
$LN105:
        push      esi                                           ;833.73
$LN106:
        call      ?get_screen_size@ZXSCREEN@@QAEXPAI0@Z         ;833.11
                                ; LOE edi
$B1$29:                         ; Preds $B1$28
$LN107:

;;; 	AdjustWindowRectEx(&rect, style , FALSE, ex_style);

        lea       eax, DWORD PTR [esp+68]                       ;834.21
$LN108:
        push      136                                           ;834.43
        push      0                                             ;834.43
        push      281280512                                     ;834.43
        push      eax                                           ;834.43
$LN109:
        call      DWORD PTR __imp__AdjustWindowRectEx@16        ;834.2
                                ; LOE edi
$B1$30:                         ; Preds $B1$29
$LN110:

;;; 	emu_window = CreateWindowEx(ex_style, emu_class, "Emulation", style, CW_USEDEFAULT, CW_USEDEFAULT,rect.right - rect.left, rect.bottom - rect.top,NULL, NULL, hInstance, 0);

        mov       ecx, DWORD PTR [esp+76]                       ;835.100
$LN111:
        sub       ecx, DWORD PTR [esp+68]                       ;835.113
$LN112:
        mov       edx, DWORD PTR [esp+80]                       ;835.124
$LN113:
        sub       edx, DWORD PTR [esp+72]                       ;835.138
$LN114:
        mov       ebx, -2147483648                              ;835.15
        xor       eax, eax                                      ;835.15
$LN115:
        push      eax                                           ;835.170
        push      edi                                           ;835.170
        push      eax                                           ;835.170
        push      eax                                           ;835.170
        push      edx                                           ;835.170
        push      ecx                                           ;835.170
        push      ebx                                           ;835.170
        push      ebx                                           ;835.170
        push      281280512                                     ;835.170
        push      OFFSET FLAT: ??_C@_09A@Emulation?$AA@         ;835.170
        push      OFFSET FLAT: ?emu_class@@4PADA                ;835.170
        push      136                                           ;835.170
$LN116:
        call      DWORD PTR __imp__CreateWindowExA@48           ;835.15
                                ; LOE eax edi
$B1$31:                         ; Preds $B1$30
$LN117:
        mov       DWORD PTR ?emu_window@@3PAUHWND__@@A, eax     ;835.2
$LN118:

;;; 
;;; 	popup_menu = LoadMenu(hInstance, (LPCTSTR)IDR_POPUP);

        push      110                                           ;837.35
        push      edi                                           ;837.35
$LN119:
        call      DWORD PTR __imp__LoadMenuA@8                  ;837.15
                                ; LOE eax edi
$B1$32:                         ; Preds $B1$31
$LN120:
        mov       DWORD PTR ?popup_menu@@4PAUHMENU__@@A, eax    ;837.2
$LN121:

;;; 
;;; 	disassemble_plain();

        call      ?disassemble_plain@@YAXXZ                     ;839.2
                                ; LOE edi
$B1$33:                         ; Preds $B1$32
$LN122:
        push      DWORD PTR [ebp+20]                            ;745.1
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;745.1
$LN123:

;;; 
;;; 	ShowWindow(emu_window, nCmdShow);

        call      DWORD PTR __imp__ShowWindow@8                 ;841.2
                                ; LOE edi
$B1$34:                         ; Preds $B1$33
$LN124:

;;; 	ShowWindow(dis_dialog, SW_SHOWNORMAL);

        push      1                                             ;842.25
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;842.25
$LN125:
        call      DWORD PTR __imp__ShowWindow@8                 ;842.2
                                ; LOE edi
$B1$35:                         ; Preds $B1$34
$LN126:

;;; 	ShowWindow(dis_window, SW_SHOWNORMAL);

        push      1                                             ;843.25
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;843.25
$LN127:
        call      DWORD PTR __imp__ShowWindow@8                 ;843.2
                                ; LOE edi
$B1$36:                         ; Preds $B1$35
$LN128:

;;; 
;;; 	{
;;; 	int w,h;
;;; 	GetWindowRect(emu_window, &rect);

        lea       eax, DWORD PTR [esp+68]                       ;847.28
        push      eax                                           ;847.28
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;847.28
$LN129:
        call      DWORD PTR __imp__GetWindowRect@8              ;847.2
                                ; LOE edi
$B1$37:                         ; Preds $B1$36
$LN130:

;;; 	w=rect.right-rect.left;

        mov       esi, DWORD PTR [esp+76]                       ;848.4
$LN131:
        sub       esi, DWORD PTR [esp+68]                       ;848.15
$LN132:

;;; 	h=rect.bottom-rect.top;

        mov       ebx, DWORD PTR [esp+80]                       ;849.4
$LN133:
        sub       ebx, DWORD PTR [esp+72]                       ;849.16
$LN134:

;;; 	GetWindowRect(dis_window, &rect);

        lea       eax, DWORD PTR [esp+68]                       ;850.28
        push      eax                                           ;850.28
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;850.28
$LN135:
        call      DWORD PTR __imp__GetWindowRect@8              ;850.2
                                ; LOE ebx esi edi
$B1$38:                         ; Preds $B1$37
$LN136:

;;; 	MoveWindow(emu_window, rect.right, rect.top, w,h, TRUE);

        push      1                                             ;851.52
        push      ebx                                           ;851.52
        push      esi                                           ;851.52
        push      DWORD PTR [esp+84]                            ;851.52
        push      DWORD PTR [esp+92]                            ;851.52
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;851.52
$LN137:
        call      DWORD PTR __imp__MoveWindow@24                ;851.2
                                ; LOE edi
$B1$39:                         ; Preds $B1$38
$LN138:
        push      edi                                           ;745.1
$LN139:

;;; 	}
;;; 
;;; 	//other windows
;;; 	create_stats_dialogs(hInstance);

        call      ?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z  ;855.2
                                ; LOE
$B1$40:                         ; Preds $B1$39
$LN140:

;;; 
;;; 	show_reg = 1;

        mov       DWORD PTR ?show_reg@@4HA, 1                   ;857.2
$LN141:

;;; 	show_mem = show_stk = show_fpu = show_cov = 0;
;;; 
;;; 	toggle_reg_dialog(show_reg);

        push      1                                             ;860.20
$LN142:
        xor       eax, eax                                      ;858.35
        mov       DWORD PTR ?show_cov@@4HA, eax                 ;858.35
$LN143:
        mov       DWORD PTR ?show_fpu@@4HA, eax                 ;858.24
$LN144:
        mov       DWORD PTR ?show_stk@@4HA, eax                 ;858.13
$LN145:
        mov       DWORD PTR ?show_mem@@4HA, eax                 ;858.2
$LN146:
        call      ?toggle_reg_dialog@@YAXH@Z                    ;860.2
                                ; LOE
$B1$41:                         ; Preds $B1$40
$LN147:

;;; 	toggle_mem_dialog(show_mem);

        push      DWORD PTR ?show_mem@@4HA                      ;861.20
$LN148:
        call      ?toggle_mem_dialog@@YAXH@Z                    ;861.2
                                ; LOE
$B1$42:                         ; Preds $B1$41
$LN149:

;;; 	toggle_stk_dialog(show_stk);

        push      DWORD PTR ?show_stk@@4HA                      ;862.20
$LN150:
        call      ?toggle_stk_dialog@@YAXH@Z                    ;862.2
                                ; LOE
$B1$43:                         ; Preds $B1$42
$LN151:

;;; 	toggle_fpu_dialog(show_fpu);

        push      DWORD PTR ?show_fpu@@4HA                      ;863.20
$LN152:
        call      ?toggle_fpu_dialog@@YAXH@Z                    ;863.2
                                ; LOE
$B1$44:                         ; Preds $B1$43
$LN153:

;;; 	toggle_cov_dialog(show_cov);

        push      DWORD PTR ?show_cov@@4HA                      ;864.20
$LN154:
        call      ?toggle_cov_dialog@@YAXH@Z                    ;864.2
                                ; LOE
$B1$77:                         ; Preds $B1$44
        add       esp, 24                                       ;864.2
                                ; LOE
$B1$45:                         ; Preds $B1$77
$LN155:

;;; 
;;; 	quit = 0;

        mov       DWORD PTR ?quit@@4HA, 0                       ;866.2
        
                                ; LOE
$B1$46:                         ; Preds $B1$52 $B1$45
$LN156:

;;; 	do
;;; 	{
;;; 		if (GetMessage(&msg, NULL, 0,0) <= 0)

        lea       edx, DWORD PTR [esp+88]                       ;869.18
$LN157:
        xor       eax, eax                                      ;869.7
$LN158:
        push      eax                                           ;869.32
        push      eax                                           ;869.32
        push      eax                                           ;869.32
        push      edx                                           ;869.32
$LN159:
        call      DWORD PTR __imp__GetMessageA@16               ;869.7
                                ; LOE eax
$B1$47:                         ; Preds $B1$46
$LN160:
        test      eax, eax                                      ;869.3
        jle       $B1$55        ; Prob 28%                      ;869.3
                                ; LOE
$B1$48:                         ; Preds $B1$47
$LN161:

;;; 			break;
;;; 		if (!IsDialogMessage(dis_dialog, &msg))

        lea       eax, DWORD PTR [esp+88]                       ;871.36
        push      eax                                           ;871.36
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;871.36
$LN162:
        call      DWORD PTR __imp__IsDialogMessageA@8           ;871.8
                                ; LOE eax
$B1$49:                         ; Preds $B1$48
$LN163:
        test      eax, eax                                      ;871.3
        jne       $B1$52        ; Prob 78%                      ;871.3
                                ; LOE
$B1$50:                         ; Preds $B1$49
$LN164:

;;; 		{
;;; 			TranslateMessage(&msg);

        lea       eax, DWORD PTR [esp+88]                       ;873.22
        push      eax                                           ;873.22
$LN165:
        call      DWORD PTR __imp__TranslateMessage@4           ;873.4
                                ; LOE
$B1$51:                         ; Preds $B1$50
$LN166:

;;; 			DispatchMessage(&msg);

        lea       eax, DWORD PTR [esp+88]                       ;874.21
        push      eax                                           ;874.21
$LN167:
        call      DWORD PTR __imp__DispatchMessageA@4           ;874.4
                                ; LOE
$B1$52:                         ; Preds $B1$51 $B1$49
$LN168:

;;; 		}
;;; 	} while (!quit);

        mov       eax, DWORD PTR ?quit@@4HA                     ;876.16
        test      eax, eax                                      ;876.16
        je        $B1$46        ; Prob 90%                      ;876.16
                                ; LOE
$B1$55:                         ; Preds $B1$52 $B1$47
$LN169:

;;; 
;;; 	//emulate_stop();
;;; 	delete machine;

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;879.9
        test      ecx, ecx                                      ;879.9
        je        $B1$57        ; Prob 33%                      ;879.9
                                ; LOE ecx
$B1$56:                         ; Preds $B1$55
$LN170:
        push      1                                             ;879.2
        call      ??_EMACHINE@@QAEPAXI@Z                        ;879.2
                                ; LOE
$B1$57:                         ; Preds $B1$56 $B1$55
$LN171:

;;; 
;;; 	AY_shutdown();

        call      ?AY_shutdown@@YAXXZ                           ;881.2
                                ; LOE
$B1$58:                         ; Preds $B1$57
$LN172:

;;; 	kill_sound();

        call      ?kill_sound@@YAXXZ                            ;882.2
                                ; LOE
$B1$59:                         ; Preds $B1$58
$LN173:
        mov       eax, DWORD PTR [esp+84]                       ;758.16
        push      eax                                           ;758.16
$LN174:

;;; 
;;; 	FreeLibrary(rich_lib);

        call      DWORD PTR __imp__FreeLibrary@4                ;884.2
                                ; LOE
$B1$60:                         ; Preds $B1$59
$LN175:

;;; 
;;; return 0;

        xor       eax, eax                                      ;886.8
        add       esp, 116                                      ;886.8
        pop       ebx                                           ;886.8
        pop       esi                                           ;886.8
        pop       edi                                           ;886.8
        mov       esp, ebp                                      ;886.8
        pop       ebp                                           ;886.8
        ret       16                                            ;886.8
        ALIGN     4
                                ; LOE
; mark_end;
_WinMain@16 ENDP
.LN_WinMain@16:
;_WinMain@16	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  _WinMain@16
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??_GMACHINE@@QAEPAXI@Z
; -- Begin  ??_GMACHINE@@QAEPAXI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ??_GMACHINE@@QAEPAXI@Z

??_GMACHINE@@QAEPAXI@Z	PROC NEAR
; parameter 1: ecx
; parameter 2: 8 + esp
$B2$1:                          ; Preds $B2$0

;;; static WNDPROC old_richedit_drop_proc;

$LN176:
        push      ebx                                           ;446.16
        mov       ebx, ecx                                      ;446.16
        mov       ecx, ebx                                      ;446.16
        call      ??1MACHINE@@QAE@XZ                            ;446.16
                                ; LOE ebx ebp esi edi
$B2$2:                          ; Preds $B2$1
        mov       eax, DWORD PTR [esp+8]                        ;446.16
        test      al, 1                                         ;446.16
        jne       $B2$4         ; Prob 0%                       ;446.16
                                ; LOE ebx ebp esi edi
$B2$3:                          ; Preds $B2$2
        pop       ebx                                           ;446.16
        ret       4                                             ;446.16
                                ; LOE
$B2$4:                          ; Preds $B2$2                   ; Infreq
        push      ebx                                           ;446.16
        call      ??3@YAXPAX@Z                                  ;446.16
                                ; LOE ebp esi edi
$B2$7:                          ; Preds $B2$4                   ; Infreq
        pop       ecx                                           ;446.16
        pop       ebx                                           ;446.16
        ret       4                                             ;446.16
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
??_GMACHINE@@QAEPAXI@Z ENDP
.LN??_GMACHINE@@QAEPAXI@Z:
;??_GMACHINE@@QAEPAXI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??_GMACHINE@@QAEPAXI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_working_folder@@YAPADXZ
; -- Begin  ?get_working_folder@@YAPADXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?get_working_folder@@YAPADXZ

?get_working_folder@@YAPADXZ	PROC NEAR
$B3$1:                          ; Preds $B3$0

;;; {

$LN177:
$LN178:

;;; 	return working_directory;

        mov       eax, OFFSET FLAT: ?working_directory@@4PADA   ;64.9
        ret                                                     ;64.9
        ALIGN     4
                                ; LOE
; mark_end;
?get_working_folder@@YAPADXZ ENDP
.LN?get_working_folder@@YAPADXZ:
;?get_working_folder@@YAPADXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_working_folder@@YAPADXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_rom_menu@@YAXH@Z
; -- Begin  ?set_rom_menu@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_rom_menu@@YAXH@Z

?set_rom_menu@@YAXH@Z	PROC NEAR
; parameter 1(machine_no): 56 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN179:
        push      ebx                                           ;71.1
        sub       esp, 48                                       ;71.1
$LN180:
        mov       ebx, DWORD PTR [esp+56]                       ;70.6
$LN181:

;;; 	MENUITEMINFO mii;
;;; 
;;; 
;;; 	mii.cbSize = sizeof(MENUITEMINFO);
;;; 	mii.fMask = MIIM_STATE;
;;; 
;;; 	mii.fState = machine_no==SPEC_16K?MFS_CHECKED:MFS_UNCHECKED;

        test      ebx, ebx                                      ;78.27
$LN182:
        mov       DWORD PTR [esp], 48                           ;75.2
$LN183:
        mov       DWORD PTR [esp+4], 1                          ;76.2
$LN184:
        jne       $B4$3         ; Prob 50%                      ;78.27
                                ; LOE ebx ebp esi edi
$B4$2:                          ; Preds $B4$1
        mov       eax, 8                                        ;78.27
        jmp       $B4$4         ; Prob 100%                     ;78.27
                                ; LOE eax ebx ebp esi edi
$B4$3:                          ; Preds $B4$1
        xor       eax, eax                                      ;78.27
                                ; LOE eax ebx ebp esi edi
$B4$4:                          ; Preds $B4$2 $B4$3
$LN185:
        mov       DWORD PTR [esp+12], eax                       ;78.2
$LN186:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_16K, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;79.53
        push      eax                                           ;79.53
        push      0                                             ;79.53
        push      40016                                         ;79.53
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;79.53
$LN187:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;79.2
                                ; LOE ebx ebp esi edi
$B4$5:                          ; Preds $B4$4
$LN188:

;;; 
;;; 	mii.fState = machine_no==SPEC_48K?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, 1                                        ;81.27
        je        $B4$29        ; Prob 16%                      ;81.27
                                ; LOE ebx ebp esi edi
$B4$6:                          ; Preds $B4$5
        xor       eax, eax                                      ;81.27
                                ; LOE eax ebx ebp esi edi
$B4$7:                          ; Preds $B4$29 $B4$6
$LN189:
        mov       DWORD PTR [esp+12], eax                       ;81.2
$LN190:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_48K, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;82.53
        push      eax                                           ;82.53
        push      0                                             ;82.53
        push      40006                                         ;82.53
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;82.53
$LN191:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;82.2
                                ; LOE ebx ebp esi edi
$B4$8:                          ; Preds $B4$7
$LN192:

;;; 
;;; 	mii.fState = machine_no==SPEC_128K?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, 2                                        ;84.27
        je        $B4$28        ; Prob 16%                      ;84.27
                                ; LOE ebx ebp esi edi
$B4$9:                          ; Preds $B4$8
        xor       eax, eax                                      ;84.27
                                ; LOE eax ebx ebp esi edi
$B4$10:                         ; Preds $B4$28 $B4$9
$LN193:
        mov       DWORD PTR [esp+12], eax                       ;84.2
$LN194:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_128K, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;85.54
        push      eax                                           ;85.54
        push      0                                             ;85.54
        push      40007                                         ;85.54
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;85.54
$LN195:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;85.2
                                ; LOE ebx ebp esi edi
$B4$11:                         ; Preds $B4$10
$LN196:

;;; 
;;; 	mii.fState = machine_no==SPEC_PLUS2?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, 3                                        ;87.27
        je        $B4$27        ; Prob 16%                      ;87.27
                                ; LOE ebx ebp esi edi
$B4$12:                         ; Preds $B4$11
        xor       eax, eax                                      ;87.27
                                ; LOE eax ebx ebp esi edi
$B4$13:                         ; Preds $B4$27 $B4$12
$LN197:
        mov       DWORD PTR [esp+12], eax                       ;87.2
$LN198:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS2, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;88.55
        push      eax                                           ;88.55
        push      0                                             ;88.55
        push      40009                                         ;88.55
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;88.55
$LN199:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;88.2
                                ; LOE ebx ebp esi edi
$B4$14:                         ; Preds $B4$13
$LN200:

;;; 
;;; 	mii.fState = machine_no==SPEC_PLUS2A?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, 4                                        ;90.27
        je        $B4$26        ; Prob 16%                      ;90.27
                                ; LOE ebx ebp esi edi
$B4$15:                         ; Preds $B4$14
        xor       eax, eax                                      ;90.27
                                ; LOE eax ebx ebp esi edi
$B4$16:                         ; Preds $B4$26 $B4$15
$LN201:
        mov       DWORD PTR [esp+12], eax                       ;90.2
$LN202:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS2A, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;91.56
        push      eax                                           ;91.56
        push      0                                             ;91.56
        push      40017                                         ;91.56
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;91.56
$LN203:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;91.2
                                ; LOE ebx ebp esi edi
$B4$17:                         ; Preds $B4$16
$LN204:

;;; 
;;; 	mii.fState = machine_no==SPEC_PLUS3?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, 5                                        ;93.27
        je        $B4$25        ; Prob 16%                      ;93.27
                                ; LOE ebx ebp esi edi
$B4$18:                         ; Preds $B4$17
        xor       eax, eax                                      ;93.27
                                ; LOE eax ebx ebp esi edi
$B4$19:                         ; Preds $B4$25 $B4$18
$LN205:
        mov       DWORD PTR [esp+12], eax                       ;93.2
$LN206:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_PLUS3, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;94.55
        push      eax                                           ;94.55
        push      0                                             ;94.55
        push      40010                                         ;94.55
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;94.55
$LN207:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;94.2
                                ; LOE ebx ebp esi edi
$B4$20:                         ; Preds $B4$19
$LN208:

;;; 
;;; 	mii.fState = machine_no==-1?MFS_CHECKED:MFS_UNCHECKED;

        cmp       ebx, -1                                       ;96.27
        je        $B4$24        ; Prob 16%                      ;96.27
                                ; LOE ebp esi edi
$B4$21:                         ; Preds $B4$20
        xor       eax, eax                                      ;96.27
                                ; LOE eax ebp esi edi
$B4$22:                         ; Preds $B4$24 $B4$21
$LN209:
        mov       DWORD PTR [esp+12], eax                       ;96.2
$LN210:

;;; 	SetMenuItemInfo(main_menu, ID_OPTIONS_NONE, FALSE, &mii);

        lea       eax, DWORD PTR [esp]                          ;97.54
        push      eax                                           ;97.54
        push      0                                             ;97.54
        push      40011                                         ;97.54
        push      DWORD PTR ?main_menu@@4PAUHMENU__@@A          ;97.54
$LN211:
        call      DWORD PTR __imp__SetMenuItemInfoA@16          ;97.2
                                ; LOE ebp esi edi
$B4$23:                         ; Preds $B4$22
$LN212:

;;; 
;;; }

        add       esp, 48                                       ;99.1
        pop       ebx                                           ;99.1
        ret                                                     ;99.1
                                ; LOE
$B4$24:                         ; Preds $B4$20                  ; Infreq
$LN213:
        mov       eax, 8                                        ;96.27
        jmp       $B4$22        ; Prob 100%                     ;96.27
                                ; LOE eax ebp esi edi
$B4$25:                         ; Preds $B4$17                  ; Infreq
$LN214:
        mov       eax, 8                                        ;93.27
        jmp       $B4$19        ; Prob 100%                     ;93.27
                                ; LOE eax ebx ebp esi edi
$B4$26:                         ; Preds $B4$14                  ; Infreq
$LN215:
        mov       eax, 8                                        ;90.27
        jmp       $B4$16        ; Prob 100%                     ;90.27
                                ; LOE eax ebx ebp esi edi
$B4$27:                         ; Preds $B4$11                  ; Infreq
$LN216:
        mov       eax, 8                                        ;87.27
        jmp       $B4$13        ; Prob 100%                     ;87.27
                                ; LOE eax ebx ebp esi edi
$B4$28:                         ; Preds $B4$8                   ; Infreq
$LN217:
        mov       eax, 8                                        ;84.27
        jmp       $B4$10        ; Prob 100%                     ;84.27
                                ; LOE eax ebx ebp esi edi
$B4$29:                         ; Preds $B4$5                   ; Infreq
$LN218:
        mov       eax, 8                                        ;81.27
        jmp       $B4$7         ; Prob 100%                     ;81.27
        ALIGN     4
                                ; LOE eax ebx ebp esi edi
; mark_end;
?set_rom_menu@@YAXH@Z ENDP
.LN?set_rom_menu@@YAXH@Z:
;?set_rom_menu@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_rom_menu@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z

?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwnd): 76 + esp
; parameter 2(uMsg): 80 + esp
; parameter 3(wParam): 84 + esp
; parameter 4(lParam): 88 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN219:
        sub       esp, 72                                       ;249.1
$LN220:
        mov       ecx, DWORD PTR [esp+80]                       ;248.18
$LN221:

;;; 	switch (uMsg)

        cmp       ecx, 20                                       ;250.2
        je        $B5$20        ; Prob 12%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$2:                          ; Preds $B5$1
        cmp       ecx, 15                                       ;250.2
        je        $B5$15        ; Prob 14%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$3:                          ; Preds $B5$2
        cmp       ecx, 256                                      ;250.2
        je        $B5$14        ; Prob 16%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$4:                          ; Preds $B5$3
        cmp       ecx, 257                                      ;250.2
        je        $B5$13        ; Prob 20%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$5:                          ; Preds $B5$4
        cmp       ecx, 6                                        ;250.2
        je        $B5$11        ; Prob 25%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$6:                          ; Preds $B5$5
        cmp       ecx, 5                                        ;250.2
        jne       $B5$8         ; Prob 67%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$7:                          ; Preds $B5$6
$LN222:

;;; 	{
;;; 		case WM_ERASEBKGND:
;;; 			return 1;
;;; 
;;; 		case WM_PAINT:
;;; 			{
;;; 			PAINTSTRUCT paint={0};
;;; 			paint.hdc = (HDC)wParam;
;;; 			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))
;;; 			{
;;; 				BeginPaint(hwnd, &paint);
;;; 				machine->paint_screen(paint.hdc);
;;; 				EndPaint(hwnd, &paint);
;;; 			}
;;; 			}
;;; 			break;
;;; 
;;; 		case WM_KEYDOWN:
;;; 			process_kbd_message((unsigned int)wParam, 1);
;;; 			break;
;;; 		case WM_KEYUP:
;;; 			process_kbd_message((unsigned int)wParam, 0);
;;; 			break;
;;; 
;;; 		case WM_ACTIVATE:
;;; 			flush_keyboard();
;;; 			break;
;;; 
;;; 		case WM_SIZE:
;;; 			machine->set_screen_size(LOWORD(lParam), HIWORD(lParam));

        mov       eax, DWORD PTR ?machine@@3PAVMACHINE@@A       ;280.4
$LN223:
        mov       edx, DWORD PTR [esp+88]                       ;280.29
$LN224:
        mov       ecx, DWORD PTR [esp+88]                       ;280.45
$LN225:
        movzx     edx, dx                                       ;280.29
$LN226:
        shr       ecx, 16                                       ;280.45
        push      ecx                                           ;280.45
        push      edx                                           ;280.45
$LN227:
        mov       ecx, DWORD PTR [eax+248]                      ;280.13
        call      ?set_screen_size@ZXSCREEN@@QAEXII@Z           ;280.13
        jmp       $B5$12        ; Prob 100%                     ;280.13
                                ; LOE ebx ebp esi edi
$B5$8:                          ; Preds $B5$6
$LN228:
        cmp       ecx, 16                                       ;250.2
        je        $B5$12        ; Prob 50%                      ;250.2
                                ; LOE ecx ebx ebp esi edi
$B5$9:                          ; Preds $B5$8
$LN229:
        mov       eax, DWORD PTR [esp+88]                       ;249.1
        push      eax                                           ;249.1
        mov       edx, DWORD PTR [esp+88]                       ;249.1
        push      edx                                           ;249.1
        push      ecx                                           ;249.1
        mov       ecx, DWORD PTR [esp+88]                       ;249.1
        push      ecx                                           ;249.1
$LN230:

;;; 			break;
;;; 
;;; 		case WM_CLOSE:
;;; 			break;
;;; 
;;; 		default:
;;; 			return DefWindowProc(hwnd, uMsg, wParam, lParam);

        call      DWORD PTR __imp__DefWindowProcA@16            ;287.11
                                ; LOE eax ebx ebp esi edi
$B5$10:                         ; Preds $B5$9
        add       esp, 72                                       ;287.11
        ret       16                                            ;287.11
                                ; LOE
$B5$11:                         ; Preds $B5$5
$LN231:
        call      ?flush_keyboard@@YAXXZ                        ;276.4
                                ; LOE ebx ebp esi edi
$B5$12:                         ; Preds $B5$19 $B5$14 $B5$13 $B5$11 $B5$7
                                ;       $B5$8 $B5$16
$LN232:

;;; 	}
;;; return 0;

        xor       eax, eax                                      ;289.8
        add       esp, 72                                       ;289.8
        ret       16                                            ;289.8
                                ; LOE
$B5$13:                         ; Preds $B5$4                   ; Infreq
$LN233:
        mov       eax, DWORD PTR [esp+84]                       ;272.4
        xor       edx, edx                                      ;272.4
        call      ?process_kbd_message$@@YAXIH@Z                ;272.4
        jmp       $B5$12        ; Prob 100%                     ;272.4
                                ; LOE ebx ebp esi edi
$B5$14:                         ; Preds $B5$3                   ; Infreq
$LN234:
        mov       eax, DWORD PTR [esp+84]                       ;269.4
        mov       edx, 1                                        ;269.4
        call      ?process_kbd_message$@@YAXIH@Z                ;269.4
        jmp       $B5$12        ; Prob 100%                     ;269.4
                                ; LOE ebx ebp esi edi
$B5$15:                         ; Preds $B5$2                   ; Infreq
$LN235:
        mov       eax, DWORD PTR paint$9904$0$0$13+4            ;257.16
        mov       edx, DWORD PTR paint$9904$0$0$13+8            ;257.16
        mov       ecx, DWORD PTR paint$9904$0$0$13+12           ;257.16
        mov       DWORD PTR [esp+12], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+16           ;257.16
        mov       DWORD PTR [esp+16], edx                       ;257.16
        mov       DWORD PTR [esp+20], ecx                       ;257.16
        mov       DWORD PTR [esp+24], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+20           ;257.16
        mov       DWORD PTR [esp+28], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+24           ;257.16
        mov       DWORD PTR [esp+32], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+28           ;257.16
        mov       DWORD PTR [esp+36], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+32           ;257.16
        mov       DWORD PTR [esp+40], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+36           ;257.16
        mov       DWORD PTR [esp+44], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+40           ;257.16
        mov       DWORD PTR [esp+48], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+44           ;257.16
        mov       DWORD PTR [esp+52], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+48           ;257.16
        mov       DWORD PTR [esp+56], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+52           ;257.16
        mov       DWORD PTR [esp+60], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+56           ;257.16
        mov       DWORD PTR [esp+64], eax                       ;257.16
        mov       eax, DWORD PTR paint$9904$0$0$13+60           ;257.16
        mov       DWORD PTR [esp+68], eax                       ;257.16
$LN236:
        mov       eax, DWORD PTR [esp+84]                       ;258.4
        mov       DWORD PTR [esp+8], eax                        ;258.4
$LN237:
        lea       eax, DWORD PTR [esp+16]                       ;259.29
$LN238:
        push      1                                             ;259.43
        push      eax                                           ;259.43
        mov       eax, DWORD PTR [esp+84]                       ;259.43
        push      eax                                           ;259.43
$LN239:
        call      DWORD PTR __imp__GetUpdateRect@12             ;259.8
                                ; LOE eax ebx ebp esi edi
$B5$16:                         ; Preds $B5$15                  ; Infreq
$LN240:
        test      eax, eax                                      ;259.4
        je        $B5$12        ; Prob 78%                      ;259.4
                                ; LOE ebx ebp esi edi
$B5$17:                         ; Preds $B5$16                  ; Infreq
$LN241:
        lea       eax, DWORD PTR [esp+8]                        ;261.22
        push      eax                                           ;261.22
        mov       edx, DWORD PTR [esp+80]                       ;261.22
        push      edx                                           ;261.22
$LN242:
        call      DWORD PTR __imp__BeginPaint@8                 ;261.5
                                ; LOE ebx ebp esi edi
$B5$18:                         ; Preds $B5$17                  ; Infreq
$LN243:
        push      DWORD PTR [esp+8]                             ;262.27
$LN244:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;262.14
        call      ?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z       ;262.14
                                ; LOE ebx ebp esi edi
$B5$19:                         ; Preds $B5$18                  ; Infreq
$LN245:
        lea       eax, DWORD PTR [esp+8]                        ;263.21
        push      eax                                           ;263.21
        mov       edx, DWORD PTR [esp+80]                       ;263.21
        push      edx                                           ;263.21
$LN246:
        call      DWORD PTR __imp__EndPaint@8                   ;263.5
        jmp       $B5$12        ; Prob 100%                     ;263.5
                                ; LOE ebx ebp esi edi
$B5$20:                         ; Preds $B5$1                   ; Infreq
$LN247:
        mov       eax, 1                                        ;253.11
        add       esp, 72                                       ;253.11
        ret       16                                            ;253.11
        ALIGN     4
                                ; LOE
; mark_end;
?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z:
;?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
paint$9904$0$0$13	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DB 0
	ORG $+30
	DB	0
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_kbd_message@@YAXIH@Z
; -- Begin  ?process_kbd_message@@YAXIH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_kbd_message@@YAXIH@Z

?process_kbd_message@@YAXIH@Z	PROC NEAR
; parameter 1(vkey): eax
; parameter 2(keydown): edx
$B6$1:                          ; Preds $B6$0

;;; {

$LN248:
        mov       eax, DWORD PTR [esp+4]                        ;148.1
        mov       edx, DWORD PTR [esp+8]                        ;148.1
	PUBLIC   ?process_kbd_message$@@YAXIH@Z
?process_kbd_message$@@YAXIH@Z::                                ;
        push      edi                                           ;148.1
        push      esi                                           ;148.1
        push      ebp                                           ;148.1
        push      ebx                                           ;148.1
        push      esi                                           ;148.1
$LN249:

;;; 	int key;
;;; 
;;; 	key = vkey & 0xff;

        movzx     eax, al                                       ;151.15
$LN250:

;;; 
;;; 	if (keydown)

        test      edx, edx                                      ;153.2
        je        $B6$3         ; Prob 50%                      ;153.2
                                ; LOE eax
$B6$2:                          ; Preds $B6$1
$LN251:

;;; 	{
;;; 		keyboard[key]=1;

        mov       BYTE PTR ?keyboard@@4PAEA[eax], 1             ;155.3
        jmp       $B6$4         ; Prob 100%                     ;155.3
                                ; LOE
$B6$3:                          ; Preds $B6$1
$LN252:

;;; //		keyring[keywrite++]=key;
;;; //		keywrite&=0xff;
;;; 	}
;;; 	else
;;; 	{
;;; 		keyboard[key]=0;

        mov       BYTE PTR ?keyboard@@4PAEA[eax], 0             ;161.3
                                ; LOE
$B6$4:                          ; Preds $B6$2 $B6$3
$LN253:

;;; 	}
;;; 
;;; 	//process into speccy keys
;;; 	{
;;; 	int m, k;
;;; 	unsigned char c;
;;; 	for (m = 0; m < 8; m++)

        xor       edx, edx                                      ;168.7
        xor       eax, eax                                      ;168.7
                                ; LOE eax edx
$B6$5:                          ; Preds $B6$9 $B6$4
        mov       ebx, 255                                      ;
        xor       ecx, ecx                                      ;
        
                                ; LOE eax edx ecx ebx
$B6$6:                          ; Preds $B6$8 $B6$5
$LN254:

;;; 	{
;;; 		c=0xff;
;;; 		for (k = 0; k < 5; k++)
;;; 		{
;;; 			if (keyboard[keys[m][k]])

        movzx     ebp, BYTE PTR ?keys@@4QAY04$$CBEA[eax+ecx]    ;173.17
$LN255:
        movzx     esi, BYTE PTR ?keyboard@@4PAEA[ebp]           ;173.8
$LN256:
        test      esi, esi                                      ;173.4
        je        $B6$8         ; Prob 50%                      ;173.4
                                ; LOE eax edx ecx ebx
$B6$7:                          ; Preds $B6$6
$LN257:

;;; 				c &= ~(1<<k);

        mov       ebp, 1                                        ;174.15
        shl       ebp, cl                                       ;174.15
        not       ebp                                           ;174.15
$LN258:
        and       ebx, ebp                                      ;174.5
        movzx     ebx, bl                                       ;174.5
                                ; LOE eax edx ecx ebx
$B6$8:                          ; Preds $B6$7 $B6$6
$LN259:
        add       ecx, 1                                        ;171.22
$LN260:
        cmp       ecx, 5                                        ;171.3
        jl        $B6$6         ; Prob 80%                      ;171.3
                                ; LOE eax edx ecx ebx
$B6$9:                          ; Preds $B6$8
$LN261:

;;; 		}
;;; 		speckeys[m]=c;

        mov       BYTE PTR ?speckeys@@3PAEA[edx], bl            ;176.3
$LN262:
        add       eax, 5                                        ;168.21
        add       edx, 1                                        ;168.21
$LN263:
        cmp       edx, 8                                        ;168.2
        jl        $B6$5         ; Prob 87%                      ;168.2
                                ; LOE eax edx
$B6$10:                         ; Preds $B6$9
$LN264:

;;; 	}
;;; 	}
;;; 
;;; 	//process into kempston keys
;;; 	//(000FUDLR, active high)
;;; 	kempston_keys = keyboard[VK_RIGHT]|(keyboard[VK_LEFT]<<1)|

        movzx     ecx, BYTE PTR ?keyboard@@4PAEA+39             ;182.18
$LN265:
        movzx     ebp, BYTE PTR ?keyboard@@4PAEA+37             ;182.38
$LN266:

;;; 					(keyboard[VK_DOWN]<<2)|(keyboard[VK_UP]<<3)|

        movzx     edx, BYTE PTR ?keyboard@@4PAEA+40             ;183.7
$LN267:
        movzx     eax, BYTE PTR ?keyboard@@4PAEA+38             ;183.30
$LN268:
        lea       ebx, DWORD PTR [ebp+ebp]                      ;182.57
        or        ebx, ecx                                      ;182.57
$LN269:
        mov       DWORD PTR [esp], ebp                          ;182.38
$LN270:

;;; 					(keyboard[VK_SPACE]<<4);

        movzx     ebp, BYTE PTR ?keyboard@@4PAEA+32             ;184.7
$LN271:
        lea       esi, DWORD PTR [edx+edx]                      ;183.26
        add       esi, esi                                      ;183.26
        or        ebx, esi                                      ;183.26
$LN272:
        lea       edi, DWORD PTR [eax+eax]                      ;183.47
        add       edi, edi                                      ;183.47
        add       edi, edi                                      ;183.47
        or        ebx, edi                                      ;183.47
$LN273:
        shl       ebp, 4                                        ;184.27
        or        ebx, ebp                                      ;184.27
$LN274:
        mov       BYTE PTR ?kempston_keys@@3EA, bl              ;182.2
$LN275:

;;; 
;;; 	//numeric pad
;;; 	if (keyboard[VK_NUMPAD1]) speckeys[0] &= ~(1<<0);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+97             ;187.6
$LN276:
        test      ebx, ebx                                      ;187.2
        je        $B6$12        ; Prob 50%                      ;187.2
                                ; LOE eax edx ecx
$B6$11:                         ; Preds $B6$10
$LN277:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;187.28
        and       ebx, -2                                       ;187.28
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;187.28
                                ; LOE eax edx ecx
$B6$12:                         ; Preds $B6$11 $B6$10
$LN278:

;;; 	if (keyboard[VK_NUMPAD2]) speckeys[0] &= ~(1<<1);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+98             ;188.6
$LN279:
        test      ebx, ebx                                      ;188.2
        je        $B6$14        ; Prob 50%                      ;188.2
                                ; LOE eax edx ecx
$B6$13:                         ; Preds $B6$12
$LN280:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;188.28
        and       ebx, -3                                       ;188.28
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;188.28
                                ; LOE eax edx ecx
$B6$14:                         ; Preds $B6$13 $B6$12
$LN281:

;;; 	if (keyboard[VK_NUMPAD3]) speckeys[0] &= ~(1<<2);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+99             ;189.6
$LN282:
        test      ebx, ebx                                      ;189.2
        je        $B6$16        ; Prob 50%                      ;189.2
                                ; LOE eax edx ecx
$B6$15:                         ; Preds $B6$14
$LN283:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;189.28
        and       ebx, -5                                       ;189.28
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;189.28
                                ; LOE eax edx ecx
$B6$16:                         ; Preds $B6$15 $B6$14
$LN284:

;;; 	if (keyboard[VK_NUMPAD4]) speckeys[0] &= ~(1<<3);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+100            ;190.6
$LN285:
        test      ebx, ebx                                      ;190.2
        je        $B6$18        ; Prob 50%                      ;190.2
                                ; LOE eax edx ecx
$B6$17:                         ; Preds $B6$16
$LN286:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;190.28
        and       ebx, -9                                       ;190.28
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;190.28
                                ; LOE eax edx ecx
$B6$18:                         ; Preds $B6$17 $B6$16
$LN287:

;;; 	if (keyboard[VK_NUMPAD5]) speckeys[0] &= ~(1<<4);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+101            ;191.6
$LN288:
        test      ebx, ebx                                      ;191.2
        je        $B6$20        ; Prob 50%                      ;191.2
                                ; LOE eax edx ecx
$B6$19:                         ; Preds $B6$18
$LN289:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;191.28
        and       ebx, -17                                      ;191.28
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;191.28
                                ; LOE eax edx ecx
$B6$20:                         ; Preds $B6$19 $B6$18
$LN290:

;;; 	if (keyboard[VK_NUMPAD6]) speckeys[1] &= ~(1<<4);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+102            ;192.6
$LN291:
        test      ebx, ebx                                      ;192.2
        je        $B6$22        ; Prob 50%                      ;192.2
                                ; LOE eax edx ecx
$B6$21:                         ; Preds $B6$20
$LN292:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;192.28
        and       ebx, -17                                      ;192.28
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;192.28
                                ; LOE eax edx ecx
$B6$22:                         ; Preds $B6$21 $B6$20
$LN293:

;;; 	if (keyboard[VK_NUMPAD7]) speckeys[1] &= ~(1<<3);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+103            ;193.6
$LN294:
        test      ebx, ebx                                      ;193.2
        je        $B6$24        ; Prob 50%                      ;193.2
                                ; LOE eax edx ecx
$B6$23:                         ; Preds $B6$22
$LN295:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;193.28
        and       ebx, -9                                       ;193.28
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;193.28
                                ; LOE eax edx ecx
$B6$24:                         ; Preds $B6$23 $B6$22
$LN296:

;;; 	if (keyboard[VK_NUMPAD8]) speckeys[1] &= ~(1<<2);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+104            ;194.6
$LN297:
        test      ebx, ebx                                      ;194.2
        je        $B6$26        ; Prob 50%                      ;194.2
                                ; LOE eax edx ecx
$B6$25:                         ; Preds $B6$24
$LN298:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;194.28
        and       ebx, -5                                       ;194.28
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;194.28
                                ; LOE eax edx ecx
$B6$26:                         ; Preds $B6$25 $B6$24
$LN299:

;;; 	if (keyboard[VK_NUMPAD9]) speckeys[1] &= ~(1<<1);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+105            ;195.6
$LN300:
        test      ebx, ebx                                      ;195.2
        je        $B6$28        ; Prob 50%                      ;195.2
                                ; LOE eax edx ecx
$B6$27:                         ; Preds $B6$26
$LN301:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;195.28
        and       ebx, -3                                       ;195.28
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;195.28
                                ; LOE eax edx ecx
$B6$28:                         ; Preds $B6$27 $B6$26
$LN302:

;;; 	if (keyboard[VK_NUMPAD0]) speckeys[1] &= ~(1<<0);

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+96             ;196.6
$LN303:
        test      ebx, ebx                                      ;196.2
        je        $B6$30        ; Prob 50%                      ;196.2
                                ; LOE eax edx ecx
$B6$29:                         ; Preds $B6$28
$LN304:
        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;196.28
        and       ebx, -2                                       ;196.28
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;196.28
                                ; LOE eax edx ecx
$B6$30:                         ; Preds $B6$29 $B6$28
$LN305:

;;; 
;;; 	//do some specials
;;; 	if (keyboard[VK_BACK])//delete

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+8              ;199.6
$LN306:
        test      ebx, ebx                                      ;199.2
        je        $B6$32        ; Prob 50%                      ;199.2
                                ; LOE eax edx ecx
$B6$31:                         ; Preds $B6$30
$LN307:

;;; 	{
;;; 		speckeys[1] &= ~1;

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;201.3
        and       ebx, -2                                       ;201.3
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;201.3
$LN308:

;;; 		speckeys[6] &= ~1;

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+6              ;202.3
        and       ebx, -2                                       ;202.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, bl               ;202.3
                                ; LOE eax edx ecx
$B6$32:                         ; Preds $B6$31 $B6$30
$LN309:

;;; 	}
;;; 	//"
;;; 	if (keyboard[VK_SHIFT] && keyboard[0xDE])

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+16             ;205.6
$LN310:
        test      ebx, ebx                                      ;205.2
        je        $B6$35        ; Prob 50%                      ;205.2
                                ; LOE eax edx ecx
$B6$33:                         ; Preds $B6$32
$LN311:
        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+222            ;205.28
$LN312:
        test      ebx, ebx                                      ;205.2
        je        $B6$35        ; Prob 50%                      ;205.2
                                ; LOE eax edx ecx
$B6$34:                         ; Preds $B6$33
$LN313:

;;; 	{
;;; 		speckeys[3] &= ~(1<<0);//P

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+3              ;207.3
        and       ebx, -2                                       ;207.3
        mov       BYTE PTR ?speckeys@@3PAEA+3, bl               ;207.3
$LN314:

;;; 		speckeys[7] &= ~(1<<1);//sym shift

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+7              ;208.3
        and       ebx, -3                                       ;208.3
        mov       BYTE PTR ?speckeys@@3PAEA+7, bl               ;208.3
$LN315:

;;; 		speckeys[6] |=  (1<<0);//no caps shift

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+6              ;209.3
        or        ebx, -255                                     ;209.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, bl               ;209.3
                                ; LOE eax edx ecx
$B6$35:                         ; Preds $B6$34 $B6$33 $B6$32
$LN316:

;;; 	}
;;; 	if (keyboard[0xBC])//comma

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+188            ;211.6
$LN317:
        test      ebx, ebx                                      ;211.2
        je        $B6$37        ; Prob 50%                      ;211.2
                                ; LOE eax edx ecx
$B6$36:                         ; Preds $B6$35
$LN318:

;;; 	{
;;; 		speckeys[7] &= ~(1<<3);//N

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+7              ;213.3
        and       ebx, -11                                      ;213.3
$LN319:

;;; 		speckeys[7] &= ~(1<<1);//sym shift

        mov       BYTE PTR ?speckeys@@3PAEA+7, bl               ;214.3
                                ; LOE eax edx ecx
$B6$37:                         ; Preds $B6$36 $B6$35
$LN320:

;;; 	}
;;; 	if (keyboard[0xBE])//full stop

        movzx     ebx, BYTE PTR ?keyboard@@4PAEA+190            ;216.6
$LN321:
        test      ebx, ebx                                      ;216.2
        je        $B6$39        ; Prob 50%                      ;216.2
                                ; LOE eax edx ecx
$B6$38:                         ; Preds $B6$37
$LN322:

;;; 	{
;;; 		speckeys[7] &= ~(1<<2);//M

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+7              ;218.3
        and       ebx, -7                                       ;218.3
$LN323:

;;; 		speckeys[7] &= ~(1<<1);//sym shift

        mov       BYTE PTR ?speckeys@@3PAEA+7, bl               ;219.3
                                ; LOE eax edx ecx
$B6$39:                         ; Preds $B6$38 $B6$37
$LN324:

;;; 	}
;;; 	//arrows
;;; 	if (keyboard[VK_LEFT])

        mov       ebx, DWORD PTR [esp]                          ;222.2
        test      ebx, ebx                                      ;222.2
        je        $B6$41        ; Prob 50%                      ;222.2
                                ; LOE eax edx ecx
$B6$40:                         ; Preds $B6$39
$LN325:

;;; 	{
;;; 		speckeys[6] &= ~1;

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+6              ;224.3
        and       ebx, -2                                       ;224.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, bl               ;224.3
$LN326:

;;; 		speckeys[0] &= ~(1<<4);

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA                ;225.3
        and       ebx, -17                                      ;225.3
        mov       BYTE PTR ?speckeys@@3PAEA, bl                 ;225.3
                                ; LOE eax edx ecx
$B6$41:                         ; Preds $B6$40 $B6$39
$LN327:

;;; 	}
;;; 	if (keyboard[VK_RIGHT])

        test      ecx, ecx                                      ;227.2
        je        $B6$43        ; Prob 50%                      ;227.2
                                ; LOE eax edx
$B6$42:                         ; Preds $B6$41
$LN328:

;;; 	{
;;; 		speckeys[6] &= ~1;

        movzx     ecx, BYTE PTR ?speckeys@@3PAEA+6              ;229.3
$LN329:

;;; 		speckeys[1] &= ~(1<<2);

        movzx     ebx, BYTE PTR ?speckeys@@3PAEA+1              ;230.3
$LN330:
        and       ecx, -2                                       ;229.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, cl               ;229.3
$LN331:
        and       ebx, -5                                       ;230.3
        mov       BYTE PTR ?speckeys@@3PAEA+1, bl               ;230.3
                                ; LOE eax edx
$B6$43:                         ; Preds $B6$42 $B6$41
$LN332:

;;; 	}
;;; 	if (keyboard[VK_UP])

        test      eax, eax                                      ;232.2
        je        $B6$45        ; Prob 50%                      ;232.2
                                ; LOE edx
$B6$44:                         ; Preds $B6$43
$LN333:

;;; 	{
;;; 		speckeys[6] &= ~1;

        movzx     eax, BYTE PTR ?speckeys@@3PAEA+6              ;234.3
$LN334:

;;; 		speckeys[1] &= ~(1<<3);

        movzx     ecx, BYTE PTR ?speckeys@@3PAEA+1              ;235.3
$LN335:
        and       eax, -2                                       ;234.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, al               ;234.3
$LN336:
        and       ecx, -9                                       ;235.3
        mov       BYTE PTR ?speckeys@@3PAEA+1, cl               ;235.3
                                ; LOE edx
$B6$45:                         ; Preds $B6$44 $B6$43
$LN337:

;;; 	}
;;; 	if (keyboard[VK_DOWN])

        test      edx, edx                                      ;237.2
        je        $B6$47        ; Prob 50%                      ;237.2
                                ; LOE
$B6$46:                         ; Preds $B6$45
$LN338:

;;; 	{
;;; 		speckeys[6] &= ~1;

        movzx     eax, BYTE PTR ?speckeys@@3PAEA+6              ;239.3
$LN339:

;;; 		speckeys[1] &= ~(1<<4);

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+1              ;240.3
$LN340:
        and       eax, -2                                       ;239.3
        mov       BYTE PTR ?speckeys@@3PAEA+6, al               ;239.3
$LN341:
        and       edx, -17                                      ;240.3
        mov       BYTE PTR ?speckeys@@3PAEA+1, dl               ;240.3
                                ; LOE
$B6$47:                         ; Preds $B6$46 $B6$45
$LN342:

;;; 	}
;;; return;

        pop       ecx                                           ;242.1
        pop       ebx                                           ;242.1
        pop       ebp                                           ;242.1
        pop       esi                                           ;242.1
        pop       edi                                           ;242.1
        ret                                                     ;242.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_kbd_message@@YAXIH@Z ENDP
.LN?process_kbd_message@@YAXIH@Z:
;?process_kbd_message@@YAXIH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_kbd_message@@YAXIH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?flush_keyboard@@YAXXZ
; -- Begin  ?flush_keyboard@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?flush_keyboard@@YAXXZ

?flush_keyboard@@YAXXZ	PROC NEAR
$B7$1:                          ; Preds $B7$0

;;; {

$LN343:
$LN344:

;;; 	memset(keyboard, 0, sizeof keyboard);

        push      256                                           ;139.2
        push      0                                             ;139.2
        push      OFFSET FLAT: ?keyboard@@4PAEA                 ;139.2
        call      __intel_fast_memset                           ;139.2
                                ; LOE ebx ebp esi edi
$B7$6:                          ; Preds $B7$1
        add       esp, 12                                       ;139.2
                                ; LOE ebx ebp esi edi
$B7$2:                          ; Preds $B7$6
$LN345:

;;; 	memset(speckeys, 0xff, sizeof speckeys);

        mov       edx, OFFSET FLAT: ?speckeys@@3PAEA            ;140.9
$LN346:
        mov       eax, -1                                       ;140.2
        mov       DWORD PTR [edx], eax                          ;140.2
        mov       DWORD PTR [edx+4], eax                        ;140.2
                                ; LOE ebx ebp esi edi
$B7$3:                          ; Preds $B7$2
$LN347:

;;; 	kempston_keys = 0;

        mov       BYTE PTR ?kempston_keys@@3EA, 0               ;141.2

;;; }

$LN348:
        ret                                                     ;142.1
        ALIGN     4
                                ; LOE
; mark_end;
?flush_keyboard@@YAXXZ ENDP
.LN?flush_keyboard@@YAXXZ:
;?flush_keyboard@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?flush_keyboard@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?WindowProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?WindowProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?WindowProc@@YGJPAUHWND__@@IIJ@Z

?WindowProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwnd): 92 + esp
; parameter 2(uMsg): 96 + esp
; parameter 3(wParam): 100 + esp
; parameter 4(lParam): 104 + esp
$B8$1:                          ; Preds $B8$0

;;; {

$LN349:
        push      esi                                           ;296.1
        push      ebp                                           ;296.1
        sub       esp, 80                                       ;296.1
$LN350:
        mov       edx, DWORD PTR [esp+96]                       ;295.18
$LN351:

;;; 	switch (uMsg)

        cmp       edx, 2                                        ;297.2
        je        $B8$80        ; Prob 25%                      ;297.2
                                ; LOE edx ebx edi
$B8$2:                          ; Preds $B8$1
        cmp       edx, 15                                       ;297.2
        jne       $B8$7         ; Prob 67%                      ;297.2
                                ; LOE edx ebx edi
$B8$3:                          ; Preds $B8$2
$LN352:

;;; 	{
;;; 		case WM_DESTROY:
;;; 			PostQuitMessage(0);
;;; 			quit = 1;
;;; 			break;
;;; 
;;; 		case WM_PAINT:
;;; 			{
;;; 			PAINTSTRUCT paint={0};

        mov       eax, DWORD PTR paint$9908$0$0$14+4            ;306.16
        mov       edx, DWORD PTR paint$9908$0$0$14+8            ;306.16
        mov       ecx, DWORD PTR paint$9908$0$0$14+12           ;306.16
        mov       ebp, DWORD PTR paint$9908$0$0$14+16           ;306.16
        mov       esi, DWORD PTR paint$9908$0$0$14+20           ;306.16
        mov       DWORD PTR [esp+20], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+24           ;306.16
        mov       DWORD PTR [esp+24], edx                       ;306.16
        mov       DWORD PTR [esp+28], ecx                       ;306.16
        mov       DWORD PTR [esp+32], ebp                       ;306.16
        mov       DWORD PTR [esp+36], esi                       ;306.16
        mov       DWORD PTR [esp+40], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+28           ;306.16
        mov       DWORD PTR [esp+44], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+32           ;306.16
        mov       DWORD PTR [esp+48], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+36           ;306.16
        mov       DWORD PTR [esp+52], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+40           ;306.16
        mov       DWORD PTR [esp+56], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+44           ;306.16
        mov       DWORD PTR [esp+60], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+48           ;306.16
        mov       DWORD PTR [esp+64], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+52           ;306.16
        mov       DWORD PTR [esp+68], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+56           ;306.16
        mov       DWORD PTR [esp+72], eax                       ;306.16
        mov       eax, DWORD PTR paint$9908$0$0$14+60           ;306.16
        mov       DWORD PTR [esp+76], eax                       ;306.16
$LN353:

;;; 			paint.hdc = (HDC)wParam;

        mov       eax, DWORD PTR [esp+100]                      ;307.4
        mov       DWORD PTR [esp+16], eax                       ;307.4
$LN354:

;;; 			if (GetUpdateRect(hwnd, &paint.rcPaint,TRUE))

        lea       eax, DWORD PTR [esp+24]                       ;308.29
$LN355:
        push      1                                             ;308.43
        push      eax                                           ;308.43
        mov       eax, DWORD PTR [esp+100]                      ;308.43
        push      eax                                           ;308.43
$LN356:
        call      DWORD PTR __imp__GetUpdateRect@12             ;308.8
                                ; LOE eax ebx edi
$B8$4:                          ; Preds $B8$3
$LN357:
        test      eax, eax                                      ;308.4
        je        $B8$82        ; Prob 78%                      ;308.4
                                ; LOE ebx edi
$B8$5:                          ; Preds $B8$4
$LN358:

;;; 			{
;;; 				BeginPaint(hwnd, &paint);

        lea       eax, DWORD PTR [esp+16]                       ;310.22
        push      eax                                           ;310.22
        mov       edx, DWORD PTR [esp+96]                       ;310.22
        push      edx                                           ;310.22
$LN359:
        call      DWORD PTR __imp__BeginPaint@8                 ;310.5
                                ; LOE ebx edi
$B8$6:                          ; Preds $B8$5
$LN360:

;;; 				EndPaint(hwnd, &paint);

        lea       eax, DWORD PTR [esp+16]                       ;311.21
        push      eax                                           ;311.21
        mov       edx, DWORD PTR [esp+96]                       ;311.21
        push      edx                                           ;311.21
$LN361:
        call      DWORD PTR __imp__EndPaint@8                   ;311.5
        jmp       $B8$82        ; Prob 100%                     ;311.5
                                ; LOE ebx edi
$B8$7:                          ; Preds $B8$2
$LN362:
        cmp       edx, 273                                      ;297.2
        jne       $B8$78        ; Prob 50%                      ;297.2
                                ; LOE edx ebx edi
$B8$8:                          ; Preds $B8$7
$LN363:

;;; 			}
;;; 			}
;;; 			break;
;;; 
;;; 		case WM_COMMAND:
;;; 			if (HIWORD(wParam) == 0)

        mov       eax, DWORD PTR [esp+100]                      ;317.8
        test      eax, -65536                                   ;317.8
$LN364:
        jne       $B8$82        ; Prob 50%                      ;317.4
                                ; LOE ebx edi
$B8$9:                          ; Preds $B8$8
$LN365:

;;; 			{
;;; 				//menu message
;;; 				switch (LOWORD(wParam))

        mov       eax, DWORD PTR [esp+100]                      ;320.13
        movzx     eax, ax                                       ;320.13
$LN366:
        lea       edx, DWORD PTR [eax-40001]                    ;320.5
        cmp       edx, 17                                       ;320.5
        ja        $B8$82        ; Prob 50%                      ;320.5
                                ; LOE eax ebx edi
$B8$10:                         ; Preds $B8$9
        mov       eax, DWORD PTR $$1$$TPKT$15_0$0$14[0+eax*4-160004] ;320.5
        jmp       eax                                           ;320.5
                                ; LOE ebx edi
$$1$15_0$TAG$9c52$0$14::
$B8$12:                         ; Preds $B8$10
$LN367:

;;; 				{
;;; 					//file menu
;;; 					case ID_FILEMENU_LOAD:
;;; 						{
;;; 						START_REGS *start_regs;
;;; 						set_wait_cursor();
;;; 						if (start_regs=load())
;;; 						{
;;; 							machine->emulate_start_game(start_regs);
;;; 							disassemble_plain();
;;; 						}
;;; 						unset_wait_cursor();
;;; 						}
;;; 						break;
;;; 					case ID_FILEMENU_LOADTAPE:
;;; 						set_wait_cursor();
;;; 						load_tape();
;;; 						unset_wait_cursor();
;;; 						break;
;;; 
;;; 					case ID_FILEMENU_SAVE:
;;; 						save();
;;; 						break;
;;; 					case ID_FILEMENU_EXIT:
;;; 						quit = 1;
;;; 						break;
;;; 
;;; 					//options menu
;;; 					case ID_OPTIONS_16K:
;;; 						machine->reinit_machine(SPEC_16K);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_48K:
;;; 						machine->reinit_machine(SPEC_48K);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_128K:
;;; 						machine->reinit_machine(SPEC_128K);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_PLUS2:
;;; 						machine->reinit_machine(SPEC_PLUS2);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_PLUS2A:
;;; 						machine->reinit_machine(SPEC_PLUS2A);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_PLUS3:
;;; 						machine->reinit_machine(SPEC_PLUS3);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 					case ID_OPTIONS_NONE:
;;; 						machine->reinit_machine(SPEC_48K);
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 						break;
;;; 
;;; 					//view menu
;;; 					case ID_VIEW_STARTUP:
;;; 						show_startup();
;;; 						break;
;;; 
;;; 					case ID_VIEW_TAPEINFO:
;;; 						machine->show_tape_info();

        mov       eax, DWORD PTR ?machine@@3PAVMACHINE@@A       ;391.7
$LN368:
        mov       ecx, DWORD PTR [eax+580]                      ;391.16
        test      ecx, ecx                                      ;391.16
        je        $B8$82        ; Prob 33%                      ;391.16
                                ; LOE ecx ebx edi
$B8$13:                         ; Preds $B8$12
        call      ?show_tape_info@TAPE@@QAEXXZ                  ;391.16
        jmp       $B8$82        ; Prob 100%                     ;391.16
                                ; LOE ebx edi
$$1$15_0$TAG$9c51$0$14::
$B8$15:                         ; Preds $B8$10
$LN369:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;370.16
$LN370:
        push      4                                             ;370.31
$LN371:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;370.16
                                ; LOE ebx edi
$B8$16:                         ; Preds $B8$15
$LN372:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;371.16
$LN373:
        push      0                                             ;371.30
$LN374:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;371.16
                                ; LOE ebx edi
$B8$17:                         ; Preds $B8$16
$LN375:
        call      ?update_display@@YAXXZ                        ;372.7
        jmp       $B8$82        ; Prob 100%                     ;372.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c50$0$14::
$B8$19:                         ; Preds $B8$10
$LN376:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;350.16
$LN377:
        push      0                                             ;350.31
$LN378:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;350.16
                                ; LOE ebx edi
$B8$20:                         ; Preds $B8$19
$LN379:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;351.16
$LN380:
        push      0                                             ;351.30
$LN381:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;351.16
                                ; LOE ebx edi
$B8$21:                         ; Preds $B8$20
$LN382:
        call      ?update_display@@YAXXZ                        ;352.7
        jmp       $B8$82        ; Prob 100%                     ;352.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c4f$0$14::
$B8$23:                         ; Preds $B8$10
$LN383:
        call      ?set_wait_cursor@@YAXXZ                       ;336.7
                                ; LOE ebx edi
$B8$24:                         ; Preds $B8$23
$LN384:
        call      ?load_tape@@YAHXZ                             ;337.7
                                ; LOE ebx edi
$B8$25:                         ; Preds $B8$24
$LN385:
        call      ?unset_wait_cursor@@YAXXZ                     ;338.7
        jmp       $B8$82        ; Prob 100%                     ;338.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c4e$0$14::
$B8$27:                         ; Preds $B8$10
$LN386:

;;; 						break;
;;; 
;;; 					case ID_EMULATE_GO:
;;; 						update_display();
;;; 						machine->set_emulating(EMU_RUN);
;;; 						SetFocus(emu_window);
;;; 						break;
;;; 
;;; 					//help menu
;;; 					case ID_HELP_ABOUT:
;;; 						MessageBox(NULL,	"Speccy Decompiler\n"
;;; 											"(C) Copyright Jim Shaw 2002-2004\n"
;;; 											"All Rights Reserved.\n",
;;; 											"About", MB_OK);
;;; 						break;
;;; 
;;; 					//popup menu
;;; 					case ID_POPUP_BREAKPOINT:
;;; 						{
;;; 						int start, end;
;;; 						int line;
;;; 						
;;; 						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);
;;; 						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);
;;; 						if (toggle_breakpoint_line(line)==0)
;;; 							set_breakpoint_line(line);
;;; 						}
;;; 						break;
;;; 
;;; 					case ID_POPUP_SETPC:
;;; 						{
;;; 						int start, end;
;;; 						int line;
;;; 						
;;; 						SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_GETSEL, (WPARAM)&start, (LPARAM)&end);

        lea       edx, DWORD PTR [esp+12]                       ;426.71
$LN387:
        lea       eax, DWORD PTR [esp+8]                        ;426.87
        push      eax                                           ;426.87
        push      edx                                           ;426.87
        push      176                                           ;426.87
        push      1000                                          ;426.87
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;426.87
$LN388:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;426.7
                                ; LOE ebx edi
$B8$28:                         ; Preds $B8$27
$LN389:

;;; 						line = (int)SendDlgItemMessage(dis_dialog, IDC_LISTING, EM_LINEFROMCHAR, start, 0);

        push      0                                             ;427.87
        push      DWORD PTR [esp+16]                            ;427.87
        push      201                                           ;427.87
        push      1000                                          ;427.87
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;427.87
$LN390:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;427.19
                                ; LOE eax ebx edi
$B8$101:                        ; Preds $B8$28
        mov       esi, eax                                      ;427.19
                                ; LOE ebx esi edi
$B8$29:                         ; Preds $B8$101
$LN391:

;;; 						{
;;; 						REG_PACK *regs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;429.24
                                ; LOE eax ebx esi edi
$B8$102:                        ; Preds $B8$29
        mov       ebp, eax                                      ;429.24
                                ; LOE ebx ebp esi edi
$B8$30:                         ; Preds $B8$102
$LN392:
        push      esi                                           ;427.19
$LN393:

;;; 						regs->pc = get_pc_entry(line);

        call      ?get_pc_entry@@YAGI@Z                         ;430.18
                                ; LOE eax ebx ebp edi
$B8$103:                        ; Preds $B8$30
        pop       ecx                                           ;430.18
                                ; LOE eax ebx ebp edi
$B8$31:                         ; Preds $B8$103
$LN394:
        mov       WORD PTR [ebp+10], ax                         ;430.7
        jmp       $B8$82        ; Prob 100%                     ;430.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c4d$0$14::
$B8$33:                         ; Preds $B8$10
$LN395:
        lea       edx, DWORD PTR [esp+4]                        ;414.71
$LN396:
        lea       eax, DWORD PTR [esp]                          ;414.87
        push      eax                                           ;414.87
        push      edx                                           ;414.87
        push      176                                           ;414.87
        push      1000                                          ;414.87
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;414.87
$LN397:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;414.7
                                ; LOE ebx edi
$B8$34:                         ; Preds $B8$33
$LN398:
        push      0                                             ;415.87
        push      DWORD PTR [esp+8]                             ;415.87
        push      201                                           ;415.87
        push      1000                                          ;415.87
        push      DWORD PTR ?dis_dialog@@3PAUHWND__@@A          ;415.87
$LN399:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;415.19
                                ; LOE eax ebx edi
$B8$104:                        ; Preds $B8$34
        mov       ebp, eax                                      ;415.19
                                ; LOE ebx ebp edi
$B8$35:                         ; Preds $B8$104
        push      ebp                                           ;415.19
$LN400:
        call      ?toggle_breakpoint_line@@YAHI@Z               ;416.11
                                ; LOE eax ebx ebp edi
$B8$105:                        ; Preds $B8$35
        pop       ecx                                           ;416.11
                                ; LOE eax ebx ebp edi
$B8$36:                         ; Preds $B8$105
$LN401:
        test      eax, eax                                      ;416.7
        jne       $B8$82        ; Prob 78%                      ;416.7
                                ; LOE ebx ebp edi
$B8$37:                         ; Preds $B8$36
$LN402:
        push      ebp                                           ;415.19
$LN403:
        call      ?set_breakpoint_line@@YAXI@Z                  ;417.8
                                ; LOE ebx edi
$B8$106:                        ; Preds $B8$37
        pop       ecx                                           ;417.8
        jmp       $B8$82        ; Prob 100%                     ;417.8
                                ; LOE ebx edi
$$1$15_0$TAG$9c4c$0$14::
$B8$39:                         ; Preds $B8$10
$LN404:
        call      ?update_display@@YAXXZ                        ;395.7
                                ; LOE ebx edi
$B8$40:                         ; Preds $B8$39
$LN405:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;396.16
$LN406:
        push      1                                             ;396.30
$LN407:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;396.16
                                ; LOE ebx edi
$B8$41:                         ; Preds $B8$40
$LN408:
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;397.16
$LN409:
        call      DWORD PTR __imp__SetFocus@4                   ;397.7
        jmp       $B8$82        ; Prob 100%                     ;397.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c4b$0$14::
$B8$43:                         ; Preds $B8$10
$LN410:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;380.16
$LN411:
        push      1                                             ;380.31
$LN412:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;380.16
                                ; LOE ebx edi
$B8$44:                         ; Preds $B8$43
$LN413:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;381.16
$LN414:
        push      0                                             ;381.30
$LN415:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;381.16
                                ; LOE ebx edi
$B8$45:                         ; Preds $B8$44
$LN416:
        call      ?update_display@@YAXXZ                        ;382.7
        jmp       $B8$82        ; Prob 100%                     ;382.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c4a$0$14::
$B8$47:                         ; Preds $B8$10
$LN417:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;375.16
$LN418:
        push      5                                             ;375.31
$LN419:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;375.16
                                ; LOE ebx edi
$B8$48:                         ; Preds $B8$47
$LN420:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;376.16
$LN421:
        push      0                                             ;376.30
$LN422:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;376.16
                                ; LOE ebx edi
$B8$49:                         ; Preds $B8$48
$LN423:
        call      ?update_display@@YAXXZ                        ;377.7
        jmp       $B8$82        ; Prob 100%                     ;377.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c49$0$14::
$B8$51:                         ; Preds $B8$10
$LN424:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;365.16
$LN425:
        push      3                                             ;365.31
$LN426:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;365.16
                                ; LOE ebx edi
$B8$52:                         ; Preds $B8$51
$LN427:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;366.16
$LN428:
        push      0                                             ;366.30
$LN429:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;366.16
                                ; LOE ebx edi
$B8$53:                         ; Preds $B8$52
$LN430:
        call      ?update_display@@YAXXZ                        ;367.7
        jmp       $B8$82        ; Prob 100%                     ;367.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c47$0$14::
$B8$56:                         ; Preds $B8$10
$LN431:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;360.16
$LN432:
        push      2                                             ;360.31
$LN433:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;360.16
                                ; LOE ebx edi
$B8$57:                         ; Preds $B8$56
$LN434:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;361.16
$LN435:
        push      0                                             ;361.30
$LN436:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;361.16
                                ; LOE ebx edi
$B8$58:                         ; Preds $B8$57
$LN437:
        call      ?update_display@@YAXXZ                        ;362.7
        jmp       $B8$82        ; Prob 100%                     ;362.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c46$0$14::
$B8$60:                         ; Preds $B8$10
$LN438:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;355.16
$LN439:
        push      1                                             ;355.31
$LN440:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;355.16
                                ; LOE ebx edi
$B8$61:                         ; Preds $B8$60
$LN441:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;356.16
$LN442:
        push      0                                             ;356.30
$LN443:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;356.16
                                ; LOE ebx edi
$B8$62:                         ; Preds $B8$61
$LN444:
        call      ?update_display@@YAXXZ                        ;357.7
        jmp       $B8$82        ; Prob 100%                     ;357.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c45$0$14::
$B8$64:                         ; Preds $B8$10
$LN445:
        call      ?show_startup@@YAXXZ                          ;387.7
        jmp       $B8$82        ; Prob 100%                     ;387.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c44$0$14::
$B8$66:                         ; Preds $B8$10
$LN446:
        xor       eax, eax                                      ;402.7
$LN447:
        push      eax                                           ;405.21
        push      OFFSET FLAT: ??_C@_05A@About?$AA@             ;405.21
        push      OFFSET FLAT: ??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@ ;405.21
        push      eax                                           ;405.21
$LN448:
        call      DWORD PTR __imp__MessageBoxA@16               ;402.7
        jmp       $B8$82        ; Prob 100%                     ;402.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c43$0$14::
$B8$68:                         ; Preds $B8$10
$LN449:
        mov       DWORD PTR ?quit@@4HA, 1                       ;345.7
        jmp       $B8$82        ; Prob 100%                     ;345.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c42$0$14::
$B8$70:                         ; Preds $B8$10
$LN450:
        call      ?save@@YAXXZ                                  ;342.7
        jmp       $B8$82        ; Prob 100%                     ;342.7
                                ; LOE ebx edi
$$1$15_0$TAG$9c41$0$14::
$B8$72:                         ; Preds $B8$10
$LN451:
        call      ?set_wait_cursor@@YAXXZ                       ;326.7
                                ; LOE ebx edi
$B8$73:                         ; Preds $B8$72
$LN452:
        call      ?load@@YAPAUSTART_REGS@@XZ                    ;327.22
                                ; LOE eax ebx edi
$B8$74:                         ; Preds $B8$73
$LN453:
        test      eax, eax                                      ;327.7
        je        $B8$77        ; Prob 33%                      ;327.7
                                ; LOE eax ebx edi
$B8$75:                         ; Preds $B8$74
$LN454:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;329.17
$LN455:
        push      eax                                           ;327.22
$LN456:
        call      ?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z ;329.17
                                ; LOE ebx edi
$B8$76:                         ; Preds $B8$75
$LN457:
        call      ?disassemble_plain@@YAXXZ                     ;330.8
                                ; LOE ebx edi
$B8$77:                         ; Preds $B8$76 $B8$74
$LN458:
        call      ?unset_wait_cursor@@YAXXZ                     ;332.7
        jmp       $B8$82        ; Prob 100%                     ;332.7
                                ; LOE ebx edi
$B8$78:                         ; Preds $B8$7
$LN459:
        push      DWORD PTR [esp+104]                           ;296.1
        mov       eax, DWORD PTR [esp+104]                      ;296.1
        push      eax                                           ;296.1
        push      edx                                           ;296.1
        mov       edx, DWORD PTR [esp+104]                      ;296.1
        push      edx                                           ;296.1
$LN460:

;;; 						}
;;; 						}
;;; 						break;
;;; 
;;; 				}
;;; 			}
;;; 			break;
;;; 
;;; 		default:
;;; 			return DefWindowProc(hwnd, uMsg, wParam, lParam);

        call      DWORD PTR __imp__DefWindowProcA@16            ;440.11
                                ; LOE eax ebx edi
$B8$79:                         ; Preds $B8$78
        add       esp, 80                                       ;440.11
        pop       ebp                                           ;440.11
        pop       esi                                           ;440.11
        ret       16                                            ;440.11
                                ; LOE
$B8$80:                         ; Preds $B8$1
$LN461:
        push      0                                             ;300.20
$LN462:
        call      DWORD PTR __imp__PostQuitMessage@4            ;300.4
                                ; LOE ebx edi
$B8$81:                         ; Preds $B8$80
$LN463:
        mov       DWORD PTR ?quit@@4HA, 1                       ;301.4
                                ; LOE ebx edi
$$1$15_0$TAG$DEFAULT$0$14::
$B8$82:                         ; Preds $B8$77 $B8$70 $B8$66 $B8$64 $B8$62
                                ;       $B8$58 $B8$10 $B8$53 $B8$49 $B8$45
                                ;       $B8$41 $B8$25 $B8$21 $B8$17 $B8$13
                                ;       $B8$6 $B8$106 $B8$36 $B8$12 $B8$31
                                ;       $B8$68 $B8$9 $B8$8 $B8$81 $B8$4
                                ;      
$LN464:

;;; 	}
;;; return 0;

        xor       eax, eax                                      ;442.8
        add       esp, 80                                       ;442.8
        pop       ebp                                           ;442.8
        pop       esi                                           ;442.8
        ret       16                                            ;442.8
        ALIGN     4
                                ; LOE
; mark_end;
?WindowProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?WindowProc@@YGJPAUHWND__@@IIJ@Z:
;?WindowProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$15_0$0$14	DD	OFFSET FLAT: $$1$15_0$TAG$9c41$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c42$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c43$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c44$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c45$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c46$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c47$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c49$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4a$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4b$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4c$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4d$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4e$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c4f$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c50$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c51$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$9c52$0$14
	DD 6 DUP (0)	; pad
paint$9908$0$0$14	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DB 0
	ORG $+30
	DB	0
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?WindowProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_wait_cursor@@YAXXZ
; -- Begin  ?set_wait_cursor@@YAXXZ
; mark_begin;
       ALIGN     4

?set_wait_cursor@@YAXXZ	PROC NEAR PRIVATE
$B9$1:                          ; Preds $B9$0

;;; {

$LN465:
$LN466:

;;; 	old_cursor = SetCursor(hourglass);

        push      DWORD PTR ?hourglass@@4PAUHICON__@@A          ;106.25
$LN467:
        call      DWORD PTR __imp__SetCursor@4                  ;106.15
                                ; LOE eax ebx ebp esi edi
$B9$2:                          ; Preds $B9$1
$LN468:
        mov       DWORD PTR ?old_cursor@@4PAUHICON__@@A, eax    ;106.2

;;; }

$LN469:
        ret                                                     ;107.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_wait_cursor@@YAXXZ ENDP
.LN?set_wait_cursor@@YAXXZ:
;?set_wait_cursor@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_wait_cursor@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?unset_wait_cursor@@YAXXZ
; -- Begin  ?unset_wait_cursor@@YAXXZ
; mark_begin;
       ALIGN     4

?unset_wait_cursor@@YAXXZ	PROC NEAR PRIVATE
$B10$1:                         ; Preds $B10$0

;;; {

$LN470:
$LN471:

;;; 	SetCursor(old_cursor);

        push      DWORD PTR ?old_cursor@@4PAUHICON__@@A         ;114.12
$LN472:
        call      DWORD PTR __imp__SetCursor@4                  ;114.2
                                ; LOE ebx ebp esi edi
$B10$2:                         ; Preds $B10$1

;;; }

$LN473:
        ret                                                     ;115.1
        ALIGN     4
                                ; LOE
; mark_end;
?unset_wait_cursor@@YAXXZ ENDP
.LN?unset_wait_cursor@@YAXXZ:
;?unset_wait_cursor@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?unset_wait_cursor@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z

?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 20 + esp
; parameter 2(uMsg): 24 + esp
; parameter 3(wParam): 28 + esp
; parameter 4(lParam): 32 + esp
$B11$1:                         ; Preds $B11$0

;;; {

$LN474:
        push      edi                                           ;451.1
        push      esi                                           ;451.1
        sub       esp, 8                                        ;451.1
$LN475:
        mov       edi, DWORD PTR [esp+24]                       ;450.18
$LN476:

;;; 	LRESULT result;
;;; 
;;; 	switch (uMsg)

        cmp       edi, 20                                       ;454.2
        jne       $B11$3        ; Prob 50%                      ;454.2
                                ; LOE ebx ebp edi
$B11$2:                         ; Preds $B11$1
$LN477:

;;; 	{
;;; 		case WM_ERASEBKGND:
;;; 			return 1;

        mov       eax, 1                                        ;457.11
        add       esp, 8                                        ;457.11
        pop       esi                                           ;457.11
        pop       edi                                           ;457.11
        ret       16                                            ;457.11
                                ; LOE
$B11$3:                         ; Preds $B11$1
$LN478:
        mov       eax, DWORD PTR [esp+32]                       ;451.1
        push      eax                                           ;451.1
        push      DWORD PTR [esp+32]                            ;451.1
        push      edi                                           ;451.1
        mov       edx, DWORD PTR [esp+32]                       ;451.1
        push      edx                                           ;451.1
        push      DWORD PTR ?old_richedit_drop_proc@@4P6GJPAUHWND__@@IIJ@ZA ;451.1
$LN479:

;;; 
;;; //		case WM_CUT:
;;; //		case WM_COPY:
;;; //		case WM_PASTE:
;;; //			return 0;
;;; //			break;
;;; 
;;; 	}
;;; 
;;; 	result = CallWindowProc(old_richedit_drop_proc, hwndDlg, uMsg, wParam, lParam);

        call      DWORD PTR __imp__CallWindowProcA@20           ;467.11
                                ; LOE eax ebx ebp edi
$B11$12:                        ; Preds $B11$3
        mov       esi, eax                                      ;467.11
                                ; LOE ebx ebp esi edi
$B11$4:                         ; Preds $B11$12
$LN480:

;;; 
;;; 	switch (uMsg)

        cmp       edi, 516                                      ;469.2
        jne       $B11$8        ; Prob 50%                      ;469.2
                                ; LOE ebx ebp esi
$B11$5:                         ; Preds $B11$4
$LN481:

;;; 	{
;;; 		/*
;;; 		case WM_KEYDOWN:
;;; 			switch (wParam)
;;; 			{
;;; 				case VK_DELETE:
;;; 					colour_it_fast(TRUE);
;;; 					break;
;;; 				default:
;;; 					map_fn_keys(wParam);
;;; 			}
;;; 			break;
;;; 
;;; 		case WM_CHAR:
;;; 			colour_it_fast(TRUE);
;;; 			break;
;;; 		*/
;;; 		case WM_RBUTTONDOWN:
;;; 			{
;;; 			POINT p;
;;; 			p.x = LOWORD(lParam);

        mov       edx, DWORD PTR [esp+32]                       ;490.10
$LN482:

;;; 			p.y = HIWORD(lParam);

        mov       edi, DWORD PTR [esp+32]                       ;491.10
$LN483:
        movzx     ecx, dx                                       ;490.10
$LN484:
        mov       DWORD PTR [esp], ecx                          ;490.4
$LN485:
        shr       edi, 16                                       ;491.10
$LN486:
        mov       DWORD PTR [esp+4], edi                        ;491.4
$LN487:

;;; 			ClientToScreen(hwndDlg, &p);

        lea       edx, DWORD PTR [esp]                          ;492.28
        push      edx                                           ;492.28
        mov       edx, DWORD PTR [esp+24]                       ;492.28
        push      edx                                           ;492.28
$LN488:
        call      DWORD PTR __imp__ClientToScreen@8             ;492.4
                                ; LOE ebx ebp esi
$B11$6:                         ; Preds $B11$5
$LN489:

;;; 			//SendMessage(NULL, WM_LBUTTONDOWN, MK_LBUTTON, (p.y<<16)|p.x);
;;; 			TrackPopupMenu(GetSubMenu(popup_menu,0), TPM_CENTERALIGN|TPM_TOPALIGN|TPM_RIGHTBUTTON, p.x, p.y, 0, dis_window, NULL);

        push      0                                             ;494.41
        push      DWORD PTR ?popup_menu@@4PAUHMENU__@@A         ;494.41
$LN490:
        call      DWORD PTR __imp__GetSubMenu@8                 ;494.19
                                ; LOE eax ebx ebp esi
$B11$7:                         ; Preds $B11$6
$LN491:
        xor       edx, edx                                      ;494.4
$LN492:
        push      edx                                           ;494.116
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;494.116
        push      edx                                           ;494.116
        push      DWORD PTR [esp+16]                            ;494.116
        push      DWORD PTR [esp+16]                            ;494.116
        push      6                                             ;494.116
        push      eax                                           ;494.116
$LN493:
        call      DWORD PTR __imp__TrackPopupMenu@28            ;494.4
                                ; LOE ebx ebp esi
$B11$8:                         ; Preds $B11$7 $B11$4
$LN494:
        mov       eax, esi                                      ;467.11
$LN495:

;;; 			}
;;; 			break;
;;; 
;;; 	}
;;; 
;;; return result;

        add       esp, 8                                        ;500.8
        pop       esi                                           ;500.8
        pop       edi                                           ;500.8
        ret       16                                            ;500.8
        ALIGN     4
                                ; LOE
; mark_end;
?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z:
;?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?DialogProc@@YGJPAUHWND__@@IIJ@Z
; -- Begin  ?DialogProc@@YGJPAUHWND__@@IIJ@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?DialogProc@@YGJPAUHWND__@@IIJ@Z

?DialogProc@@YGJPAUHWND__@@IIJ@Z	PROC NEAR
; parameter 1(hwndDlg): 140 + esp
; parameter 2(uMsg): 144 + esp
; parameter 3(wParam): 148 + esp
; parameter 4(lParam): 152 + esp
$B12$1:                         ; Preds $B12$0

;;; {

$LN496:
        push      edi                                           ;521.1
        push      esi                                           ;521.1
        push      ebx                                           ;521.1
        sub       esp, 124                                      ;521.1
$LN497:
        mov       ebx, DWORD PTR [esp+140]                      ;520.18
        mov       eax, DWORD PTR [esp+144]                      ;520.18
$LN498:

;;; 
;;; 	lParam;
;;; 
;;; 	switch (uMsg)

        cmp       eax, 272                                      ;525.2
        je        $B12$10       ; Prob 25%                      ;525.2
                                ; LOE eax ebx ebp
$B12$2:                         ; Preds $B12$1
        cmp       eax, 15                                       ;525.2
        jne       $B12$7        ; Prob 67%                      ;525.2
                                ; LOE eax ebx ebp
$B12$3:                         ; Preds $B12$2
$LN499:

;;; 	{
;;; 		case WM_INITDIALOG:
;;; 			{
;;; 			CHARFORMAT charfmt;
;;; 
;;; 			charfmt.cbSize = sizeof(CHARFORMAT);
;;; 			charfmt.dwMask = CFM_CHARSET|CFM_FACE|CFM_SIZE;
;;; 			charfmt.dwEffects = 0;
;;; 			charfmt.yHeight = 8*20;
;;; 			charfmt.yOffset = 0;
;;; 			charfmt.crTextColor = 0;
;;; 			charfmt.bCharSet = ANSI_CHARSET;
;;; 			charfmt.bPitchAndFamily = 0;
;;; 			strcpy(charfmt.szFaceName, "Courier New");
;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_LISTING, EM_SETCHARFORMAT, (WPARAM)SCF_ALL, (LPARAM)&charfmt);
;;; 
;;; 			SendDlgItemMessage(hwndDlg, IDC_LISTING, WM_SETTEXT, 0, (LPARAM)"");
;;; 			SendDlgItemMessage(hwndDlg, IDC_LISTING, EM_EXLIMITTEXT, 0, 512*1024);
;;; 			}
;;; 			return 0;
;;; 
;;; 		case WM_PAINT:
;;; 			{
;;; 			PAINTSTRUCT paint={0};

        mov       eax, DWORD PTR paint$9927$0$0$18+4            ;550.16
        mov       edx, DWORD PTR paint$9927$0$0$18+8            ;550.16
        mov       ecx, DWORD PTR paint$9927$0$0$18+12           ;550.16
        mov       esi, DWORD PTR paint$9927$0$0$18+16           ;550.16
        mov       edi, DWORD PTR paint$9927$0$0$18+20           ;550.16
        mov       DWORD PTR [esp+4], eax                        ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+24           ;550.16
        mov       DWORD PTR [esp+8], edx                        ;550.16
        mov       DWORD PTR [esp+12], ecx                       ;550.16
        mov       DWORD PTR [esp+16], esi                       ;550.16
        mov       DWORD PTR [esp+20], edi                       ;550.16
        mov       DWORD PTR [esp+24], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+28           ;550.16
        mov       DWORD PTR [esp+28], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+32           ;550.16
        mov       DWORD PTR [esp+32], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+36           ;550.16
        mov       DWORD PTR [esp+36], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+40           ;550.16
        mov       DWORD PTR [esp+40], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+44           ;550.16
        mov       DWORD PTR [esp+44], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+48           ;550.16
        mov       DWORD PTR [esp+48], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+52           ;550.16
        mov       DWORD PTR [esp+52], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+56           ;550.16
        mov       DWORD PTR [esp+56], eax                       ;550.16
        mov       eax, DWORD PTR paint$9927$0$0$18+60           ;550.16
        mov       DWORD PTR [esp+60], eax                       ;550.16
$LN500:

;;; 			int e;
;;; 			paint.hdc = (HDC)wParam;

        mov       eax, DWORD PTR [esp+148]                      ;552.4
        mov       DWORD PTR [esp], eax                          ;552.4
$LN501:

;;; 			e;
;;; 			if (GetUpdateRect(hwndDlg, &paint.rcPaint,TRUE))

        lea       eax, DWORD PTR [esp+8]                        ;554.32
$LN502:
        push      1                                             ;554.46
        push      eax                                           ;554.46
        push      ebx                                           ;554.46
$LN503:
        call      DWORD PTR __imp__GetUpdateRect@12             ;554.8
                                ; LOE eax ebx ebp
$B12$4:                         ; Preds $B12$3
$LN504:
        test      eax, eax                                      ;554.4
        je        $B12$9        ; Prob 78%                      ;554.4
                                ; LOE ebx ebp
$B12$5:                         ; Preds $B12$4
$LN505:

;;; 			{
;;; 				BeginPaint(hwndDlg, &paint);

        lea       eax, DWORD PTR [esp]                          ;556.25
        push      eax                                           ;556.25
        push      ebx                                           ;556.25
$LN506:
        call      DWORD PTR __imp__BeginPaint@8                 ;556.5
                                ; LOE ebx ebp
$B12$6:                         ; Preds $B12$5
$LN507:

;;; 
;;; 				EndPaint(hwndDlg, &paint);

        lea       eax, DWORD PTR [esp]                          ;558.24
        push      eax                                           ;558.24
        push      ebx                                           ;558.24
$LN508:
        call      DWORD PTR __imp__EndPaint@8                   ;558.5
        jmp       $B12$9        ; Prob 100%                     ;558.5
                                ; LOE ebp
$B12$7:                         ; Preds $B12$2
$LN509:
        cmp       eax, 273                                      ;525.2
        jne       $B12$9        ; Prob 50%                      ;525.2
                                ; LOE ebx ebp
$B12$8:                         ; Preds $B12$7
$LN510:

;;; 			}
;;; 			}
;;; 			break;
;;; 
;;; 		case WM_COMMAND:
;;; 			//button message
;;; 			switch (LOWORD(wParam))

        mov       eax, DWORD PTR [esp+148]                      ;565.12
        movzx     eax, ax                                       ;565.12
$LN511:
        test      eax, eax                                      ;565.4
        jg        $B12$15       ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$9:                         ; Preds $B12$78 $B12$77 $B12$75 $B12$73 $B12$71
                                ;       $B12$70 $B12$69 $B12$67 $B12$64 $B12$61
                                ;       $B12$56 $B12$54 $B12$49 $B12$48 $B12$46
                                ;       $B12$6 $B12$104 $B12$103 $B12$101 $B12$100
                                ;       $B12$99 $B12$98 $B12$8 $B12$17 $B12$18
                                ;       $B12$19 $B12$20 $B12$21 $B12$22 $B12$23
                                ;       $B12$24 $B12$25 $B12$72 $B12$74 $B12$76
                                ;       $B12$16 $B12$47 $B12$4 $B12$7
$LN512:

;;; 			{
;;; 				case IDOK:
;;; 				case IDCANCEL:
;;; 					quit = 1;
;;; 					break;
;;; 
;;; 				case IDC_CODE:
;;; 					get_name();
;;; 					tag(TYP_CODE);
;;; 					break;
;;; 
;;; 				case IDC_DATAB:
;;; 					get_name();
;;; 					tag(TYP_DATAB);
;;; 					break;
;;; 
;;; 				case IDC_DATAW:
;;; 					get_name();
;;; 					tag(TYP_DATAW);
;;; 					break;
;;; 
;;; 				case IDC_ARRAYB:
;;; 					get_name();
;;; 					tag(TYP_ARRAYB);
;;; 					break;
;;; 
;;; 				case IDC_ARRAYW:
;;; 					get_name();
;;; 					tag(TYP_ARRAYW);
;;; 					break;
;;; 
;;; 				case IDC_SCREEN:
;;; 					get_name();
;;; 					//gfx_dialog(0,1,1);
;;; 					tag(TYP_SCREEN);
;;; 					break;
;;; 
;;; 				case IDC_SPRITE:
;;; 					get_name();
;;; 					//gfx_dialog(0,1,1);
;;; 					tag(TYP_SPRITE);
;;; 					break;
;;; 
;;; 				case IDC_CHAR:
;;; 					get_name();
;;; 					//gfx_dialog(0,1,1);
;;; 					tag(TYP_CHAR);
;;; 					break;
;;; 
;;; 				case IDC_ASCIIZ:
;;; 					get_name();
;;; 					tag(TYP_ASCIIZ);
;;; 					break;
;;; 
;;; 				case IDC_GO:
;;; 					{
;;; 						update_display();
;;; 						machine->set_emulating(EMU_RUN);
;;; 						SetFocus(emu_window);
;;; 					}
;;; 					break;
;;; 
;;; 				case IDC_STOP:
;;; 					//if (emulating)
;;; 					{
;;; 						machine->set_emulating(EMU_STOP);
;;; 						update_display();
;;; 					}
;;; 					break;
;;; 
;;; 				case IDC_STEP:
;;; 					{
;;; 						unsigned short pc;
;;; 						pc = find_next_pc();
;;; 						machine->set_emulating(EMU_STEP);
;;; 						set_temp_breakpoint(pc);
;;; 					}
;;; 					break;
;;; 
;;; 				case IDC_STEPINTO:
;;; 					{
;;; 						machine->set_emulating(EMU_STEPINTO);
;;; 					}
;;; 					break;
;;; 
;;; 				case IDC_BREAKPOINT:
;;; 					do_breakpoint_dialog(hwndDlg);
;;; 					break;
;;; 
;;; 				case IDC_RESTART:
;;; 					machine->reset_machine();
;;; 					update_display();
;;; 					break;
;;; 
;;; 				case IDC_TOGGLE_MEM:
;;; 					show_mem ^= 1;
;;; 					toggle_mem_dialog(show_mem);
;;; 					break;
;;; 
;;; 				case IDC_TOGGLE_REG:
;;; 					show_reg ^= 1;
;;; 					toggle_reg_dialog(show_reg);
;;; 					break;
;;; 
;;; 				case IDC_TOGGLE_STACK:
;;; 					show_stk ^= 1;
;;; 					toggle_stk_dialog(show_stk);
;;; 					break;
;;; 
;;; 				case IDC_TOGGLE_FPSTACK:
;;; 					show_fpu ^= 1;
;;; 					toggle_fpu_dialog(show_fpu);
;;; 					break;
;;; 
;;; 				case IDC_TOGGLE_COVERAGE:
;;; 					show_cov ^= 1;
;;; 					toggle_cov_dialog(show_cov);
;;; 					update_display();
;;; 					break;
;;; 
;;; 				case IDC_RESET_COVERAGE:
;;; 					reset_coverage();
;;; 					update_display();
;;; 					break;
;;; 
;;; 				case IDC_PLAY_TAPE:
;;; 					machine->machine_play_tape(1);
;;; 					break;
;;; 				case IDC_STOP_TAPE:
;;; 					machine->machine_play_tape(0);
;;; 					break;
;;; 				case IDC_FF_TAPE:
;;; 					machine->ff_tape();
;;; 					break;
;;; 				case IDC_REW_TAPE:
;;; 					machine->rew_tape();
;;; 					break;
;;; 				case IDC_RESET_TAPE:
;;; 					machine->reset_tape();
;;; 					break;
;;; 
;;; 				case IDC_PAGE_ROM:
;;; 					machine->machine_page_rom();
;;; 					break;
;;; 
;;; 				case IDC_DISASSEMBLE:
;;; 					disassemble_plain();
;;; 					break;
;;; 
;;; 				case IDC_SOUND:
;;; 					toggle_sound();
;;; 					break;
;;; 
;;; 				case IDC_FASTSCREEN:
;;; 					machine->toggle_fastscreen();
;;; 					break;
;;; 
;;; 			}
;;; 			break;
;;; 			/*
;;; 		case WM_RBUTTONDOWN:
;;; 			{
;;; 			POINT p;
;;; 			p.x = LOWORD(lParam);
;;; 			p.y = HIWORD(lParam);
;;; 			ClientToScreen(hwndDlg, &p);
;;; 			TrackPopupMenu(GetSubMenu(popup_menu,0), TPM_CENTERALIGN|TPM_TOPALIGN|TPM_RIGHTBUTTON, p.x, p.y, 0, dis_window, NULL);
;;; 			}
;;; 			break;
;;; 			*/
;;; 	}
;;; 
;;; return 0;

        xor       eax, eax                                      ;738.8
        add       esp, 124                                      ;738.8
        pop       ebx                                           ;738.8
        pop       esi                                           ;738.8
        pop       edi                                           ;738.8
        ret       16                                            ;738.8
                                ; LOE
$B12$10:                        ; Preds $B12$1
$LN513:
        mov       DWORD PTR [esp+64], 60                        ;531.4
$LN514:
        lea       esi, DWORD PTR [esp+90]                       ;539.4
$LN515:
        xor       eax, eax                                      ;533.4
$LN516:
        mov       edi, OFFSET FLAT: ??_C@_0M@A@Courier?5New?$AA@ ;539.4
$LN517:
        mov       DWORD PTR [esp+68], -1476395008               ;532.4
$LN518:
        mov       DWORD PTR [esp+72], eax                       ;533.4
$LN519:
        mov       DWORD PTR [esp+80], eax                       ;535.4
$LN520:
        mov       DWORD PTR [esp+76], 160                       ;534.4
$LN521:
        mov       DWORD PTR [esp+84], eax                       ;536.4
$LN522:
        mov       BYTE PTR [esp+88], al                         ;537.4
$LN523:
        mov       BYTE PTR [esp+89], al                         ;538.4
$L1:                                                            ;539.4
$LN524:
        mov       dl, BYTE PTR [edi]                            ;539.4
        add       edi, 1                                        ;539.4
        mov       BYTE PTR [esi], dl                            ;539.4
        add       esi, 1                                        ;539.4
        test      dl, dl                                        ;539.4
        jne       $L1           ; Prob 50%                      ;539.4
                                ; LOE ebx ebp
$B12$11:                        ; Preds $B12$10
$LN525:
        lea       eax, DWORD PTR [esp+64]                       ;541.89
        push      eax                                           ;541.89
        push      4                                             ;541.89
        push      1092                                          ;541.89
        push      1000                                          ;541.89
        push      ebx                                           ;541.89
$LN526:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;541.4
                                ; LOE ebx ebp
$B12$12:                        ; Preds $B12$11
$LN527:
        push      OFFSET FLAT: ??_C@_00A@?$AA@                  ;543.60
        push      0                                             ;543.60
        push      12                                            ;543.60
        push      1000                                          ;543.60
        push      ebx                                           ;543.60
$LN528:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;543.4
                                ; LOE ebx ebp
$B12$13:                        ; Preds $B12$12
$LN529:
        push      524288                                        ;544.64
        push      0                                             ;544.64
        push      1077                                          ;544.64
        push      1000                                          ;544.64
        push      ebx                                           ;544.64
$LN530:
        call      DWORD PTR __imp__SendDlgItemMessageA@20       ;544.4
                                ; LOE ebp
$B12$14:                        ; Preds $B12$13
$LN531:
        xor       eax, eax                                      ;546.11
        add       esp, 124                                      ;546.11
        pop       ebx                                           ;546.11
        pop       esi                                           ;546.11
        pop       edi                                           ;546.11
        ret       16                                            ;546.11
                                ; LOE
$B12$15:                        ; Preds $B12$8                  ; Infreq
$LN532:
        cmp       eax, 2                                        ;565.4
        jg        $B12$17       ; Prob 50%                      ;565.4
                                ; LOE eax ebx ebp
$B12$16:                        ; Preds $B12$15                 ; Infreq
$LN533:
        mov       DWORD PTR ?quit@@4HA, 1                       ;569.6
        jmp       $B12$9        ; Prob 100%                     ;569.6
                                ; LOE ebp
$B12$17:                        ; Preds $B12$15                 ; Infreq
$LN534:
        cmp       eax, 1022                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$18:                        ; Preds $B12$17                 ; Infreq
        cmp       eax, 1023                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$19:                        ; Preds $B12$18                 ; Infreq
        cmp       eax, 1024                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$20:                        ; Preds $B12$19                 ; Infreq
        cmp       eax, 1025                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$21:                        ; Preds $B12$20                 ; Infreq
        cmp       eax, 1026                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$22:                        ; Preds $B12$21                 ; Infreq
        cmp       eax, 1029                                     ;565.4
        je        $B12$9        ; Prob 3%                       ;565.4
                                ; LOE eax ebx ebp
$B12$23:                        ; Preds $B12$22                 ; Infreq
        cmp       eax, 1030                                     ;565.4
        je        $B12$9        ; Prob 4%                       ;565.4
                                ; LOE eax ebx ebp
$B12$24:                        ; Preds $B12$23                 ; Infreq
        cmp       eax, 1031                                     ;565.4
        je        $B12$9        ; Prob 4%                       ;565.4
                                ; LOE eax ebx ebp
$B12$25:                        ; Preds $B12$24                 ; Infreq
        cmp       eax, 1027                                     ;565.4
        je        $B12$9        ; Prob 4%                       ;565.4
                                ; LOE eax ebx ebp
$B12$26:                        ; Preds $B12$25                 ; Infreq
        cmp       eax, 1032                                     ;565.4
        je        $B12$62       ; Prob 4%                       ;565.4
                                ; LOE eax ebx ebp
$B12$27:                        ; Preds $B12$26                 ; Infreq
        cmp       eax, 1033                                     ;565.4
        je        $B12$60       ; Prob 4%                       ;565.4
                                ; LOE eax ebx ebp
$B12$28:                        ; Preds $B12$27                 ; Infreq
        cmp       eax, 1034                                     ;565.4
        je        $B12$57       ; Prob 5%                       ;565.4
                                ; LOE eax ebx ebp
$B12$29:                        ; Preds $B12$28                 ; Infreq
        cmp       eax, 1035                                     ;565.4
        je        $B12$56       ; Prob 5%                       ;565.4
                                ; LOE eax ebx ebp
$B12$30:                        ; Preds $B12$29                 ; Infreq
        cmp       eax, 1038                                     ;565.4
        je        $B12$55       ; Prob 5%                       ;565.4
                                ; LOE eax ebx ebp
$B12$31:                        ; Preds $B12$30                 ; Infreq
        cmp       eax, 1044                                     ;565.4
        je        $B12$53       ; Prob 5%                       ;565.4
                                ; LOE eax ebp
$B12$32:                        ; Preds $B12$31                 ; Infreq
        cmp       eax, 1045                                     ;565.4
        je        $B12$52       ; Prob 6%                       ;565.4
                                ; LOE eax ebp
$B12$33:                        ; Preds $B12$32                 ; Infreq
        cmp       eax, 1046                                     ;565.4
        je        $B12$51       ; Prob 6%                       ;565.4
                                ; LOE eax ebp
$B12$34:                        ; Preds $B12$33                 ; Infreq
        cmp       eax, 1051                                     ;565.4
        je        $B12$50       ; Prob 7%                       ;565.4
                                ; LOE eax ebp
$B12$35:                        ; Preds $B12$34                 ; Infreq
        cmp       eax, 1052                                     ;565.4
        je        $B12$65       ; Prob 7%                       ;565.4
                                ; LOE eax ebp
$B12$36:                        ; Preds $B12$35                 ; Infreq
        cmp       eax, 1053                                     ;565.4
        je        $B12$66       ; Prob 8%                       ;565.4
                                ; LOE eax ebp
$B12$37:                        ; Preds $B12$36                 ; Infreq
        cmp       eax, 1054                                     ;565.4
        je        $B12$68       ; Prob 9%                       ;565.4
                                ; LOE eax ebp
$B12$38:                        ; Preds $B12$37                 ; Infreq
        cmp       eax, 1047                                     ;565.4
        je        $B12$70       ; Prob 10%                      ;565.4
                                ; LOE eax ebp
$B12$39:                        ; Preds $B12$38                 ; Infreq
        cmp       eax, 1048                                     ;565.4
        je        $B12$71       ; Prob 11%                      ;565.4
                                ; LOE eax ebp
$B12$40:                        ; Preds $B12$39                 ; Infreq
        cmp       eax, 1058                                     ;565.4
        je        $B12$72       ; Prob 12%                      ;565.4
                                ; LOE eax ebp
$B12$41:                        ; Preds $B12$40                 ; Infreq
        cmp       eax, 1059                                     ;565.4
        je        $B12$74       ; Prob 14%                      ;565.4
                                ; LOE eax ebp
$B12$42:                        ; Preds $B12$41                 ; Infreq
        cmp       eax, 1061                                     ;565.4
        je        $B12$76       ; Prob 16%                      ;565.4
                                ; LOE eax ebp
$B12$43:                        ; Preds $B12$42                 ; Infreq
        cmp       eax, 1057                                     ;565.4
        je        $B12$78       ; Prob 20%                      ;565.4
                                ; LOE eax ebp
$B12$44:                        ; Preds $B12$43                 ; Infreq
        cmp       eax, 1060                                     ;565.4
        je        $B12$49       ; Prob 25%                      ;565.4
                                ; LOE eax ebp
$B12$45:                        ; Preds $B12$44                 ; Infreq
        cmp       eax, 1062                                     ;565.4
        jne       $B12$47       ; Prob 67%                      ;565.4
                                ; LOE eax ebp
$B12$46:                        ; Preds $B12$45                 ; Infreq
$LN535:
        call      ?toggle_sound@@YAXXZ                          ;716.6
        jmp       $B12$9        ; Prob 100%                     ;716.6
                                ; LOE ebp
$B12$47:                        ; Preds $B12$45                 ; Infreq
$LN536:
        cmp       eax, 1063                                     ;565.4
        jne       $B12$9        ; Prob 50%                      ;565.4
                                ; LOE ebp
$B12$48:                        ; Preds $B12$47                 ; Infreq
$LN537:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;720.15
        call      ?toggle_fastscreen@MACHINE@@QAEXXZ            ;720.15
        jmp       $B12$9        ; Prob 100%                     ;720.15
                                ; LOE ebp
$B12$49:                        ; Preds $B12$44                 ; Infreq
$LN538:
        call      ?disassemble_plain@@YAXXZ                     ;712.6
        jmp       $B12$9        ; Prob 100%                     ;712.6
                                ; LOE ebp
$B12$50:                        ; Preds $B12$34                 ; Infreq
$LN539:
        mov       eax, DWORD PTR ?show_stk@@4HA                 ;671.6
        xor       eax, 1                                        ;671.6
        mov       DWORD PTR ?show_stk@@4HA, eax                 ;671.6
        push      eax                                           ;671.6
$LN540:
        call      ?toggle_stk_dialog@@YAXH@Z                    ;672.6
                                ; LOE ebp
$B12$98:                        ; Preds $B12$50                 ; Infreq
        pop       ecx                                           ;672.6
        jmp       $B12$9        ; Prob 100%                     ;672.6
                                ; LOE ebp
$B12$51:                        ; Preds $B12$33                 ; Infreq
$LN541:
        mov       eax, DWORD PTR ?show_reg@@4HA                 ;666.6
        xor       eax, 1                                        ;666.6
        mov       DWORD PTR ?show_reg@@4HA, eax                 ;666.6
        push      eax                                           ;666.6
$LN542:
        call      ?toggle_reg_dialog@@YAXH@Z                    ;667.6
                                ; LOE ebp
$B12$99:                        ; Preds $B12$51                 ; Infreq
        pop       ecx                                           ;667.6
        jmp       $B12$9        ; Prob 100%                     ;667.6
                                ; LOE ebp
$B12$52:                        ; Preds $B12$32                 ; Infreq
$LN543:
        mov       eax, DWORD PTR ?show_mem@@4HA                 ;661.6
        xor       eax, 1                                        ;661.6
        mov       DWORD PTR ?show_mem@@4HA, eax                 ;661.6
        push      eax                                           ;661.6
$LN544:
        call      ?toggle_mem_dialog@@YAXH@Z                    ;662.6
                                ; LOE ebp
$B12$100:                       ; Preds $B12$52                 ; Infreq
        pop       ecx                                           ;662.6
        jmp       $B12$9        ; Prob 100%                     ;662.6
                                ; LOE ebp
$B12$53:                        ; Preds $B12$31                 ; Infreq
$LN545:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;656.15
        call      ?reset_machine@MACHINE@@QAEXXZ                ;656.15
                                ; LOE ebp
$B12$54:                        ; Preds $B12$53                 ; Infreq
$LN546:
        call      ?update_display@@YAXXZ                        ;657.6
        jmp       $B12$9        ; Prob 100%                     ;657.6
                                ; LOE ebp
$B12$55:                        ; Preds $B12$30                 ; Infreq
$LN547:
        push      ebx                                           ;521.1
$LN548:
        call      ?do_breakpoint_dialog@@YAXPAUHWND__@@@Z       ;652.6
                                ; LOE ebp
$B12$101:                       ; Preds $B12$55                 ; Infreq
        pop       ecx                                           ;652.6
        jmp       $B12$9        ; Prob 100%                     ;652.6
                                ; LOE ebp
$B12$56:                        ; Preds $B12$29                 ; Infreq
$LN549:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;647.16
$LN550:
        push      3                                             ;647.30
$LN551:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;647.16
        jmp       $B12$9        ; Prob 100%                     ;647.16
                                ; LOE ebp
$B12$57:                        ; Preds $B12$28                 ; Infreq
$LN552:
        call      ?find_next_pc@@YAGXZ                          ;639.12
                                ; LOE eax ebp
$B12$102:                       ; Preds $B12$57                 ; Infreq
        mov       ebx, eax                                      ;639.12
                                ; LOE ebx ebp
$B12$58:                        ; Preds $B12$102                ; Infreq
$LN553:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;640.16
$LN554:
        push      2                                             ;640.30
$LN555:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;640.16
                                ; LOE ebx ebp
$B12$59:                        ; Preds $B12$58                 ; Infreq
$LN556:
        push      ebx                                           ;639.12
$LN557:
        call      ?set_temp_breakpoint@@YAXG@Z                  ;641.7
                                ; LOE ebp
$B12$103:                       ; Preds $B12$59                 ; Infreq
        pop       ecx                                           ;641.7
        jmp       $B12$9        ; Prob 100%                     ;641.7
                                ; LOE ebp
$B12$60:                        ; Preds $B12$27                 ; Infreq
$LN558:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;631.16
$LN559:
        push      0                                             ;631.30
$LN560:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;631.16
                                ; LOE ebp
$B12$61:                        ; Preds $B12$60                 ; Infreq
$LN561:
        call      ?update_display@@YAXXZ                        ;632.7
        jmp       $B12$9        ; Prob 100%                     ;632.7
                                ; LOE ebp
$B12$62:                        ; Preds $B12$26                 ; Infreq
$LN562:
        call      ?update_display@@YAXXZ                        ;622.7
                                ; LOE ebp
$B12$63:                        ; Preds $B12$62                 ; Infreq
$LN563:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;623.16
$LN564:
        push      1                                             ;623.30
$LN565:
        call      ?set_emulating@MACHINE@@QAEXH@Z               ;623.16
                                ; LOE ebp
$B12$64:                        ; Preds $B12$63                 ; Infreq
$LN566:
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;624.16
$LN567:
        call      DWORD PTR __imp__SetFocus@4                   ;624.7
        jmp       $B12$9        ; Prob 100%                     ;624.7
                                ; LOE ebp
$B12$65:                        ; Preds $B12$35                 ; Infreq
$LN568:
        mov       eax, DWORD PTR ?show_fpu@@4HA                 ;676.6
        xor       eax, 1                                        ;676.6
        mov       DWORD PTR ?show_fpu@@4HA, eax                 ;676.6
        push      eax                                           ;676.6
$LN569:
        call      ?toggle_fpu_dialog@@YAXH@Z                    ;677.6
                                ; LOE ebp
$B12$104:                       ; Preds $B12$65                 ; Infreq
        pop       ecx                                           ;677.6
        jmp       $B12$9        ; Prob 100%                     ;677.6
                                ; LOE ebp
$B12$66:                        ; Preds $B12$36                 ; Infreq
$LN570:
        mov       eax, DWORD PTR ?show_cov@@4HA                 ;681.6
        xor       eax, 1                                        ;681.6
        mov       DWORD PTR ?show_cov@@4HA, eax                 ;681.6
        push      eax                                           ;681.6
$LN571:
        call      ?toggle_cov_dialog@@YAXH@Z                    ;682.6
                                ; LOE ebp
$B12$105:                       ; Preds $B12$66                 ; Infreq
        pop       ecx                                           ;682.6
                                ; LOE ebp
$B12$67:                        ; Preds $B12$105                ; Infreq
$LN572:
        call      ?update_display@@YAXXZ                        ;683.6
        jmp       $B12$9        ; Prob 100%                     ;683.6
                                ; LOE ebp
$B12$68:                        ; Preds $B12$37                 ; Infreq
$LN573:
        call      ?reset_coverage@@YAXXZ                        ;687.6
                                ; LOE ebp
$B12$69:                        ; Preds $B12$68                 ; Infreq
$LN574:
        call      ?update_display@@YAXXZ                        ;688.6
        jmp       $B12$9        ; Prob 100%                     ;688.6
                                ; LOE ebp
$B12$70:                        ; Preds $B12$38                 ; Infreq
$LN575:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;692.15
$LN576:
        push      1                                             ;692.33
$LN577:
        call      ?machine_play_tape@MACHINE@@QAEX_N@Z          ;692.15
        jmp       $B12$9        ; Prob 100%                     ;692.15
                                ; LOE ebp
$B12$71:                        ; Preds $B12$39                 ; Infreq
$LN578:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;695.15
$LN579:
        push      0                                             ;695.33
$LN580:
        call      ?machine_play_tape@MACHINE@@QAEX_N@Z          ;695.15
        jmp       $B12$9        ; Prob 100%                     ;695.15
                                ; LOE ebp
$B12$72:                        ; Preds $B12$40                 ; Infreq
$LN581:
        mov       eax, DWORD PTR ?machine@@3PAVMACHINE@@A       ;698.6
$LN582:
        mov       ecx, DWORD PTR [eax+580]                      ;698.15
        test      ecx, ecx                                      ;698.15
        je        $B12$9        ; Prob 33%                      ;698.15
                                ; LOE ecx ebp
$B12$73:                        ; Preds $B12$72                 ; Infreq
        call      ?ff_tape@TAPE@@QAEXXZ                         ;698.15
        jmp       $B12$9        ; Prob 100%                     ;698.15
                                ; LOE ebp
$B12$74:                        ; Preds $B12$41                 ; Infreq
$LN583:
        mov       eax, DWORD PTR ?machine@@3PAVMACHINE@@A       ;701.6
$LN584:
        mov       ecx, DWORD PTR [eax+580]                      ;701.15
        test      ecx, ecx                                      ;701.15
        je        $B12$9        ; Prob 33%                      ;701.15
                                ; LOE ecx ebp
$B12$75:                        ; Preds $B12$74                 ; Infreq
        call      ?rew_tape@TAPE@@QAEXXZ                        ;701.15
        jmp       $B12$9        ; Prob 100%                     ;701.15
                                ; LOE ebp
$B12$76:                        ; Preds $B12$42                 ; Infreq
$LN585:
        mov       eax, DWORD PTR ?machine@@3PAVMACHINE@@A       ;704.6
$LN586:
        mov       ecx, DWORD PTR [eax+580]                      ;704.15
        test      ecx, ecx                                      ;704.15
        je        $B12$9        ; Prob 33%                      ;704.15
                                ; LOE ecx ebp
$B12$77:                        ; Preds $B12$76                 ; Infreq
        call      ?reset_tape@TAPE@@QAEXXZ                      ;704.15
        jmp       $B12$9        ; Prob 100%                     ;704.15
                                ; LOE ebp
$B12$78:                        ; Preds $B12$43                 ; Infreq
$LN587:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;708.15
        call      ?machine_page_rom@MACHINE@@QAEXXZ             ;708.15
        jmp       $B12$9        ; Prob 100%                     ;708.15
        ALIGN     4
                                ; LOE ebp
; mark_end;
?DialogProc@@YGJPAUHWND__@@IIJ@Z ENDP
.LN?DialogProc@@YGJPAUHWND__@@IIJ@Z:
;?DialogProc@@YGJPAUHWND__@@IIJ@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
paint$9927$0$0$18	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DD	0
	DB 0
	ORG $+30
	DB	0
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?DialogProc@@YGJPAUHWND__@@IIJ@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?working_directory@@4PADA	DB ?	; pad
	ORG $+258	; pad
	DB ?	; pad
	DD 7 DUP (?)	; pad
?keyboard@@4PAEA	DB ?	; pad
	ORG $+254	; pad
	DB ?	; pad
?hourglass@@4PAUHICON__@@A	DD 1 DUP (?)	; pad
?main_menu@@4PAUHMENU__@@A	DD 1 DUP (?)	; pad
?old_richedit_drop_proc@@4P6GJPAUHWND__@@IIJ@ZA	DD 1 DUP (?)	; pad
?status_window@@4PAUHWND__@@A	DD 1 DUP (?)	; pad
?popup_menu@@4PAUHMENU__@@A	DD 1 DUP (?)	; pad
?show_reg@@4HA	DD 1 DUP (?)	; pad
?show_cov@@4HA	DD 1 DUP (?)	; pad
?show_fpu@@4HA	DD 1 DUP (?)	; pad
?show_stk@@4HA	DD 1 DUP (?)	; pad
?show_mem@@4HA	DD 1 DUP (?)	; pad
?quit@@4HA	DD 1 DUP (?)	; pad
?old_cursor@@4PAUHICON__@@A	DD 1 DUP (?)	; pad
	PUBLIC ?dis_dialog@@3PAUHWND__@@A
?dis_dialog@@3PAUHWND__@@A	DD 1 DUP (?)	; pad
	PUBLIC ?dis_window@@3PAUHWND__@@A
?dis_window@@3PAUHWND__@@A	DD 1 DUP (?)	; pad
	PUBLIC ?emu_window@@3PAUHWND__@@A
?emu_window@@3PAUHWND__@@A	DD 1 DUP (?)	; pad
	PUBLIC ?dis_instance@@3PAUHINSTANCE__@@A
?dis_instance@@3PAUHINSTANCE__@@A	DD 1 DUP (?)	; pad
	PUBLIC ?machine@@3PAVMACHINE@@A
?machine@@3PAVMACHINE@@A	DD 1 DUP (?)	; pad
	PUBLIC ?kempston_keys@@3EA
?kempston_keys@@3EA	DB 1 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?specconv_class@@4PADA	DB	115
	DB	112
	DB	101
	DB	99
	DB	99
	DB	111
	DB	110
	DB	118
	DB	67
	DB	76
	DB	65
	DB	83
	DB	83
	DB	0
	DB 2 DUP (0)	; pad
?emu_class@@4PADA	DB	115
	DB	112
	DB	101
	DB	99
	DB	101
	DB	109
	DB	117
	DB	67
	DB	76
	DB	65
	DB	83
	DB	83
	DB	0
	DB 3 DUP (0)	; pad
	PUBLIC ?speckeys@@3PAEA
?speckeys@@3PAEA	DB	255
	DB	255
	DB	255
	DB	255
	DB	255
	DB	255
	DB	255
	DB	255
_DATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?keys@@4QAY04$$CBEA	DB	49
	DB	50
	DB	51
	DB	52
	DB	53
	DB	48
	DB	57
	DB	56
	DB	55
	DB	54
	DB	81
	DB	87
	DB	69
	DB	82
	DB	84
	DB	80
	DB	79
	DB	73
	DB	85
	DB	89
	DB	65
	DB	83
	DB	68
	DB	70
	DB	71
	DB	13
	DB	76
	DB	75
	DB	74
	DB	72
	DB	16
	DB	90
	DB	88
	DB	67
	DB	86
	DB	32
	DB	17
	DB	77
	DB	78
	DB	66
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@
;??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@
??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@	DB	83
	DB	112
	DB	101
	DB	99
	DB	99
	DB	121
	DB	32
	DB	68
	DB	101
	DB	99
	DB	111
	DB	109
	DB	112
	DB	105
	DB	108
	DB	101
	DB	114
	DB	10
	DB	40
	DB	67
	DB	41
	DB	32
	DB	67
	DB	111
	DB	112
	DB	121
	DB	114
	DB	105
	DB	103
	DB	104
	DB	116
	DB	32
	DB	74
	DB	105
	DB	109
	DB	32
	DB	83
	DB	104
	DB	97
	DB	119
	DB	32
	DB	50
	DB	48
	DB	48
	DB	50
	DB	45
	DB	50
	DB	48
	DB	48
	DB	52
	DB	10
	DB	65
	DB	108
	DB	108
	DB	32
	DB	82
	DB	105
	DB	103
	DB	104
	DB	116
	DB	115
	DB	32
	DB	82
	DB	101
	DB	115
	DB	101
	DB	114
	DB	118
	DB	101
	DB	100
	DB	46
	DB	10
	DB	0
;??_C@_0EJ@A@Speccy?5Decompiler?6?$CIC?$CJ?5Copyright?5Jim?5Shaw?52002?92004?6All?5Rights?5Reserved?4?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@About?$AA@
;??_C@_05A@About?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@About?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@About?$AA@
??_C@_05A@About?$AA@	DB	65
	DB	98
	DB	111
	DB	117
	DB	116
	DB	0
;??_C@_05A@About?$AA@	ENDS
_RDATA	ENDS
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
;	COMDAT ??_C@_0N@A@RICHED32?4DLL?$AA@
;??_C@_0N@A@RICHED32?4DLL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@RICHED32?4DLL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@RICHED32?4DLL?$AA@
??_C@_0N@A@RICHED32?4DLL?$AA@	DB	82
	DB	73
	DB	67
	DB	72
	DB	69
	DB	68
	DB	51
	DB	50
	DB	46
	DB	68
	DB	76
	DB	76
	DB	0
;??_C@_0N@A@RICHED32?4DLL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Speccy?5Decompiler?$AA@
;??_C@_0BC@A@Speccy?5Decompiler?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@Speccy?5Decompiler?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Speccy?5Decompiler?$AA@
??_C@_0BC@A@Speccy?5Decompiler?$AA@	DB	83
	DB	112
	DB	101
	DB	99
	DB	99
	DB	121
	DB	32
	DB	68
	DB	101
	DB	99
	DB	111
	DB	109
	DB	112
	DB	105
	DB	108
	DB	101
	DB	114
	DB	0
;??_C@_0BC@A@Speccy?5Decompiler?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7For?5Rent?7?$AA@
;??_C@_0L@A@?7For?5Rent?7?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7For?5Rent?7?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7For?5Rent?7?$AA@
??_C@_0L@A@?7For?5Rent?7?$AA@	DB	9
	DB	70
	DB	111
	DB	114
	DB	32
	DB	82
	DB	101
	DB	110
	DB	116
	DB	9
	DB	0
;??_C@_0L@A@?7For?5Rent?7?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Emulation?$AA@
;??_C@_09A@Emulation?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Emulation?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Emulation?$AA@
??_C@_09A@Emulation?$AA@	DB	69
	DB	109
	DB	117
	DB	108
	DB	97
	DB	116
	DB	105
	DB	111
	DB	110
	DB	0
;??_C@_09A@Emulation?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__FreeLibrary@4:BYTE
EXTRN	__imp__LoadLibraryA@4:BYTE
EXTRN	__imp__GetCurrentDirectoryA@8:BYTE
EXTRN	__imp__GetMessageA@16:BYTE
EXTRN	__imp__TranslateMessage@4:BYTE
EXTRN	__imp__DispatchMessageA@4:BYTE
EXTRN	__imp__SendMessageA@16:BYTE
EXTRN	__imp__DefWindowProcA@16:BYTE
EXTRN	__imp__PostQuitMessage@4:BYTE
EXTRN	__imp__CallWindowProcA@20:BYTE
EXTRN	__imp__RegisterClassExA@4:BYTE
EXTRN	__imp__CreateWindowExA@48:BYTE
EXTRN	__imp__ShowWindow@8:BYTE
EXTRN	__imp__MoveWindow@24:BYTE
EXTRN	__imp__SetWindowPos@28:BYTE
EXTRN	__imp__CreateDialogParamA@20:BYTE
EXTRN	__imp__GetDlgItem@8:BYTE
EXTRN	__imp__SendDlgItemMessageA@20:BYTE
EXTRN	__imp__SetFocus@4:BYTE
EXTRN	__imp__LoadMenuA@8:BYTE
EXTRN	__imp__SetMenu@8:BYTE
EXTRN	__imp__GetSubMenu@8:BYTE
EXTRN	__imp__TrackPopupMenu@28:BYTE
EXTRN	__imp__SetMenuItemInfoA@16:BYTE
EXTRN	__imp__BeginPaint@8:BYTE
EXTRN	__imp__EndPaint@8:BYTE
EXTRN	__imp__GetUpdateRect@12:BYTE
EXTRN	__imp__GetWindowRect@8:BYTE
EXTRN	__imp__AdjustWindowRectEx@16:BYTE
EXTRN	__imp__MessageBoxA@16:BYTE
EXTRN	__imp__SetCursor@4:BYTE
EXTRN	__imp__ClientToScreen@8:BYTE
EXTRN	__imp__GetWindowLongA@8:BYTE
EXTRN	__imp__SetWindowLongA@12:BYTE
EXTRN	__imp__LoadCursorA@8:BYTE
EXTRN	__imp__IsDialogMessageA@8:BYTE
EXTRN	__imp__CoInitializeEx@8:BYTE
EXTRN	__imp__InitCommonControls@0:BYTE
EXTRN	__imp__CreateStatusWindowA@16:BYTE
_DATA	ENDS
EXTRN	?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z:PROC
EXTRN	?machine_page_rom@MACHINE@@QAEXXZ:PROC
EXTRN	?machine_play_tape@MACHINE@@QAEX_N@Z:PROC
EXTRN	?toggle_fastscreen@MACHINE@@QAEXXZ:PROC
EXTRN	?set_emulating@MACHINE@@QAEXH@Z:PROC
EXTRN	?reset_machine@MACHINE@@QAEXXZ:PROC
EXTRN	?reinit_machine@MACHINE@@QAEXH@Z:PROC
EXTRN	?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z:PROC
EXTRN	??1MACHINE@@QAE@XZ:PROC
EXTRN	?reset_tape@TAPE@@QAEXXZ:PROC
EXTRN	?rew_tape@TAPE@@QAEXXZ:PROC
EXTRN	?ff_tape@TAPE@@QAEXXZ:PROC
EXTRN	?show_tape_info@TAPE@@QAEXXZ:PROC
EXTRN	?get_screen_size@ZXSCREEN@@QAEXPAI0@Z:PROC
EXTRN	?set_screen_size@ZXSCREEN@@QAEXII@Z:PROC
; mark_proc_addr_taken ?DialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?RichEditDialogProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?WindowProc@@YGJPAUHWND__@@IIJ@Z;
; mark_proc_addr_taken ?EmuWindowProc@@YGJPAUHWND__@@IIJ@Z;
EXTRN	?do_breakpoint_dialog@@YAXPAUHWND__@@@Z:PROC
EXTRN	?set_temp_breakpoint@@YAXG@Z:PROC
EXTRN	?set_breakpoint_line@@YAXI@Z:PROC
EXTRN	?toggle_breakpoint_line@@YAHI@Z:PROC
EXTRN	?get_pc_entry@@YAGI@Z:PROC
EXTRN	?toggle_cov_dialog@@YAXH@Z:PROC
EXTRN	?toggle_fpu_dialog@@YAXH@Z:PROC
EXTRN	?toggle_stk_dialog@@YAXH@Z:PROC
EXTRN	?toggle_reg_dialog@@YAXH@Z:PROC
EXTRN	?toggle_mem_dialog@@YAXH@Z:PROC
EXTRN	?find_next_pc@@YAGXZ:PROC
EXTRN	?update_display@@YAXXZ:PROC
EXTRN	?show_startup@@YAXXZ:PROC
EXTRN	?create_stats_dialogs@@YAXPAUHINSTANCE__@@@Z:PROC
EXTRN	?reset_coverage@@YAXXZ:PROC
EXTRN	?AY_shutdown@@YAXXZ:PROC
EXTRN	?AY_init@@YAXXZ:PROC
EXTRN	?toggle_sound@@YAXXZ:PROC
EXTRN	?kill_sound@@YAXXZ:PROC
EXTRN	?init_sound@@YAXPAUHWND__@@@Z:PROC
EXTRN	?CreateMachine@@YAPAVMACHINE@@H@Z:PROC
EXTRN	?get_regs@@YAPAUREG_PACK@@XZ:PROC
EXTRN	?save@@YAXXZ:PROC
EXTRN	?load@@YAPAUSTART_REGS@@XZ:PROC
EXTRN	?load_tape@@YAHXZ:PROC
EXTRN	?disassemble_plain@@YAXXZ:PROC
EXTRN	??3@YAXPAX@Z:PROC
EXTRN	??_EMACHINE@@QAEPAXI@Z:PROC

EXTRN	__intel_fast_memset:PROC
EXTRN	___intel_new_proc_init:PROC
	END
