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
;	COMDAT ?swabw@@YAGG@Z
; -- Begin  ?swabw@@YAGG@Z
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
	PUBLIC ?swabw@@YAGG@Z

?swabw@@YAGG@Z	PROC NEAR
; parameter 1(r): 4 + esp
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        movzx     eax, WORD PTR [esp+4]                         ;105.1

;;; //	return (r>>8)|(r<<8);
;;; 	return r;

$LN2:
        ret                                                     ;107.9
        ALIGN     4
                                ; LOE
; mark_end;
?swabw@@YAGG@Z ENDP
.LN?swabw@@YAGG@Z:
;?swabw@@YAGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?swabw@@YAGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?swabw2@@YAGG@Z
; -- Begin  ?swabw2@@YAGG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?swabw2@@YAGG@Z

?swabw2@@YAGG@Z	PROC NEAR
; parameter 1(r): 4 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN3:
$LN4:
        movzx     edx, WORD PTR [esp+4]                         ;110.16
$LN5:

;;; 	return (r>>8)|(r<<8);

        mov       ecx, edx                                      ;112.13
        sar       ecx, 8                                        ;112.13
$LN6:
        shl       edx, 8                                        ;112.20
        or        ecx, edx                                      ;112.20
        movzx     eax, cx                                       ;112.20
        ret                                                     ;112.20
        ALIGN     4
                                ; LOE
; mark_end;
?swabw2@@YAGG@Z ENDP
.LN?swabw2@@YAGG@Z:
;?swabw2@@YAGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?swabw2@@YAGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_zx@@YAXPAD@Z
; -- Begin  ?load_zx@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_zx@@YAXPAD@Z

?load_zx@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): 4 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN7:
$LN8:

;;; 	fname;
;;; 	assert(0);

        push      431                                           ;431.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;431.2
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;431.2
        call      __assert                                      ;431.2
                                ; LOE ebx ebp esi edi
$B3$5:                          ; Preds $B3$1
        add       esp, 12                                       ;431.2
                                ; LOE ebx ebp esi edi
$B3$2:                          ; Preds $B3$5

;;; }

$LN9:
        ret                                                     ;432.1
        ALIGN     4
                                ; LOE
; mark_end;
?load_zx@@YAXPAD@Z ENDP
.LN?load_zx@@YAXPAD@Z:
;?load_zx@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_zx@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load@@YAPAUSTART_REGS@@XZ
; -- Begin  ?load@@YAPAUSTART_REGS@@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ?load@@YAPAUSTART_REGS@@XZ

?load@@YAPAUSTART_REGS@@XZ	PROC NEAR
$B4$1:                          ; Preds $B4$0

;;; {

$LN10:
        push      edi                                           ;492.1
        push      esi                                           ;492.1
        sub       esp, 340                                      ;492.1
$LN11:

;;; 	OPENFILENAME ofn;
;;; 	char filename[_MAX_PATH];
;;; 	BOOL res;
;;; 
;;; 	filename[0] = '\0';
;;; 	ofn.lStructSize = sizeof(OPENFILENAME); 
;;; 	ofn.hwndOwner = dis_window; 

        mov       eax, DWORD PTR ?dis_window@@3PAUHWND__@@A     ;499.18
$LN12:
        mov       DWORD PTR [esp+264], 76                       ;498.2
$LN13:
        xor       ecx, ecx                                      ;497.2
        mov       BYTE PTR [esp+4], cl                          ;497.2
$LN14:

;;; 	ofn.hInstance = NULL;
;;; 	ofn.lpstrFilter = "Snapshot Files\0*.SNA;*.Z80;*.SP;*.SCR\0"; 

        mov       DWORD PTR [esp+276], OFFSET FLAT: ??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@ ;501.2
$LN15:
        mov       DWORD PTR [esp+268], eax                      ;499.2
$LN16:

;;; 	ofn.lpstrCustomFilter = NULL; 
;;; 	ofn.nMaxCustFilter = 0; 
;;; 	ofn.nFilterIndex = 0; 
;;; 	ofn.lpstrFile = filename; 
;;; 	ofn.nMaxFile = _MAX_PATH; 

        mov       DWORD PTR [esp+296], 260                      ;506.2
$LN17:
        mov       DWORD PTR [esp+272], ecx                      ;500.2
$LN18:

;;; 	ofn.lpstrFileTitle = NULL; 
;;; 	ofn.nMaxFileTitle = 0; 
;;; 	ofn.lpstrInitialDir = NULL; 
;;; 	ofn.lpstrTitle = "Select Binary File"; 

        mov       DWORD PTR [esp+312], OFFSET FLAT: ??_C@_0BD@A@Select?5Binary?5File?$AA@ ;510.2
$LN19:
        mov       DWORD PTR [esp+280], ecx                      ;502.2
$LN20:

;;; 	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER; 

        mov       DWORD PTR [esp+316], 528384                   ;511.2
$LN21:
        mov       DWORD PTR [esp+284], ecx                      ;503.2
$LN22:

;;; 	ofn.nFileOffset=0; 
;;; 	ofn.nFileExtension=0; 
;;; 	ofn.lpstrDefExt="bin"; 

        mov       DWORD PTR [esp+324], OFFSET FLAT: ??_C@_03A@bin?$AA@ ;514.2
$LN23:
        mov       DWORD PTR [esp+288], ecx                      ;504.2
$LN24:

;;; 	ofn.lCustData=0; 
;;; 	ofn.lpfnHook=NULL; 
;;; 	ofn.lpTemplateName=""; 

        mov       DWORD PTR [esp+336], OFFSET FLAT: ??_C@_00A@?$AA@ ;517.2
$LN25:
        lea       edx, DWORD PTR [esp+4]                        ;505.18
$LN26:
        mov       DWORD PTR [esp+292], edx                      ;505.2
$LN27:
        mov       DWORD PTR [esp+300], ecx                      ;507.2
$LN28:
        mov       DWORD PTR [esp+304], ecx                      ;508.2
$LN29:
        mov       DWORD PTR [esp+308], ecx                      ;509.2
$LN30:
        mov       WORD PTR [esp+320], cx                        ;512.2
$LN31:
        mov       WORD PTR [esp+322], cx                        ;513.2
$LN32:
        mov       DWORD PTR [esp+328], ecx                      ;515.2
$LN33:
        mov       DWORD PTR [esp+332], ecx                      ;516.2
$LN34:

;;; 
;;; 	res = GetOpenFileName(&ofn);

        lea       eax, DWORD PTR [esp+264]                      ;519.24
        push      eax                                           ;519.24
$LN35:
        call      DWORD PTR __imp__GetOpenFileNameA@4           ;519.8
                                ; LOE eax ebx ebp
$B4$2:                          ; Preds $B4$1
$LN36:

;;; 	if (res)

        test      eax, eax                                      ;520.2
        jne       $B4$4         ; Prob 22%                      ;520.2
                                ; LOE ebx ebp
$B4$3:                          ; Preds $B4$2
$LN37:

;;; 	{
;;; 
;;; 		strcpy(lastfilename, filename);
;;; 		loadopts(filename);
;;; 		return &start_regs;
;;; 	}
;;; 	else
;;; 	{
;;; 		lastfilename[0]='\0';

        mov       BYTE PTR ?lastfilename@@4PADA, 0              ;529.3
$LN38:

;;; 	}
;;; return NULL;

        xor       eax, eax                                      ;531.8
        add       esp, 340                                      ;531.8
        pop       esi                                           ;531.8
        pop       edi                                           ;531.8
        ret                                                     ;531.8
                                ; LOE
$B4$4:                          ; Preds $B4$2
$LN39:
        lea       edi, DWORD PTR [esp+4]                        ;523.3
        mov       esi, OFFSET FLAT: ?lastfilename@@4PADA        ;523.3
$L1:                                                            ;523.3
        mov       dl, BYTE PTR [edi]                            ;523.3
        add       edi, 1                                        ;523.3
        mov       BYTE PTR [esi], dl                            ;523.3
        add       esi, 1                                        ;523.3
        test      dl, dl                                        ;523.3
        jne       $L1           ; Prob 50%                      ;523.3
                                ; LOE ebx ebp
$B4$5:                          ; Preds $B4$4
$LN40:
        lea       eax, DWORD PTR [esp+4]                        ;524.3
        call      ?loadopts$@@YAXPAD@Z                          ;524.3
                                ; LOE ebx ebp
$B4$6:                          ; Preds $B4$5
$LN41:
        mov       eax, OFFSET FLAT: ?start_regs@@4USTART_REGS@@A ;525.10
        add       esp, 340                                      ;525.10
        pop       esi                                           ;525.10
        pop       edi                                           ;525.10
        ret                                                     ;525.10
        ALIGN     4
                                ; LOE
; mark_end;
?load@@YAPAUSTART_REGS@@XZ ENDP
.LN?load@@YAPAUSTART_REGS@@XZ:
;?load@@YAPAUSTART_REGS@@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load@@YAPAUSTART_REGS@@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?loadopts@@YAXPAD@Z
; -- Begin  ?loadopts@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?loadopts@@YAXPAD@Z

?loadopts@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): eax
$B5$1:                          ; Preds $B5$0

;;; {

$LN42:
        mov       eax, DWORD PTR [esp+4]                        ;454.1
	PUBLIC   ?loadopts$@@YAXPAD@Z
?loadopts$@@YAXPAD@Z::                                          ;
        push      edi                                           ;454.1
        push      ebx                                           ;454.1
        push      esi                                           ;454.1
        mov       edi, eax                                      ;454.1
$LN43:

;;; 	char *p;
;;; 	p = strrchr(fname, '.');

        push      46                                            ;456.21
        push      edi                                           ;456.21
$LN44:
        call      _strrchr                                      ;456.6
                                ; LOE eax ebp esi edi
$B5$30:                         ; Preds $B5$1
        add       esp, 8                                        ;456.6
        mov       ebx, eax                                      ;456.6
$LN45:

;;; 
;;; 	if (p)

        test      ebx, ebx                                      ;458.2
        je        $B5$26        ; Prob 33%                      ;458.2
                                ; LOE ebx ebp esi edi
$B5$2:                          ; Preds $B5$30
$LN46:

;;; 	{
;;; 		//safety
;;; 		memset(&start_regs, 0, sizeof(START_REGS));

        mov       ecx, OFFSET FLAT: ?start_regs@@4USTART_REGS@@A ;461.10
$LN47:
        xor       edx, edx                                      ;461.3
        mov       DWORD PTR [ecx], edx                          ;461.3
        mov       DWORD PTR [ecx+4], edx                        ;461.3
        mov       DWORD PTR [ecx+8], edx                        ;461.3
        mov       DWORD PTR [ecx+12], edx                       ;461.3
        mov       DWORD PTR [ecx+16], edx                       ;461.3
        mov       DWORD PTR [ecx+20], edx                       ;461.3
        mov       DWORD PTR [ecx+24], edx                       ;461.3
        mov       DWORD PTR [ecx+28], edx                       ;461.3
                                ; LOE ebx ebp esi edi
$B5$3:                          ; Preds $B5$2
$LN48:

;;; 
;;; 		if (!stricmp(p, ".sna"))

        push      OFFSET FLAT: ??_C@_04A@?4sna?$AA@             ;463.19
        push      ebx                                           ;463.19
$LN49:
        call      _stricmp                                      ;463.8
                                ; LOE eax ebx ebp esi edi
$B5$31:                         ; Preds $B5$3
        add       esp, 8                                        ;463.8
                                ; LOE eax ebx ebp esi edi
$B5$4:                          ; Preds $B5$31
$LN50:
        test      eax, eax                                      ;463.3
        jne       $B5$6         ; Prob 78%                      ;463.3
                                ; LOE ebx ebp esi edi
$B5$5:                          ; Preds $B5$4
$LN51:

;;; 			load_sna(fname);

        mov       eax, edi                                      ;464.4
        call      ?load_sna$@@YAXPAD@Z                          ;464.4
                                ; LOE ebx ebp esi edi
$B5$6:                          ; Preds $B5$5 $B5$4
$LN52:

;;; 		if (!stricmp(p, ".z80"))

        push      OFFSET FLAT: ??_C@_04A@?4z80?$AA@             ;465.19
        push      ebx                                           ;465.19
$LN53:
        call      _stricmp                                      ;465.8
                                ; LOE eax ebx ebp esi edi
$B5$32:                         ; Preds $B5$6
        add       esp, 8                                        ;465.8
                                ; LOE eax ebx ebp esi edi
$B5$7:                          ; Preds $B5$32
$LN54:
        test      eax, eax                                      ;465.3
        jne       $B5$9         ; Prob 78%                      ;465.3
                                ; LOE ebx ebp esi edi
$B5$8:                          ; Preds $B5$7
$LN55:

;;; 			load_z80(fname);

        mov       eax, edi                                      ;466.4
        call      ?load_z80$@@YAXPAD@Z                          ;466.4
                                ; LOE ebx ebp esi edi
$B5$9:                          ; Preds $B5$8 $B5$7
$LN56:

;;; 		if (!stricmp(p, ".tzx"))

        push      OFFSET FLAT: ??_C@_04A@?4tzx?$AA@             ;467.19
        push      ebx                                           ;467.19
$LN57:
        call      _stricmp                                      ;467.8
                                ; LOE eax ebx ebp esi edi
$B5$33:                         ; Preds $B5$9
        add       esp, 8                                        ;467.8
                                ; LOE eax ebx ebp esi edi
$B5$10:                         ; Preds $B5$33
$LN58:
        test      eax, eax                                      ;467.3
        jne       $B5$13        ; Prob 78%                      ;467.3
                                ; LOE ebx ebp esi edi
$B5$11:                         ; Preds $B5$10
$LN59:
        push      edi                                           ;454.1
$LN60:

;;; 			machine->set_tape(load_tzx(fname));

        call      ?load_tzx@@YAPAVTAPE@@PBD@Z                   ;468.22
                                ; LOE eax ebx ebp esi edi
$B5$34:                         ; Preds $B5$11
        pop       ecx                                           ;468.22
                                ; LOE eax ebx ebp esi edi
$B5$12:                         ; Preds $B5$34
$LN61:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;468.13
$LN62:
        push      eax                                           ;468.22
$LN63:
        call      ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z            ;468.13
                                ; LOE ebx ebp esi edi
$B5$13:                         ; Preds $B5$12 $B5$10
$LN64:

;;; 		if (!stricmp(p, ".tap"))

        push      OFFSET FLAT: ??_C@_04A@?4tap?$AA@             ;469.19
        push      ebx                                           ;469.19
$LN65:
        call      _stricmp                                      ;469.8
                                ; LOE eax ebx ebp esi edi
$B5$35:                         ; Preds $B5$13
        add       esp, 8                                        ;469.8
                                ; LOE eax ebx ebp esi edi
$B5$14:                         ; Preds $B5$35
$LN66:
        test      eax, eax                                      ;469.3
        jne       $B5$17        ; Prob 78%                      ;469.3
                                ; LOE ebx ebp esi edi
$B5$15:                         ; Preds $B5$14
$LN67:
        push      edi                                           ;454.1
$LN68:

;;; 			machine->set_tape(load_tap(fname));

        call      ?load_tap@@YAPAVTAPE@@PBD@Z                   ;470.22
                                ; LOE eax ebx ebp esi edi
$B5$36:                         ; Preds $B5$15
        pop       ecx                                           ;470.22
                                ; LOE eax ebx ebp esi edi
$B5$16:                         ; Preds $B5$36
$LN69:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;470.13
$LN70:
        push      eax                                           ;470.22
$LN71:
        call      ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z            ;470.13
                                ; LOE ebx ebp esi edi
$B5$17:                         ; Preds $B5$16 $B5$14
$LN72:

;;; 		if (!stricmp(p, ".scr"))

        push      OFFSET FLAT: ??_C@_04A@?4scr?$AA@             ;471.19
        push      ebx                                           ;471.19
$LN73:
        call      _stricmp                                      ;471.8
                                ; LOE eax ebx ebp esi edi
$B5$37:                         ; Preds $B5$17
        add       esp, 8                                        ;471.8
                                ; LOE eax ebx ebp esi edi
$B5$18:                         ; Preds $B5$37
$LN74:
        test      eax, eax                                      ;471.3
        jne       $B5$20        ; Prob 78%                      ;471.3
                                ; LOE ebx ebp esi edi
$B5$19:                         ; Preds $B5$18
$LN75:

;;; 			load_scr(fname);

        mov       eax, edi                                      ;472.4
        call      ?load_scr$@@YAXPAD@Z                          ;472.4
                                ; LOE ebx ebp esi edi
$B5$20:                         ; Preds $B5$19 $B5$18
$LN76:

;;; 		if (!stricmp(p, ".sp"))

        push      OFFSET FLAT: ??_C@_03A@?4sp?$AA@              ;473.19
        push      ebx                                           ;473.19
$LN77:
        call      _stricmp                                      ;473.8
                                ; LOE eax ebx ebp esi edi
$B5$38:                         ; Preds $B5$20
        add       esp, 8                                        ;473.8
                                ; LOE eax ebx ebp esi edi
$B5$21:                         ; Preds $B5$38
$LN78:
        test      eax, eax                                      ;473.3
        jne       $B5$23        ; Prob 78%                      ;473.3
                                ; LOE ebx ebp esi edi
$B5$22:                         ; Preds $B5$21
$LN79:

;;; 			load_sp(fname);

        mov       eax, edi                                      ;474.4
        call      ?load_sp$@@YAXPAD@Z                           ;474.4
                                ; LOE ebx ebp esi edi
$B5$23:                         ; Preds $B5$22 $B5$21
$LN80:

;;; 		if (!stricmp(p, ".zx"))

        push      OFFSET FLAT: ??_C@_03A@?4zx?$AA@              ;475.19
        push      ebx                                           ;475.19
$LN81:
        call      _stricmp                                      ;475.8
                                ; LOE eax ebp esi edi
$B5$39:                         ; Preds $B5$23
        add       esp, 8                                        ;475.8
                                ; LOE eax ebp esi edi
$B5$24:                         ; Preds $B5$39
$LN82:
        test      eax, eax                                      ;475.3
        jne       $B5$26        ; Prob 78%                      ;475.3
                                ; LOE ebp esi edi
$B5$25:                         ; Preds $B5$24
$LN83:

;;; 			load_sp(fname);

        mov       eax, edi                                      ;476.4
        call      ?load_sp$@@YAXPAD@Z                           ;476.4
                                ; LOE ebp esi
$B5$26:                         ; Preds $B5$25 $B5$30 $B5$24
$LN84:

;;; 	}
;;; }

        pop       ecx                                           ;478.1
        pop       ebx                                           ;478.1
        pop       edi                                           ;478.1
        ret                                                     ;478.1
        ALIGN     4
                                ; LOE
; mark_end;
?loadopts@@YAXPAD@Z ENDP
.LN?loadopts@@YAXPAD@Z:
;?loadopts@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?loadopts@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_sp@@YAXPAD@Z
; -- Begin  ?load_sp@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_sp@@YAXPAD@Z

?load_sp@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): eax
$B6$1:                          ; Preds $B6$0

;;; {

$LN85:
        mov       eax, DWORD PTR [esp+4]                        ;137.1
	PUBLIC   ?load_sp$@@YAXPAD@Z
?load_sp$@@YAXPAD@Z::                                           ;
        push      ebp                                           ;137.1
        push      eax                                           ;137.1
        mov       eax, 49188                                    ;137.1
        call      __chkstk                                      ;137.1
        mov       eax, DWORD PTR [esp+49188]                    ;137.1
$LN86:

;;; 	SP_HEADER sp;
;;; 	FILE *f;
;;; 	char tmp[49152];
;;; 
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;142.19
        push      eax                                           ;142.19
$LN87:
        call      _fopen                                        ;142.6
                                ; LOE eax ebx esi edi
$B6$19:                         ; Preds $B6$1
        mov       ebp, eax                                      ;142.6
                                ; LOE ebx ebp esi edi
$B6$2:                          ; Preds $B6$19
$LN88:

;;; 	fread(&sp, sizeof(SP_HEADER), 1, f);

        lea       edx, DWORD PTR [esp+49160]                    ;143.9
$LN89:
        push      ebp                                           ;142.6
        push      1                                             ;142.6
        push      38                                            ;142.6
        push      edx                                           ;142.6
$LN90:
        call      _fread                                        ;143.2
                                ; LOE ebx ebp esi edi
$B6$20:                         ; Preds $B6$2
        add       esp, 24                                       ;143.2
                                ; LOE ebx ebp esi edi
$B6$3:                          ; Preds $B6$20
$LN91:

;;; 	assert(sp.program_len <= 0xC000);

        movzx     edx, WORD PTR [esp+49154]                     ;144.2
        cmp       edx, 49152                                    ;144.2
        jle       $B6$5         ; Prob 78%                      ;144.2
                                ; LOE ebx ebp esi edi
$B6$4:                          ; Preds $B6$3
        push      144                                           ;144.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;144.2
        push      OFFSET FLAT: ??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@ ;144.2
        call      __assert                                      ;144.2
                                ; LOE ebx ebp esi edi
$B6$21:                         ; Preds $B6$4
        add       esp, 12                                       ;144.2
                                ; LOE ebx ebp esi edi
$B6$5:                          ; Preds $B6$21 $B6$3
$LN92:

;;; 	fread(tmp, 49152, 1, f);

        lea       edx, DWORD PTR [esp]                          ;145.8
$LN93:
        push      ebp                                           ;142.6
        push      1                                             ;142.6
        push      49152                                         ;142.6
        push      edx                                           ;142.6
$LN94:
        call      _fread                                        ;145.2
                                ; LOE ebx ebp esi edi
$B6$6:                          ; Preds $B6$5
$LN95:
        push      ebp                                           ;142.6
$LN96:

;;; 	fclose(f);

        call      _fclose                                       ;146.2
                                ; LOE ebx esi edi
$B6$22:                         ; Preds $B6$6
        add       esp, 20                                       ;146.2
                                ; LOE ebx esi edi
$B6$7:                          ; Preds $B6$22
$LN97:

;;; 
;;; 	machine->reset_machine();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;148.11
        call      ?reset_machine@MACHINE@@QAEXXZ                ;148.11
                                ; LOE ebx esi edi
$B6$8:                          ; Preds $B6$7
$LN98:

;;; 	machine->set_ram(sp.program_loc, (unsigned char *)tmp, sp.program_len);

        movzx     ebp, WORD PTR [esp+49156]                     ;149.19
$LN99:
        movzx     eax, WORD PTR [esp+49154]                     ;149.57
$LN100:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;149.11
$LN101:
        lea       edx, DWORD PTR [esp]                          ;149.52
$LN102:
        push      eax                                           ;149.57
        push      edx                                           ;149.57
        push      ebp                                           ;149.57
$LN103:
        call      ?set_ram@MACHINE@@QAEXGPAEI@Z                 ;149.11
                                ; LOE ebx esi edi
$B6$9:                          ; Preds $B6$8
$LN104:

;;; 	machine->update_screen();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;150.11
        call      ?update_screen@MACHINE@@QAEXXZ                ;150.11
                                ; LOE ebx esi edi
$B6$10:                         ; Preds $B6$9
$LN105:

;;; 
;;; 	memset(&start_regs, 0, sizeof(START_REGS));

        mov       edx, OFFSET FLAT: ?start_regs@@4USTART_REGS@@A ;152.9
$LN106:
        xor       eax, eax                                      ;152.2
        mov       DWORD PTR [edx], eax                          ;152.2
        mov       DWORD PTR [edx+4], eax                        ;152.2
        mov       DWORD PTR [edx+8], eax                        ;152.2
        mov       DWORD PTR [edx+12], eax                       ;152.2
        mov       DWORD PTR [edx+16], eax                       ;152.2
        mov       DWORD PTR [edx+20], eax                       ;152.2
        mov       DWORD PTR [edx+24], eax                       ;152.2
        mov       DWORD PTR [edx+28], eax                       ;152.2
                                ; LOE ebx esi edi
$B6$11:                         ; Preds $B6$10
$LN107:

;;; 	start_regs.I = sp.I;

        movzx     eax, BYTE PTR [esp+49179]                     ;153.17
$LN108:

;;; 	start_regs.HL_alt = sp.HL_alt;

        movzx     ebp, WORD PTR [esp+49174]                     ;154.22
$LN109:

;;; 	start_regs.DE_alt = sp.DE_alt;

        movzx     edx, WORD PTR [esp+49172]                     ;155.22
$LN110:

;;; 	start_regs.BC_alt = sp.BC_alt;

        movzx     ecx, WORD PTR [esp+49170]                     ;156.22
$LN111:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A, al     ;153.2
$LN112:

;;; 	start_regs.AF_alt = sp.AF_alt;

        movzx     eax, WORD PTR [esp+49176]                     ;157.22
$LN113:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+2, bp   ;154.2
$LN114:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+4, dx   ;155.2
$LN115:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+6, cx   ;156.2
$LN116:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+8, ax   ;157.2
$LN117:

;;; 	start_regs.HL = sp.HL;

        movzx     eax, WORD PTR [esp+49162]                     ;158.18
$LN118:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+10, ax  ;158.2
$LN119:

;;; 	start_regs.DE = sp.DE;

        movzx     eax, WORD PTR [esp+49160]                     ;159.18
$LN120:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+12, ax  ;159.2
$LN121:

;;; 	start_regs.BC = sp.BC;

        movzx     eax, WORD PTR [esp+49158]                     ;160.18
$LN122:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+14, ax  ;160.2
$LN123:

;;; 	start_regs.IY = sp.IY;

        movzx     eax, WORD PTR [esp+49168]                     ;161.18
$LN124:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+16, ax  ;161.2
$LN125:

;;; 	start_regs.IX = sp.IX;

        movzx     eax, WORD PTR [esp+49166]                     ;162.18
$LN126:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+18, ax  ;162.2
$LN127:

;;; 	start_regs.interrupt = (unsigned char)((sp.status_word&1)|((sp.status_word&4)>>1));

        movzx     eax, WORD PTR [esp+49188]                     ;163.42
$LN128:
        mov       ecx, eax                                      ;163.57
        and       ecx, 1                                        ;163.57
$LN129:
        mov       edx, eax                                      ;163.77
        and       edx, 4                                        ;163.77
$LN130:
        sar       edx, 1                                        ;163.81
        or        ecx, edx                                      ;163.81
$LN131:

;;; 	start_regs.R = sp.R;

        movzx     edx, BYTE PTR [esp+49178]                     ;164.17
$LN132:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+20, cl  ;163.2
$LN133:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+21, dl  ;164.2
$LN134:

;;; 	start_regs.AF = sp.AF;
;;; 	start_regs.SP = sp.SP;
;;; 	start_regs.interrupt_mode = (sp.status_word&8)?0:(sp.status_word&2)?2:1;

        test      al, 8                                         ;167.46
$LN135:
        movzx     edx, WORD PTR [esp+49164]                     ;165.18
$LN136:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+22, dx  ;165.2
$LN137:
        movzx     edx, WORD PTR [esp+49180]                     ;166.18
$LN138:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+24, dx  ;166.2
$LN139:
        je        $B6$13        ; Prob 60%                      ;167.46
                                ; LOE eax ebx esi edi
$B6$12:                         ; Preds $B6$11
        xor       eax, eax                                      ;167.46
        jmp       $B6$16        ; Prob 100%                     ;167.46
                                ; LOE eax ebx esi edi
$B6$13:                         ; Preds $B6$11
$LN140:
        test      al, 2                                         ;167.67
$LN141:
        je        $B6$15        ; Prob 60%                      ;167.46
                                ; LOE ebx esi edi
$B6$14:                         ; Preds $B6$13
        mov       eax, 2                                        ;167.46
        jmp       $B6$16        ; Prob 100%                     ;167.46
                                ; LOE eax ebx esi edi
$B6$15:                         ; Preds $B6$13
        mov       eax, 1                                        ;167.46
                                ; LOE eax ebx esi edi
$B6$16:                         ; Preds $B6$12 $B6$14 $B6$15
$LN142:

;;; 	start_regs.border_colour = sp.border;
;;; 	start_regs.PC = sp.PC;

        movzx     edx, WORD PTR [esp+49182]                     ;169.18
$LN143:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+26, al  ;167.2
$LN144:
        movzx     eax, BYTE PTR [esp+49186]                     ;168.29
$LN145:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+27, al  ;168.2
$LN146:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+28, dx  ;169.2
$LN147:

;;; }

        add       esp, 49192                                    ;170.1
        pop       ebp                                           ;170.1
        ret                                                     ;170.1
        ALIGN     4
                                ; LOE
; mark_end;
?load_sp@@YAXPAD@Z ENDP
.LN?load_sp@@YAXPAD@Z:
;?load_sp@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_sp@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_sna@@YAXPAD@Z
; -- Begin  ?load_sna@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_sna@@YAXPAD@Z

?load_sna@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): eax
$B7$1:                          ; Preds $B7$0

;;; {

$LN148:
        mov       eax, DWORD PTR [esp+4]                        ;54.1
	PUBLIC   ?load_sna$@@YAXPAD@Z
?load_sna$@@YAXPAD@Z::                                          ;
        push      edi                                           ;54.1
        push      ebp                                           ;54.1
        push      eax                                           ;54.1
        mov       eax, 49176                                    ;54.1
        call      __chkstk                                      ;54.1
        mov       eax, DWORD PTR [esp+49176]                    ;54.1
$LN149:

;;; 	FILE *f;
;;; 	SNA_HEADER header;
;;; 	unsigned char tmp[49152];
;;; 	long l;
;;; 
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;60.19
        push      eax                                           ;60.19
$LN150:
        call      _fopen                                        ;60.6
                                ; LOE eax ebx esi
$B7$20:                         ; Preds $B7$1
        add       esp, 8                                        ;60.6
        mov       edi, eax                                      ;60.6
                                ; LOE ebx esi edi
$B7$2:                          ; Preds $B7$20
$LN151:

;;; 	assert(f);

        test      edi, edi                                      ;61.2
        je        $B7$17        ; Prob 4%                       ;61.2
                                ; LOE ebx esi edi
$B7$3:                          ; Preds $B7$26 $B7$2
$LN152:

;;; 	fseek(f, 0, SEEK_END);

        push      2                                             ;62.14
        push      0                                             ;62.14
        push      edi                                           ;62.14
$LN153:
        call      _fseek                                        ;62.2
                                ; LOE ebx esi edi
$B7$4:                          ; Preds $B7$3
$LN154:
        push      edi                                           ;60.6
$LN155:

;;; 	l = ftell(f);

        call      _ftell                                        ;63.6
                                ; LOE eax ebx esi edi
$B7$21:                         ; Preds $B7$4
        mov       ebp, eax                                      ;63.6
                                ; LOE ebx ebp esi edi
$B7$5:                          ; Preds $B7$21
$LN156:

;;; 	fseek(f, 0, SEEK_SET);

        xor       edx, edx                                      ;64.2
$LN157:
        push      edx                                           ;64.14
        push      edx                                           ;64.14
        push      edi                                           ;64.14
$LN158:
        call      _fseek                                        ;64.2
                                ; LOE ebx ebp esi edi
$B7$22:                         ; Preds $B7$5
        add       esp, 28                                       ;64.2
                                ; LOE ebx ebp esi edi
$B7$6:                          ; Preds $B7$22
$LN159:

;;; 	assert(l==49179);//handle 128k snaps later

        cmp       ebp, 49179                                    ;65.2
        je        $B7$8         ; Prob 40%                      ;65.2
                                ; LOE ebx esi edi
$B7$7:                          ; Preds $B7$6
        push      65                                            ;65.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;65.2
        push      OFFSET FLAT: ??_C@_08A@l?$DN?$DN49179?$AA@    ;65.2
        call      __assert                                      ;65.2
                                ; LOE ebx esi edi
$B7$23:                         ; Preds $B7$7
        add       esp, 12                                       ;65.2
                                ; LOE ebx esi edi
$B7$8:                          ; Preds $B7$23 $B7$6
$LN160:

;;; 
;;; 	fread(&header, sizeof(SNA_HEADER), 1, f);

        lea       edx, DWORD PTR [esp+49152]                    ;67.9
$LN161:
        push      edi                                           ;60.6
        push      1                                             ;60.6
        push      27                                            ;60.6
        push      edx                                           ;60.6
$LN162:
        call      _fread                                        ;67.2
                                ; LOE ebx esi edi
$B7$9:                          ; Preds $B7$8
$LN163:

;;; 	fread(tmp, 49152, 1, f);

        lea       edx, DWORD PTR [esp+16]                       ;68.8
$LN164:
        push      edi                                           ;60.6
        push      1                                             ;60.6
        push      49152                                         ;60.6
        push      edx                                           ;60.6
$LN165:
        call      _fread                                        ;68.2
                                ; LOE ebx esi edi
$B7$10:                         ; Preds $B7$9
$LN166:
        push      edi                                           ;60.6
$LN167:

;;; 	fclose(f);

        call      _fclose                                       ;69.2
                                ; LOE ebx esi
$B7$24:                         ; Preds $B7$10
        add       esp, 36                                       ;69.2
                                ; LOE ebx esi
$B7$11:                         ; Preds $B7$24
$LN168:

;;; 	machine->reset_machine();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;70.11
        call      ?reset_machine@MACHINE@@QAEXXZ                ;70.11
                                ; LOE ebx esi
$B7$12:                         ; Preds $B7$11
$LN169:

;;; 	machine->set_ram(0x4000, tmp, 49152);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;71.11
$LN170:
        lea       eax, DWORD PTR [esp]                          ;71.27
$LN171:
        push      49152                                         ;71.32
        push      eax                                           ;71.32
        push      16384                                         ;71.32
$LN172:
        call      ?set_ram@MACHINE@@QAEXGPAEI@Z                 ;71.11
                                ; LOE ebx esi
$B7$13:                         ; Preds $B7$12
$LN173:

;;; 	machine->update_screen();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;72.11
        call      ?update_screen@MACHINE@@QAEXXZ                ;72.11
                                ; LOE ebx esi
$B7$14:                         ; Preds $B7$13
$LN174:

;;; 
;;; 	memset(&start_regs, 0, sizeof(START_REGS));

        mov       edx, OFFSET FLAT: ?start_regs@@4USTART_REGS@@A ;74.9
$LN175:
        xor       eax, eax                                      ;74.2
        mov       DWORD PTR [edx], eax                          ;74.2
        mov       DWORD PTR [edx+4], eax                        ;74.2
        mov       DWORD PTR [edx+8], eax                        ;74.2
        mov       DWORD PTR [edx+12], eax                       ;74.2
        mov       DWORD PTR [edx+16], eax                       ;74.2
        mov       DWORD PTR [edx+20], eax                       ;74.2
        mov       DWORD PTR [edx+24], eax                       ;74.2
        mov       DWORD PTR [edx+28], eax                       ;74.2
                                ; LOE ebx esi
$B7$15:                         ; Preds $B7$14
$LN176:

;;; 	start_regs.I = header.I;

        movzx     eax, BYTE PTR [esp+49152]                     ;75.17
$LN177:

;;; 	start_regs.HL_alt = header.HL_alt;

        movzx     ebp, WORD PTR [esp+49153]                     ;76.22
$LN178:

;;; 	start_regs.DE_alt = header.DE_alt;

        movzx     edi, WORD PTR [esp+49155]                     ;77.22
$LN179:

;;; 	start_regs.BC_alt = header.BC_alt;

        movzx     edx, WORD PTR [esp+49157]                     ;78.22
$LN180:

;;; 	start_regs.AF_alt = header.AF_alt;

        movzx     ecx, WORD PTR [esp+49159]                     ;79.22
$LN181:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A, al     ;75.2
$LN182:

;;; 	start_regs.HL = header.HL;

        movzx     eax, WORD PTR [esp+49161]                     ;80.18
$LN183:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+2, bp   ;76.2
$LN184:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+4, di   ;77.2
$LN185:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+6, dx   ;78.2
$LN186:

;;; 	start_regs.DE = header.DE;
;;; 	start_regs.BC = header.BC;
;;; 	start_regs.IY = header.IY;
;;; 	start_regs.IX = header.IX;
;;; 	start_regs.interrupt = header.interrupt;
;;; 	start_regs.R = header.R;
;;; 	start_regs.AF = header.AF;
;;; 	start_regs.SP = header.SP;

        movzx     edx, WORD PTR [esp+49175]                     ;88.18
$LN187:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+8, cx   ;79.2
$LN188:

;;; 	start_regs.interrupt_mode = header.interrupt_mode;
;;; 	start_regs.border_colour = header.border_colour;
;;; 
;;; 	//retn()
;;; 	start_regs.PC = machine->peek_fastw(start_regs.SP);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;93.27
$LN189:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+10, ax  ;80.2
$LN190:
        movzx     eax, WORD PTR [esp+49163]                     ;81.18
$LN191:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+12, ax  ;81.2
$LN192:
        movzx     eax, WORD PTR [esp+49165]                     ;82.18
$LN193:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+14, ax  ;82.2
$LN194:
        movzx     eax, WORD PTR [esp+49167]                     ;83.18
$LN195:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+16, ax  ;83.2
$LN196:
        movzx     eax, WORD PTR [esp+49169]                     ;84.18
$LN197:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+18, ax  ;84.2
$LN198:
        movzx     eax, BYTE PTR [esp+49171]                     ;85.25
$LN199:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+20, al  ;85.2
$LN200:
        movzx     eax, BYTE PTR [esp+49172]                     ;86.17
$LN201:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+21, al  ;86.2
$LN202:
        movzx     eax, WORD PTR [esp+49173]                     ;87.18
$LN203:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+22, ax  ;87.2
$LN204:
        movzx     eax, BYTE PTR [esp+49177]                     ;89.30
$LN205:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+24, dx  ;88.2
$LN206:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+26, al  ;89.2
$LN207:
        movzx     eax, BYTE PTR [esp+49178]                     ;90.29
$LN208:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+27, al  ;90.2
$LN209:
        push      edx                                           ;88.2
$LN210:
        call      ?peek_fastw@MACHINE@@QAEGG@Z                  ;93.27
                                ; LOE eax ebx esi
$B7$16:                         ; Preds $B7$15
$LN211:

;;; 	start_regs.SP += 2;
;;; 	start_regs.interrupt = (start_regs.interrupt&0xfe)|(start_regs.interrupt>>1);

        movzx     edx, BYTE PTR ?start_regs@@4USTART_REGS@@A+20 ;95.26
$LN212:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+28, ax  ;93.2
$LN213:
        movzx     eax, WORD PTR ?start_regs@@4USTART_REGS@@A+24 ;94.2
        add       eax, 2                                        ;94.2
$LN214:
        mov       ecx, edx                                      ;95.47
$LN215:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+24, ax  ;94.2
$LN216:
        and       ecx, -2                                       ;95.47
$LN217:
        sar       edx, 1                                        ;95.76
        or        ecx, edx                                      ;95.76
$LN218:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+20, cl  ;95.2
$LN219:

;;; 
;;; return;

        add       esp, 49180                                    ;97.1
        pop       ebp                                           ;97.1
        pop       edi                                           ;97.1
        ret                                                     ;97.1
                                ; LOE
$B7$17:                         ; Preds $B7$2                   ; Infreq
$LN220:
        push      61                                            ;61.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;61.2
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;61.2
        call      __assert                                      ;61.2
                                ; LOE ebx esi edi
$B7$26:                         ; Preds $B7$17                  ; Infreq
        add       esp, 12                                       ;61.2
        jmp       $B7$3         ; Prob 100%                     ;61.2
        ALIGN     4
                                ; LOE ebx esi edi
; mark_end;
?load_sna@@YAXPAD@Z ENDP
.LN?load_sna@@YAXPAD@Z:
;?load_sna@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_sna@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_z80@@YAXPAD@Z
; -- Begin  ?load_z80@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_z80@@YAXPAD@Z

?load_z80@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): eax
$B8$1:                          ; Preds $B8$0

;;; {

$LN221:
        mov       eax, DWORD PTR [esp+4]                        ;231.1
	PUBLIC   ?load_z80$@@YAXPAD@Z
?load_z80$@@YAXPAD@Z::                                          ;
        push      edi                                           ;231.1
        push      esi                                           ;231.1
        push      ebp                                           ;231.1
        push      ebx                                           ;231.1
        push      eax                                           ;231.1
        mov       eax, 131172                                   ;231.1
        call      __chkstk                                      ;231.1
        mov       eax, DWORD PTR [esp+131172]                   ;231.1
$LN222:

;;; 	FILE *f;
;;; 	Z80_HEADER v1;
;;; 	Z80_V201_HEADER v2;
;;; 	Z80_V300_HEADER v3;
;;; 	int version;
;;; 
;;; 	version = 1;
;;; 
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;240.19
        push      eax                                           ;240.19
$LN223:
        call      _fopen                                        ;240.6
                                ; LOE eax ebx ebp edi
$B8$103:                        ; Preds $B8$1
        add       esp, 8                                        ;240.6
        mov       esi, eax                                      ;240.6
                                ; LOE ebx ebp esi edi
$B8$2:                          ; Preds $B8$103
$LN224:

;;; 	assert(f);

        test      esi, esi                                      ;241.2
        je        $B8$98        ; Prob 4%                       ;241.2
                                ; LOE ebx ebp esi edi
$B8$3:                          ; Preds $B8$120 $B8$2
$LN225:

;;; 	fread(&v1, sizeof(Z80_HEADER), 1, f);

        lea       edx, DWORD PTR [esp+98336]                    ;242.9
$LN226:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      30                                            ;240.6
        push      edx                                           ;240.6
$LN227:
        call      _fread                                        ;242.2
                                ; LOE ebx ebp esi edi
$B8$104:                        ; Preds $B8$3
        add       esp, 16                                       ;242.2
                                ; LOE ebx ebp esi edi
$B8$4:                          ; Preds $B8$104
$LN228:

;;; 
;;; 	if (v1.flags==255) v1.flags = 1;

        movzx     edx, BYTE PTR [esp+98348]                     ;244.6
$LN229:
        cmp       edx, 255                                      ;244.2
        jne       $B8$6         ; Prob 84%                      ;244.2
                                ; LOE ebx ebp esi edi
$B8$5:                          ; Preds $B8$4
$LN230:
        mov       BYTE PTR [esp+98348], 1                       ;244.21
                                ; LOE ebx ebp esi edi
$B8$6:                          ; Preds $B8$5 $B8$4
$LN231:

;;; 
;;; 	memset(&start_regs, 0, sizeof(START_REGS));

        mov       ecx, OFFSET FLAT: ?start_regs@@4USTART_REGS@@A ;246.9
$LN232:
        xor       edx, edx                                      ;246.2
        mov       DWORD PTR [ecx], edx                          ;246.2
        mov       DWORD PTR [ecx+4], edx                        ;246.2
        mov       DWORD PTR [ecx+8], edx                        ;246.2
        mov       DWORD PTR [ecx+12], edx                       ;246.2
        mov       DWORD PTR [ecx+16], edx                       ;246.2
        mov       DWORD PTR [ecx+20], edx                       ;246.2
        mov       DWORD PTR [ecx+24], edx                       ;246.2
        mov       DWORD PTR [ecx+28], edx                       ;246.2
                                ; LOE ebx ebp esi edi
$B8$7:                          ; Preds $B8$6
$LN233:

;;; 	start_regs.I =		v1.I;

        movzx     edx, BYTE PTR [esp+98346]                     ;247.18
$LN234:

;;; 	start_regs.HL_alt = swabw(v1.HL_alt);

        movzx     ecx, WORD PTR [esp+98355]                     ;248.28
$LN235:

;;; 	start_regs.DE_alt = swabw(v1.DE_alt);
;;; 	start_regs.BC_alt = swabw(v1.BC_alt);
;;; 	start_regs.AF_alt = ((unsigned short)v1.A_alt<<8)|(v1.F_alt);
;;; 	start_regs.HL =		swabw(v1.HL);
;;; 	start_regs.DE =		swabw(v1.DE);
;;; 	start_regs.BC =		swabw(v1.BC);
;;; 	start_regs.IY =		swabw(v1.IY);
;;; 	start_regs.IX =		swabw(v1.IX);
;;; 	start_regs.interrupt =		(v1.iff1&1)|((v1.iff2&1)<<1);
;;; 	start_regs.R =		v1.R&0x7f;
;;; 	start_regs.R7 =		(v1.flags&1)*0x80;

        movzx     eax, BYTE PTR [esp+98348]                     ;259.20
$LN236:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A, dl     ;247.2
$LN237:
        movzx     edx, WORD PTR [esp+98353]                     ;249.28
$LN238:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+2, cx   ;248.2
$LN239:
        movzx     ecx, BYTE PTR [esp+98357]                     ;251.39
$LN240:
        shl       ecx, 8                                        ;251.49
$LN241:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+4, dx   ;249.2
$LN242:
        movzx     edx, WORD PTR [esp+98351]                     ;250.28
$LN243:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+6, dx   ;250.2
$LN244:
        movzx     edx, BYTE PTR [esp+98358]                     ;251.53
        or        ecx, edx                                      ;251.53
$LN245:
        movzx     edx, WORD PTR [esp+98340]                     ;252.25
$LN246:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+8, cx   ;251.2
$LN247:
        movzx     ecx, BYTE PTR [esp+98363]                     ;257.27
$LN248:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+10, dx  ;252.2
$LN249:
        movzx     edx, WORD PTR [esp+98349]                     ;253.25
$LN250:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+12, dx  ;253.2
$LN251:
        and       ecx, 1                                        ;257.35
$LN252:
        movzx     edx, WORD PTR [esp+98338]                     ;254.25
$LN253:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+14, dx  ;254.2
$LN254:
        movzx     edx, WORD PTR [esp+98359]                     ;255.25
$LN255:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+16, dx  ;255.2
$LN256:
        movzx     edx, WORD PTR [esp+98361]                     ;256.25
$LN257:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+18, dx  ;256.2
$LN258:
        movzx     edx, BYTE PTR [esp+98364]                     ;257.40
$LN259:
        and       edx, 1                                        ;257.48
$LN260:
        add       edx, edx                                      ;257.52
        or        ecx, edx                                      ;257.52
$LN261:
        movzx     edx, BYTE PTR [esp+98347]                     ;258.18
$LN262:
        and       edx, 127                                      ;258.23
$LN263:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+20, cl  ;257.2
$LN264:

;;; 	start_regs.AF = ((unsigned short)v1.A<<8)|(v1.F);

        movzx     ecx, BYTE PTR [esp+98336]                     ;260.35
$LN265:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+21, dl  ;258.2
$LN266:
        mov       edx, eax                                      ;259.32
        shl       edx, 7                                        ;259.32
$LN267:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+31, dl  ;259.2
$LN268:
        movzx     edx, BYTE PTR [esp+98337]                     ;260.45
$LN269:
        shl       ecx, 8                                        ;260.41
$LN270:
        or        ecx, edx                                      ;260.45
$LN271:

;;; 	start_regs.SP =		swabw(v1.SP);

        movzx     edx, WORD PTR [esp+98344]                     ;261.25
$LN272:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+22, cx  ;260.2
$LN273:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+24, dx  ;261.2
$LN274:

;;; 	start_regs.interrupt_mode = v1.flags2&3;

        movzx     edx, BYTE PTR [esp+98365]                     ;262.30
$LN275:
        and       edx, 3                                        ;262.40
$LN276:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+26, dl  ;262.2
$LN277:

;;; 	start_regs.border_colour =	(v1.flags>>1)&7;

        mov       edx, eax                                      ;263.40
        sar       edx, 1                                        ;263.40
$LN278:
        and       edx, 7                                        ;263.43
$LN279:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+27, dl  ;263.2
$LN280:

;;; 	start_regs.PC = swabw(v1.PC);

        movzx     edx, WORD PTR [esp+98342]                     ;264.24
$LN281:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+28, dx  ;264.2
$LN282:

;;; 
;;; #pragma message("startup regs from Z80 can contain more!")
;;; 
;;; 	if (v1.PC==0)

        test      edx, edx                                      ;268.2
        jne       $B8$74        ; Prob 5%                       ;268.2
                                ; LOE eax ebx ebp esi edi
$B8$8:                          ; Preds $B8$7
$LN283:

;;; 	{
;;; 		assert((v1.flags&(1<<5))==0);//deal with compression later

        test      al, 32                                        ;270.3
        je        $B8$10        ; Prob 84%                      ;270.3
                                ; LOE ebx ebp esi edi
$B8$9:                          ; Preds $B8$8
        push      270                                           ;270.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;270.3
        push      OFFSET FLAT: ??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@ ;270.3
        call      __assert                                      ;270.3
                                ; LOE ebx ebp esi edi
$B8$105:                        ; Preds $B8$9
        add       esp, 12                                       ;270.3
                                ; LOE ebx ebp esi edi
$B8$10:                         ; Preds $B8$105 $B8$8
$LN284:

;;; 
;;; 		fread(&v2, sizeof(Z80_V201_HEADER), 1, f);

        lea       edx, DWORD PTR [esp+131136]                   ;272.10
$LN285:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      25                                            ;240.6
        push      edx                                           ;240.6
$LN286:
        call      _fread                                        ;272.3
                                ; LOE ebx ebp esi edi
$B8$106:                        ; Preds $B8$10
        add       esp, 16                                       ;272.3
                                ; LOE ebx ebp esi edi
$B8$11:                         ; Preds $B8$106
$LN287:

;;; 		version++;
;;; 		assert(v2.extra_header_size == 23 || v2.extra_header_size == 54);

        movzx     ecx, WORD PTR [esp+131136]                    ;274.3
        cmp       ecx, 23                                       ;274.3
        je        $B8$15        ; Prob 16%                      ;274.3
                                ; LOE ecx ebx ebp esi edi
$B8$12:                         ; Preds $B8$11
        cmp       ecx, 54                                       ;274.3
        je        $B8$15        ; Prob 40%                      ;274.3
                                ; LOE ecx ebx ebp esi edi
$B8$13:                         ; Preds $B8$12
        push      274                                           ;274.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;274.3
        push      OFFSET FLAT: ??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@ ;274.3
        call      __assert                                      ;274.3
                                ; LOE ebx ebp esi edi
$B8$107:                        ; Preds $B8$13
        add       esp, 12                                       ;274.3
                                ; LOE ebx ebp esi edi
$B8$14:                         ; Preds $B8$107
$LN288:

;;; 
;;; 		start_regs.port_7ffd = v2.samram_7FFD;
;;; 
;;; 		if (v2.extra_header_size > sizeof(Z80_V201_HEADER))

        movzx     ecx, WORD PTR [esp+131136]                    ;278.7
                                ; LOE ecx ebx ebp esi edi
$B8$15:                         ; Preds $B8$14 $B8$12 $B8$11
$LN289:
        movzx     edx, BYTE PTR [esp+131141]                    ;276.26
$LN290:
        mov       BYTE PTR ?start_regs@@4USTART_REGS@@A+30, dl  ;276.3
$LN291:
        cmp       ecx, 25                                       ;278.3
        jbe       $B8$17        ; Prob 78%                      ;278.3
                                ; LOE ebx ebp esi edi
$B8$16:                         ; Preds $B8$15
$LN292:

;;; 		{
;;; 			version++;
;;; 			fread(&v3, sizeof(Z80_V300_HEADER), 1, f);

        lea       edx, DWORD PTR [esp+98304]                    ;281.11
$LN293:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      31                                            ;240.6
        push      edx                                           ;240.6
$LN294:
        call      _fread                                        ;281.4
                                ; LOE ebx ebp esi edi
$B8$108:                        ; Preds $B8$16
        add       esp, 16                                       ;281.4
                                ; LOE ebx ebp esi edi
$B8$17:                         ; Preds $B8$108 $B8$15
$LN295:

;;; 		}
;;; 
;;; 		start_regs.PC = swabw(v2.PC);

        movzx     edx, WORD PTR [esp+131138]                    ;284.25
$LN296:
        mov       WORD PTR ?start_regs@@4USTART_REGS@@A+28, dx  ;284.3
$LN297:

;;; 
;;; 		if (v2.hardware_mode == 0 || v2.hardware_mode == 1)

        movzx     edx, BYTE PTR [esp+131140]                    ;286.7
$LN298:
        test      edx, edx                                      ;286.3
        je        $B8$73        ; Prob 5%                       ;286.3
                                ; LOE edx ebx ebp esi edi
$B8$18:                         ; Preds $B8$17
        cmp       edx, 1                                        ;286.3
        je        $B8$73        ; Prob 16%                      ;286.3
                                ; LOE ebx ebp esi edi
$B8$19:                         ; Preds $B8$18
$LN299:

;;; 			machine->reinit_machine(SPEC_48K);
;;; 		else
;;; 			machine->reinit_machine(SPEC_128K);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;289.13
$LN300:
        push      2                                             ;289.28
$LN301:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;289.13
                                ; LOE ebx ebp esi edi
$B8$21:                         ; Preds $B8$73 $B8$19 $B8$61
$LN302:

;;; 
;;; 		for(;;)
;;; 		{
;;; 			unsigned short len;
;;; 			unsigned char  page;
;;; 			unsigned short dest=0;
;;; 			unsigned char tmp[0x4000];
;;; 			unsigned char tmp2[0x4000];
;;; 
;;; 			fread(&len, sizeof(short), 1, f);

        lea       edx, DWORD PTR [esp+131168]                   ;299.11
$LN303:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      2                                             ;240.6
        push      edx                                           ;240.6
$LN304:
        call      _fread                                        ;299.4
                                ; LOE esi
$B8$109:                        ; Preds $B8$21
        add       esp, 16                                       ;299.4
                                ; LOE esi
$B8$22:                         ; Preds $B8$109
$LN305:

;;; 			if (feof(f)) break;

        mov       edx, DWORD PTR [esi+12]                       ;300.8
        test      dl, 16                                        ;300.8
$LN306:
        jne       $B8$69        ; Prob 20%                      ;300.4
                                ; LOE esi
$B8$23:                         ; Preds $B8$22
$LN307:

;;; 			fread(&page, sizeof(char), 1, f);

        lea       ecx, DWORD PTR [esp+131172]                   ;301.11
$LN308:
        push      esi                                           ;240.6
$LN309:
        mov       edx, 1                                        ;301.4
$LN310:
        push      edx                                           ;240.6
        push      edx                                           ;240.6
        push      ecx                                           ;240.6
$LN311:
        call      _fread                                        ;301.4
                                ; LOE esi
$B8$110:                        ; Preds $B8$23
        add       esp, 16                                       ;301.4
                                ; LOE esi
$B8$24:                         ; Preds $B8$110
$LN312:

;;; 			if (feof(f)) break;

        mov       edx, DWORD PTR [esi+12]                       ;302.8
        test      dl, 16                                        ;302.8
$LN313:
        jne       $B8$69        ; Prob 6%                       ;302.4
                                ; LOE esi
$B8$25:                         ; Preds $B8$24
$LN314:

;;; 
;;; 			assert(page>=0 && page <= 11);

        movzx     ebx, BYTE PTR [esp+131172]                    ;304.4
        test      ebx, ebx                                      ;304.4
        jl        $B8$27        ; Prob 16%                      ;304.4
                                ; LOE ebx esi
$B8$26:                         ; Preds $B8$25
        cmp       ebx, 11                                       ;304.4
        jle       $B8$29        ; Prob 78%                      ;304.4
                                ; LOE ebx esi
$B8$27:                         ; Preds $B8$26 $B8$25
        push      304                                           ;304.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;304.4
        push      OFFSET FLAT: ??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@ ;304.4
        call      __assert                                      ;304.4
                                ; LOE esi
$B8$111:                        ; Preds $B8$27
        add       esp, 12                                       ;304.4
                                ; LOE esi
$B8$28:                         ; Preds $B8$111
$LN315:

;;; 
;;; 			//normal banks are 5,2,0 (0x4000,0x8000,0xC000)
;;; 
;;; 			if (v2.hardware_mode == 0 || v2.hardware_mode == 1)
;;; 			{
;;; 				switch (page)

        movzx     ebx, BYTE PTR [esp+131172]                    ;310.13
                                ; LOE ebx esi
$B8$29:                         ; Preds $B8$26 $B8$28
$LN316:
        movzx     edx, BYTE PTR [esp+131140]                    ;308.8
$LN317:
        test      edx, edx                                      ;308.4
        jne       $B8$38        ; Prob 50%                      ;308.4
                                ; LOE edx ebx esi
$B8$30:                         ; Preds $B8$38 $B8$29
$LN318:
        cmp       ebx, 4                                        ;310.5
        je        $B8$37        ; Prob 25%                      ;310.5
                                ; LOE ebx esi
$B8$31:                         ; Preds $B8$30
        cmp       ebx, 5                                        ;310.5
        jne       $B8$33        ; Prob 67%                      ;310.5
                                ; LOE ebx esi
$B8$32:                         ; Preds $B8$31
$LN319:

;;; 				{
;;; 					case 4:
;;; 						dest = 0x8000;
;;; 						break;
;;; 					case 5:
;;; 						dest = 0xC000;

        mov       ebx, 49152                                    ;316.7
        jmp       $B8$53        ; Prob 100%                     ;316.7
        ALIGN     4
                                ; LOE ebx esi
$B8$33:                         ; Preds $B8$31
$LN320:
        cmp       ebx, 8                                        ;310.5
        jne       $B8$35        ; Prob 50%                      ;310.5
                                ; LOE esi
$B8$34:                         ; Preds $B8$33
$LN321:

;;; 						break;
;;; 					case 8:
;;; 						dest = 0x4000;

        mov       ebx, 16384                                    ;319.7
        jmp       $B8$53        ; Prob 100%                     ;319.7
        ALIGN     4
                                ; LOE ebx esi
$B8$35:                         ; Preds $B8$33
$LN322:

;;; 						break;
;;; 					default:
;;; 						assert(0);

        push      322                                           ;322.7
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;322.7
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;322.7
        call      __assert                                      ;322.7
                                ; LOE esi
$B8$112:                        ; Preds $B8$35
        add       esp, 12                                       ;322.7
                                ; LOE esi
$B8$36:                         ; Preds $B8$112
        xor       ebx, ebx                                      ;
        jmp       $B8$53        ; Prob 100%                     ;
        ALIGN     4
                                ; LOE ebx esi
$B8$37:                         ; Preds $B8$30
$LN323:
        mov       ebx, 32768                                    ;313.7
        jmp       $B8$53        ; Prob 100%                     ;313.7
        ALIGN     4
                                ; LOE ebx esi
$B8$38:                         ; Preds $B8$29
$LN324:
        cmp       edx, 1                                        ;308.4
        je        $B8$30        ; Prob 16%                      ;308.4
                                ; LOE ebx esi
$B8$39:                         ; Preds $B8$38
$LN325:

;;; 				}
;;; 			}
;;; 			else
;;; 			{
;;; 				switch (page)

        add       ebx, -3                                       ;327.5
        cmp       ebx, 7                                        ;327.5
        ja        $B8$51        ; Prob 50%                      ;327.5
                                ; LOE ebx esi
$B8$40:                         ; Preds $B8$39
        mov       edx, DWORD PTR $$1$$TPKT$5_0$0$4[0+ebx*4]     ;327.5
        jmp       edx                                           ;327.5
        ALIGN     4
                                ; LOE ebx esi
$$1$5_0$TAG$a$0$4::
$$1$5_0$TAG$9$0$4::
$$1$5_0$TAG$8$0$4::
$$1$5_0$TAG$7$0$4::
$$1$5_0$TAG$6$0$4::
$$1$5_0$TAG$5$0$4::
$$1$5_0$TAG$4$0$4::
$$1$5_0$TAG$3$0$4::
$B8$49:                         ; Preds $B8$40 $B8$40 $B8$40 $B8$40 $B8$40
                                ;       $B8$40 $B8$40 $B8$40
$LN326:

;;; 				{
;;; 					case 3:
;;; 					case 4:
;;; 					case 5:
;;; 					case 6:
;;; 					case 7:
;;; 					case 8:
;;; 					case 9:
;;; 					case 10:
;;; 						page -= 3;
;;; 						machine->page_ram(page);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;338.16
$LN327:
        movzx     ebx, bl                                       ;337.7
        mov       BYTE PTR [esp+131172], bl                     ;337.7
$LN328:
        push      ebx                                           ;338.25
$LN329:
        call      ?page_ram@MACHINE@@QAEXH@Z                    ;338.16
                                ; LOE esi
$B8$50:                         ; Preds $B8$49
$LN330:

;;; 						dest = 0xC000;

        mov       ebx, 49152                                    ;339.7
        jmp       $B8$53        ; Prob 100%                     ;339.7
        ALIGN     4
                                ; LOE ebx esi
$B8$51:                         ; Preds $B8$39
$LN331:

;;; 						break;
;;; 					default:
;;; 						assert(0);

        push      342                                           ;342.7
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;342.7
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;342.7
        call      __assert                                      ;342.7
                                ; LOE esi
$B8$113:                        ; Preds $B8$51
        add       esp, 12                                       ;342.7
                                ; LOE esi
$B8$52:                         ; Preds $B8$113
        xor       ebx, ebx                                      ;
                                ; LOE ebx esi
$B8$53:                         ; Preds $B8$36 $B8$52 $B8$37 $B8$32 $B8$34
                                ;       $B8$50
$LN332:

;;; 				}
;;; 			}
;;; 
;;; 			if (len == 0xffff)

        movzx     edx, WORD PTR [esp+131168]                    ;346.8
$LN333:
        cmp       edx, 65535                                    ;346.4
        je        $B8$67        ; Prob 16%                      ;346.4
                                ; LOE edx ebx esi
$B8$54:                         ; Preds $B8$53
$LN334:

;;; 				fread(tmp, 0x4000, 1, f);
;;; 			else
;;; 			{
;;; 				//decompress
;;; 				int i = 0;
;;; 				int c;
;;; 
;;; 				fread(tmp2, len, 1, f);

        lea       ecx, DWORD PTR [esp+98368]                    ;354.11
$LN335:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      edx                                           ;240.6
        push      ecx                                           ;240.6
$LN336:
        call      _fread                                        ;354.5
                                ; LOE ebx esi
$B8$114:                        ; Preds $B8$54
        add       esp, 16                                       ;354.5
                                ; LOE ebx esi
$B8$55:                         ; Preds $B8$114
        mov       DWORD PTR [esp+131164], esi                   ;
        xor       ebp, ebp                                      ;
        xor       ecx, ecx                                      ;
                                ; LOE ecx ebx ebp
$B8$56:                         ; Preds $B8$59 $B8$55
$LN337:

;;; 				c = 0;
;;; 				do
;;; 				{
;;; 					if (tmp2[c] == 0xED && tmp2[c+1] == 0xED)

        movzx     eax, BYTE PTR [esp+ecx+98368]                 ;358.10
$LN338:
        cmp       eax, 237                                      ;358.6
        jne       $B8$58        ; Prob 10%                      ;358.6
                                ; LOE ecx ebx ebp
$B8$57:                         ; Preds $B8$56
$LN339:
        movzx     eax, BYTE PTR [esp+ecx+98369]                 ;358.29
$LN340:
        cmp       eax, 237                                      ;358.6
        je        $B8$62        ; Prob 16%                      ;358.6
                                ; LOE ecx ebx ebp
$B8$58:                         ; Preds $B8$57 $B8$56
        mov       edx, ecx                                      ;358.6
$LN341:

;;; 					{
;;; 						c += 2;
;;; 						while (tmp2[c]--)
;;; 							tmp[i++] = tmp2[c+1];
;;; 						c += 2;
;;; 					}
;;; 					else
;;; 					{
;;; 						tmp[i++]=tmp2[c++];

        movzx     eax, BYTE PTR [esp+edx+98368]                 ;367.16
$LN342:
        add       ecx, 1                                        ;367.21
$LN343:
        mov       esi, ebp                                      ;358.6
$LN344:
        add       ebp, 1                                        ;367.11
$LN345:
        mov       BYTE PTR [esp+esi+114752], al                 ;367.7
                                ; LOE ecx ebx ebp
$B8$59:                         ; Preds $B8$58 $B8$66
$LN346:

;;; 					}
;;; 				} while (i < 16384);

        cmp       ebp, 16384                                    ;369.18
        jl        $B8$56        ; Prob 90%                      ;369.18
                                ; LOE ecx ebx ebp
$B8$60:                         ; Preds $B8$59
        mov       esi, DWORD PTR [esp+131164]                   ;
                                ; LOE ebx esi
$B8$61:                         ; Preds $B8$115 $B8$60
$LN347:

;;; 			}
;;; 
;;; 			machine->set_ram(dest, tmp, 0x4000);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;372.13
$LN348:
        lea       edx, DWORD PTR [esp+114752]                   ;372.27
$LN349:
        push      16384                                         ;372.32
        push      edx                                           ;372.32
        push      ebx                                           ;372.32
$LN350:
        call      ?set_ram@MACHINE@@QAEXGPAEI@Z                 ;372.13
        jmp       $B8$21        ; Prob 100%                     ;372.13
        ALIGN     4
                                ; LOE esi
$B8$62:                         ; Preds $B8$57                  ; Infreq
$LN351:
        movzx     edx, BYTE PTR [esp+ecx+98370]                 ;361.14
$LN352:
        lea       edi, DWORD PTR [ecx+2]                        ;363.7
$LN353:
        lea       eax, DWORD PTR [edx-1]                        ;361.14
$LN354:
        test      edx, edx                                      ;361.7
$LN355:
        mov       BYTE PTR [esp+ecx+98370], al                  ;361.14
$LN356:
        je        $B8$66        ; Prob 2%                       ;361.7
                                ; LOE eax ecx ebx ebp edi
$B8$63:                         ; Preds $B8$62                  ; Infreq
        lea       esi, DWORD PTR [ecx+3]                        ;
        
                                ; LOE eax ecx ebx ebp esi edi
$B8$64:                         ; Preds $B8$64 $B8$63           ; Infreq
$LN357:
        movzx     edx, BYTE PTR [esp+esi+98368]                 ;362.19
$LN358:
        mov       BYTE PTR [esp+ebp+114752], dl                 ;362.8
$LN359:
        mov       edx, eax                                      ;361.14
        add       eax, -1                                       ;361.14
        movzx     edx, dl                                       ;361.14
        mov       BYTE PTR [esp+edi+98368], al                  ;361.14
$LN360:
        add       ebp, 1                                        ;362.12
$LN361:
        test      edx, edx                                      ;361.7
        jne       $B8$64        ; Prob 90%                      ;361.7
                                ; LOE eax ecx ebx ebp esi edi
$B8$66:                         ; Preds $B8$64 $B8$62           ; Infreq
$LN362:
        add       ecx, 4                                        ;363.7
        jmp       $B8$59        ; Prob 100%                     ;363.7
        ALIGN     4
                                ; LOE ecx ebx ebp
$B8$67:                         ; Preds $B8$53                  ; Infreq
$LN363:
        lea       edx, DWORD PTR [esp+114752]                   ;347.11
$LN364:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      16384                                         ;240.6
        push      edx                                           ;240.6
$LN365:
        call      _fread                                        ;347.5
                                ; LOE ebx esi
$B8$115:                        ; Preds $B8$67                  ; Infreq
        add       esp, 16                                       ;347.5
        jmp       $B8$61        ; Prob 100%                     ;347.5
        ALIGN     4
                                ; LOE ebx esi
$B8$69:                         ; Preds $B8$22 $B8$24           ; Infreq
$LN366:

;;; 		}
;;; 
;;; 		//page in the correct ram
;;; 		out(0x7FFD, v2.samram_7FFD);

        movzx     eax, BYTE PTR [esp+131141]                    ;376.15
        push      eax                                           ;376.15
        push      32765                                         ;376.15
$LN367:
        call      ?out@@YAXGE@Z                                 ;376.3
                                ; LOE ebx ebp edi
$B8$116:                        ; Preds $B8$69                  ; Infreq
        add       esp, 8                                        ;376.3
                                ; LOE ebx ebp edi
$B8$70:                         ; Preds $B8$116                 ; Infreq
$LN368:

;;; 
;;; 		machine->update_screen();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;378.12
        call      ?update_screen@MACHINE@@QAEXXZ                ;378.12
                                ; LOE ebx ebp edi
$B8$71:                         ; Preds $B8$70                  ; Infreq
$LN369:

;;; 	}
;;; 	else
;;; 	{
;;; 		unsigned char tmp[49152];
;;; 
;;; 		machine->reinit_machine(SPEC_48K);
;;; 
;;; 		if (v1.flags&(1<<5))
;;; 		{
;;; 			//decompress
;;; 			char tmp2[49152];
;;; 			int i = 0;
;;; 			int c;
;;; 
;;; 			fread(tmp2, 49152, 1, f);
;;; 			c = 0;
;;; 			do
;;; 			{
;;; 				if (tmp2[c] == 0 && tmp2[c+1] == 0xED && tmp2[c+2] == 0xED && tmp2[c+3] == 0)
;;; 					break;
;;; 				if (tmp2[c] == 0xED && tmp2[c+1] == 0xED)
;;; 				{
;;; 					c += 2;
;;; 					while (tmp2[c]--)
;;; 						tmp[i++] = tmp2[c+1];
;;; 					c += 2;
;;; 				}
;;; 				else
;;; 				{
;;; 					tmp[i++]=tmp2[c++];
;;; 				}
;;; 			} while (i < 49152);
;;; 		}
;;; 		else
;;; 		{
;;; 			//it's just 48k of data
;;; 			fread(tmp, 49152, 1, f);
;;; 		}
;;; 		fclose(f);
;;; 
;;; 		machine->reset_machine();
;;; 		machine->set_ram(0x4000, tmp, 0xC000);
;;; 		machine->update_screen();
;;; 	}
;;; }

        add       esp, 131176                                   ;423.1
        pop       ebx                                           ;423.1
        pop       ebp                                           ;423.1
        pop       esi                                           ;423.1
        pop       edi                                           ;423.1
        ret                                                     ;423.1
                                ; LOE
$B8$73:                         ; Preds $B8$18 $B8$17           ; Infreq
$LN370:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;287.13
$LN371:
        push      1                                             ;287.28
$LN372:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;287.13
        jmp       $B8$21        ; Prob 100%                     ;287.13
                                ; LOE ebx ebp esi edi
$B8$74:                         ; Preds $B8$7                   ; Infreq
$LN373:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;384.12
$LN374:
        push      1                                             ;384.27
$LN375:
        call      ?reinit_machine@MACHINE@@QAEXH@Z              ;384.12
                                ; LOE ebx ebp esi edi
$B8$75:                         ; Preds $B8$74                  ; Infreq
$LN376:
        movzx     edx, BYTE PTR [esp+98348]                     ;386.7
$LN377:
        test      dl, 32                                        ;386.16
$LN378:
        je        $B8$84        ; Prob 60%                      ;386.3
                                ; LOE ebx ebp esi edi
$B8$76:                         ; Preds $B8$75                  ; Infreq
$LN379:
        lea       edx, DWORD PTR [esp+49152]                    ;393.10
$LN380:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      49152                                         ;240.6
        push      edx                                           ;240.6
$LN381:
        call      _fread                                        ;393.4
                                ; LOE ebx ebp esi edi
$B8$117:                        ; Preds $B8$76                  ; Infreq
        add       esp, 16                                       ;393.4
                                ; LOE ebx ebp esi edi
$B8$77:                         ; Preds $B8$117                 ; Infreq
        xor       ecx, ecx                                      ;
        xor       edx, edx                                      ;
                                ; LOE edx ecx ebx esi
$B8$78:                         ; Preds $B8$82 $B8$77           ; Infreq
$LN382:
        movsx     eax, BYTE PTR [esp+edx+49152]                 ;397.9
$LN383:
        test      eax, eax                                      ;397.5
        jne       $B8$80        ; Prob 10%                      ;397.5
                                ; LOE eax edx ecx ebx esi
$B8$79:                         ; Preds $B8$78                  ; Infreq
$LN384:
        movsx     ebp, BYTE PTR [esp+edx+49153]                 ;397.25
$LN385:
        cmp       ebp, 237                                      ;397.5
        je        $B8$95        ; Prob 16%                      ;397.5
                                ; LOE eax edx ecx ebx esi
$B8$80:                         ; Preds $B8$96 $B8$95 $B8$79 $B8$78 ; Infreq
$LN386:
        cmp       eax, 237                                      ;399.5
        je        $B8$89        ; Prob 16%                      ;399.5
                                ; LOE edx ecx ebx esi
$B8$81:                         ; Preds $B8$89 $B8$80           ; Infreq
$LN387:
        mov       ebp, edx                                      ;397.9
$LN388:
        movzx     eax, BYTE PTR [esp+ebp+49152]                 ;408.15
$LN389:
        add       edx, 1                                        ;408.20
$LN390:
        mov       edi, ecx                                      ;397.9
$LN391:
        add       ecx, 1                                        ;408.10
$LN392:
        mov       BYTE PTR [esp+edi], al                        ;408.6
                                ; LOE edx ecx ebx esi
$B8$82:                         ; Preds $B8$81 $B8$94           ; Infreq
$LN393:
        cmp       ecx, 49152                                    ;410.17
        jl        $B8$78        ; Prob 90%                      ;410.17
        jmp       $B8$85        ; Prob 100%                     ;410.17
        ALIGN     4
                                ; LOE edx ecx ebx esi
$B8$84:                         ; Preds $B8$75                  ; Infreq
$LN394:
        lea       edx, DWORD PTR [esp]                          ;415.10
$LN395:
        push      esi                                           ;240.6
        push      1                                             ;240.6
        push      49152                                         ;240.6
        push      edx                                           ;240.6
$LN396:
        call      _fread                                        ;415.4
                                ; LOE ebx ebp esi edi
$B8$118:                        ; Preds $B8$84                  ; Infreq
        add       esp, 16                                       ;415.4
                                ; LOE ebx ebp esi edi
$B8$85:                         ; Preds $B8$96 $B8$82 $B8$118   ; Infreq
$LN397:
        push      esi                                           ;240.6
$LN398:
        call      _fclose                                       ;417.3
                                ; LOE ebx ebp edi
$B8$119:                        ; Preds $B8$85                  ; Infreq
        pop       ecx                                           ;417.3
                                ; LOE ebx ebp edi
$B8$86:                         ; Preds $B8$119                 ; Infreq
$LN399:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;419.12
        call      ?reset_machine@MACHINE@@QAEXXZ                ;419.12
                                ; LOE ebx ebp edi
$B8$87:                         ; Preds $B8$86                  ; Infreq
$LN400:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;420.12
$LN401:
        lea       eax, DWORD PTR [esp]                          ;420.28
$LN402:
        push      49152                                         ;420.33
        push      eax                                           ;420.33
        push      16384                                         ;420.33
$LN403:
        call      ?set_ram@MACHINE@@QAEXGPAEI@Z                 ;420.12
                                ; LOE ebx ebp edi
$B8$88:                         ; Preds $B8$87                  ; Infreq
$LN404:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;421.12
        call      ?update_screen@MACHINE@@QAEXXZ                ;421.12
        add       esp, 131176                                   ;421.12
        pop       ebx                                           ;421.12
        pop       ebp                                           ;421.12
        pop       esi                                           ;421.12
        pop       edi                                           ;421.12
        ret                                                     ;421.12
                                ; LOE ebx ebp edi
$B8$89:                         ; Preds $B8$80                  ; Infreq
$LN405:
        movsx     ebp, BYTE PTR [esp+edx+49153]                 ;399.28
$LN406:
        cmp       ebp, 237                                      ;399.5
        jne       $B8$81        ; Prob 84%                      ;399.5
                                ; LOE edx ecx ebx esi
$B8$90:                         ; Preds $B8$89                  ; Infreq
$LN407:
        movsx     edi, BYTE PTR [esp+edx+49154]                 ;402.13
$LN408:
        lea       ebp, DWORD PTR [edx+2]                        ;404.6
$LN409:
        lea       eax, DWORD PTR [edi-1]                        ;402.13
$LN410:
        test      edi, edi                                      ;402.6
$LN411:
        mov       BYTE PTR [esp+edx+49154], al                  ;402.13
$LN412:
        je        $B8$94        ; Prob 2%                       ;402.6
                                ; LOE eax edx ecx ebx ebp esi
$B8$91:                         ; Preds $B8$90                  ; Infreq
        mov       DWORD PTR [esp+131164], esi                   ;
        lea       edi, DWORD PTR [edx+3]                        ;
        
                                ; LOE eax edx ecx ebp edi
$B8$92:                         ; Preds $B8$92 $B8$91           ; Infreq
$LN413:
        movzx     ebx, BYTE PTR [esp+edi+49152]                 ;403.18
$LN414:
        mov       BYTE PTR [esp+ecx], bl                        ;403.7
$LN415:
        mov       ebx, eax                                      ;402.13
        add       eax, -1                                       ;402.13
        movsx     esi, bl                                       ;402.13
        mov       BYTE PTR [esp+ebp+49152], al                  ;402.13
$LN416:
        add       ecx, 1                                        ;403.11
$LN417:
        test      esi, esi                                      ;402.6
        jne       $B8$92        ; Prob 90%                      ;402.6
                                ; LOE eax edx ecx ebp edi
$B8$93:                         ; Preds $B8$92                  ; Infreq
        mov       esi, DWORD PTR [esp+131164]                   ;
                                ; LOE edx ecx ebx esi
$B8$94:                         ; Preds $B8$93 $B8$90           ; Infreq
$LN418:
        add       edx, 4                                        ;404.6
        jmp       $B8$82        ; Prob 100%                     ;404.6
        ALIGN     4
                                ; LOE edx ecx ebx esi
$B8$95:                         ; Preds $B8$79                  ; Infreq
$LN419:
        movsx     ebp, BYTE PTR [esp+edx+49154]                 ;397.46
$LN420:
        cmp       ebp, 237                                      ;397.5
        jne       $B8$80        ; Prob 84%                      ;397.5
                                ; LOE eax edx ecx ebx esi
$B8$96:                         ; Preds $B8$95                  ; Infreq
$LN421:
        movsx     ebp, BYTE PTR [esp+edx+49155]                 ;397.67
$LN422:
        test      ebp, ebp                                      ;397.5
        je        $B8$85        ; Prob 10%                      ;397.5
        jmp       $B8$80        ; Prob 100%                     ;397.5
        ALIGN     4
                                ; LOE eax edx ecx ebx esi
$B8$98:                         ; Preds $B8$2                   ; Infreq
$LN423:
        push      241                                           ;241.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2files?4cpp?$AA@   ;241.2
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;241.2
        call      __assert                                      ;241.2
                                ; LOE ebx ebp esi edi
$B8$120:                        ; Preds $B8$98                  ; Infreq
        add       esp, 12                                       ;241.2
        jmp       $B8$3         ; Prob 100%                     ;241.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?load_z80@@YAXPAD@Z ENDP
.LN?load_z80@@YAXPAD@Z:
;?load_z80@@YAXPAD@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$5_0$0$4	DD	OFFSET FLAT: $$1$5_0$TAG$3$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$4$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$5$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$6$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$7$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$8$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$9$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$a$0$4
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_z80@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_scr@@YAXPAD@Z
; -- Begin  ?load_scr@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_scr@@YAXPAD@Z

?load_scr@@YAXPAD@Z	PROC NEAR
; parameter 1(fname): eax
$B9$1:                          ; Preds $B9$0

;;; {

$LN424:
        mov       eax, DWORD PTR [esp+4]                        ;438.1
	PUBLIC   ?load_scr$@@YAXPAD@Z
?load_scr$@@YAXPAD@Z::                                          ;
        push      edi                                           ;438.1
        push      eax                                           ;438.1
        mov       eax, 6908                                     ;438.1
        call      __chkstk                                      ;438.1
        mov       eax, DWORD PTR [esp+6908]                     ;438.1
$LN425:

;;; 	FILE *f;
;;; 	unsigned char tmp[6912];
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;441.19
        push      eax                                           ;441.19
$LN426:
        call      _fopen                                        ;441.6
                                ; LOE eax ebx ebp esi
$B9$10:                         ; Preds $B9$1
        mov       edi, eax                                      ;441.6
                                ; LOE ebx ebp esi edi
$B9$2:                          ; Preds $B9$10
$LN427:

;;; 	fread(tmp, 6912, 1, f);

        lea       edx, DWORD PTR [esp+8]                        ;442.8
$LN428:
        push      edi                                           ;441.6
        push      1                                             ;441.6
        push      6912                                          ;441.6
        push      edx                                           ;441.6
$LN429:
        call      _fread                                        ;442.2
                                ; LOE ebx ebp esi edi
$B9$3:                          ; Preds $B9$2
$LN430:
        push      edi                                           ;441.6
$LN431:

;;; 	fclose(f);

        call      _fclose                                       ;443.2
                                ; LOE ebx ebp esi
$B9$11:                         ; Preds $B9$3
        add       esp, 28                                       ;443.2
                                ; LOE ebx ebp esi
$B9$4:                          ; Preds $B9$11
$LN432:

;;; 
;;; 	machine->reset_machine();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;445.11
        call      ?reset_machine@MACHINE@@QAEXXZ                ;445.11
                                ; LOE ebx ebp esi
$B9$5:                          ; Preds $B9$4
$LN433:

;;; 	machine->set_ram(0x4000, tmp, 6912);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;446.11
$LN434:
        lea       eax, DWORD PTR [esp]                          ;446.27
$LN435:
        push      6912                                          ;446.32
        push      eax                                           ;446.32
        push      16384                                         ;446.32
$LN436:
        call      ?set_ram@MACHINE@@QAEXGPAEI@Z                 ;446.11
                                ; LOE ebx ebp esi
$B9$6:                          ; Preds $B9$5
$LN437:

;;; 	machine->update_screen();

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;447.11
        call      ?update_screen@MACHINE@@QAEXXZ                ;447.11
                                ; LOE ebx ebp esi
$B9$7:                          ; Preds $B9$6
$LN438:

;;; }

        add       esp, 6912                                     ;448.1
        pop       edi                                           ;448.1
        ret                                                     ;448.1
        ALIGN     4
                                ; LOE
; mark_end;
?load_scr@@YAXPAD@Z ENDP
.LN?load_scr@@YAXPAD@Z:
;?load_scr@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_scr@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_tape@@YAHXZ
; -- Begin  ?load_tape@@YAHXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?load_tape@@YAHXZ

?load_tape@@YAHXZ	PROC NEAR
$B10$1:                         ; Preds $B10$0

;;; {

$LN439:
        push      edi                                           ;538.1
        push      esi                                           ;538.1
        sub       esp, 340                                      ;538.1
$LN440:

;;; 	OPENFILENAME ofn;
;;; 	char filename[_MAX_PATH];
;;; 	BOOL res;
;;; 
;;; 	filename[0] = '\0';
;;; 	ofn.lStructSize = sizeof(OPENFILENAME); 
;;; 	ofn.hwndOwner = dis_window; 

        mov       eax, DWORD PTR ?dis_window@@3PAUHWND__@@A     ;545.18
$LN441:
        mov       DWORD PTR [esp+264], 76                       ;544.2
$LN442:
        xor       ecx, ecx                                      ;543.2
        mov       BYTE PTR [esp+4], cl                          ;543.2
$LN443:

;;; 	ofn.hInstance = NULL;
;;; 	ofn.lpstrFilter = "Tape Files\0*.TZX;*.TAP\0"; 

        mov       DWORD PTR [esp+276], OFFSET FLAT: ??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@ ;547.2
$LN444:
        mov       DWORD PTR [esp+268], eax                      ;545.2
$LN445:

;;; 	ofn.lpstrCustomFilter = NULL; 
;;; 	ofn.nMaxCustFilter = 0; 
;;; 	ofn.nFilterIndex = 0; 
;;; 	ofn.lpstrFile = filename; 
;;; 	ofn.nMaxFile = _MAX_PATH; 

        mov       DWORD PTR [esp+296], 260                      ;552.2
$LN446:
        mov       DWORD PTR [esp+272], ecx                      ;546.2
$LN447:

;;; 	ofn.lpstrFileTitle = NULL; 
;;; 	ofn.nMaxFileTitle = 0; 
;;; 	ofn.lpstrInitialDir = NULL; 
;;; 	ofn.lpstrTitle = "Select Binary File"; 

        mov       DWORD PTR [esp+312], OFFSET FLAT: ??_C@_0BD@A@Select?5Binary?5File?$AA@ ;556.2
$LN448:
        mov       DWORD PTR [esp+280], ecx                      ;548.2
$LN449:

;;; 	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER; 

        mov       DWORD PTR [esp+316], 528384                   ;557.2
$LN450:
        mov       DWORD PTR [esp+284], ecx                      ;549.2
$LN451:

;;; 	ofn.nFileOffset=0; 
;;; 	ofn.nFileExtension=0; 
;;; 	ofn.lpstrDefExt="bin"; 

        mov       DWORD PTR [esp+324], OFFSET FLAT: ??_C@_03A@bin?$AA@ ;560.2
$LN452:
        mov       DWORD PTR [esp+288], ecx                      ;550.2
$LN453:

;;; 	ofn.lCustData=0; 
;;; 	ofn.lpfnHook=NULL; 
;;; 	ofn.lpTemplateName=""; 

        mov       DWORD PTR [esp+336], OFFSET FLAT: ??_C@_00A@?$AA@ ;563.2
$LN454:
        lea       edx, DWORD PTR [esp+4]                        ;551.18
$LN455:
        mov       DWORD PTR [esp+292], edx                      ;551.2
$LN456:
        mov       DWORD PTR [esp+300], ecx                      ;553.2
$LN457:
        mov       DWORD PTR [esp+304], ecx                      ;554.2
$LN458:
        mov       DWORD PTR [esp+308], ecx                      ;555.2
$LN459:
        mov       WORD PTR [esp+320], cx                        ;558.2
$LN460:
        mov       WORD PTR [esp+322], cx                        ;559.2
$LN461:
        mov       DWORD PTR [esp+328], ecx                      ;561.2
$LN462:
        mov       DWORD PTR [esp+332], ecx                      ;562.2
$LN463:

;;; 
;;; 	res = GetOpenFileName(&ofn);

        lea       eax, DWORD PTR [esp+264]                      ;565.24
        push      eax                                           ;565.24
$LN464:
        call      DWORD PTR __imp__GetOpenFileNameA@4           ;565.8
                                ; LOE eax ebx ebp
$B10$2:                         ; Preds $B10$1
$LN465:

;;; 	if (res)

        test      eax, eax                                      ;566.2
        jne       $B10$4        ; Prob 22%                      ;566.2
                                ; LOE ebx ebp
$B10$3:                         ; Preds $B10$2
$LN466:

;;; 	{
;;; 		machine->eject_tape();
;;; 		strcpy(tape_filename, filename);
;;; 		strcpy(lastfilename, filename);
;;; 		loadopts(tape_filename);
;;; 		return 1;
;;; 	}
;;; 	else
;;; 	{
;;; 		lastfilename[0]='\0';

        mov       BYTE PTR ?lastfilename@@4PADA, 0              ;576.3
$LN467:

;;; 	}
;;; return 0;

        xor       eax, eax                                      ;578.8
        add       esp, 340                                      ;578.8
        pop       esi                                           ;578.8
        pop       edi                                           ;578.8
        ret                                                     ;578.8
                                ; LOE
$B10$4:                         ; Preds $B10$2
$LN468:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;568.12
        call      ?eject_tape@MACHINE@@QAEXXZ                   ;568.12
                                ; LOE ebx ebp
$B10$5:                         ; Preds $B10$4
$LN469:
        lea       edi, DWORD PTR [esp+4]                        ;569.3
        mov       esi, OFFSET FLAT: ?tape_filename@@4PADA       ;569.3
$L2:                                                            ;569.3
        mov       dl, BYTE PTR [edi]                            ;569.3
        add       edi, 1                                        ;569.3
        mov       BYTE PTR [esi], dl                            ;569.3
        add       esi, 1                                        ;569.3
        test      dl, dl                                        ;569.3
        jne       $L2           ; Prob 50%                      ;569.3
                                ; LOE ebx ebp
$B10$6:                         ; Preds $B10$5
$LN470:
        lea       edi, DWORD PTR [esp+4]                        ;570.3
        mov       esi, OFFSET FLAT: ?lastfilename@@4PADA        ;570.3
$L3:                                                            ;570.3
        mov       dl, BYTE PTR [edi]                            ;570.3
        add       edi, 1                                        ;570.3
        mov       BYTE PTR [esi], dl                            ;570.3
        add       esi, 1                                        ;570.3
        test      dl, dl                                        ;570.3
        jne       $L3           ; Prob 50%                      ;570.3
                                ; LOE ebx ebp
$B10$7:                         ; Preds $B10$6
$LN471:
        mov       eax, OFFSET FLAT: ?tape_filename@@4PADA       ;571.3
        call      ?loadopts$@@YAXPAD@Z                          ;571.3
                                ; LOE ebx ebp
$B10$8:                         ; Preds $B10$7
$LN472:
        mov       eax, 1                                        ;572.10
        add       esp, 340                                      ;572.10
        pop       esi                                           ;572.10
        pop       edi                                           ;572.10
        ret                                                     ;572.10
        ALIGN     4
                                ; LOE
; mark_end;
?load_tape@@YAHXZ ENDP
.LN?load_tape@@YAHXZ:
;?load_tape@@YAHXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_tape@@YAHXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?save@@YAXXZ
; -- Begin  ?save@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?save@@YAXXZ

?save@@YAXXZ	PROC NEAR
$B11$1:                         ; Preds $B11$0

;;; {

$LN473:
        push      ebx                                           ;585.1
        sub       esp, 336                                      ;585.1
$LN474:

;;; 	OPENFILENAME ofn;
;;; 	char filename[_MAX_PATH];
;;; 	BOOL res;
;;; 
;;; 	filename[0] = '\0';
;;; 	ofn.lStructSize = sizeof(OPENFILENAME); 
;;; 	ofn.hwndOwner = dis_window; 

        mov       eax, DWORD PTR ?dis_window@@3PAUHWND__@@A     ;592.18
$LN475:
        xor       ecx, ecx                                      ;590.2
        mov       BYTE PTR [esp], cl                            ;590.2
$LN476:
        mov       DWORD PTR [esp+260], 76                       ;591.2
$LN477:
        mov       DWORD PTR [esp+264], eax                      ;592.2
$LN478:

;;; 	ofn.hInstance = NULL;
;;; 	ofn.lpstrFilter = "Text Files\0*.txt\0All Files\0*.*\0"; 

        mov       DWORD PTR [esp+272], OFFSET FLAT: ??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@ ;594.2
$LN479:
        mov       DWORD PTR [esp+268], ecx                      ;593.2
$LN480:

;;; 	ofn.lpstrCustomFilter = NULL;
;;; 	ofn.nMaxCustFilter = 0; 
;;; 	ofn.nFilterIndex = 0; 
;;; 	ofn.lpstrFile = filename; 
;;; 	ofn.nMaxFile = _MAX_PATH; 

        mov       DWORD PTR [esp+292], 260                      ;599.2
$LN481:
        mov       DWORD PTR [esp+276], ecx                      ;595.2
$LN482:

;;; 	ofn.lpstrFileTitle = NULL; 
;;; 	ofn.nMaxFileTitle = 0; 
;;; 	ofn.lpstrInitialDir = NULL; 
;;; 	ofn.lpstrTitle = "Select Binary File"; 

        mov       DWORD PTR [esp+308], OFFSET FLAT: ??_C@_0BD@A@Select?5Binary?5File?$AA@ ;603.2
$LN483:
        mov       DWORD PTR [esp+280], ecx                      ;596.2
$LN484:

;;; 	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER;

        mov       DWORD PTR [esp+312], 528384                   ;604.2
$LN485:
        mov       DWORD PTR [esp+284], ecx                      ;597.2
$LN486:

;;; 	ofn.nFileOffset=0; 
;;; 	ofn.nFileExtension=0; 
;;; 	ofn.lpstrDefExt="txt";

        mov       DWORD PTR [esp+320], OFFSET FLAT: ??_C@_03A@txt?$AA@ ;607.2
$LN487:
        lea       edx, DWORD PTR [esp]                          ;598.18
$LN488:

;;; 	ofn.lCustData=0; 
;;; 	ofn.lpfnHook=NULL; 
;;; 	ofn.lpTemplateName=""; 

        mov       DWORD PTR [esp+332], OFFSET FLAT: ??_C@_00A@?$AA@ ;610.2
$LN489:
        mov       DWORD PTR [esp+288], edx                      ;598.2
$LN490:
        mov       DWORD PTR [esp+296], ecx                      ;600.2
$LN491:
        mov       DWORD PTR [esp+300], ecx                      ;601.2
$LN492:
        mov       DWORD PTR [esp+304], ecx                      ;602.2
$LN493:
        mov       WORD PTR [esp+316], cx                        ;605.2
$LN494:
        mov       WORD PTR [esp+318], cx                        ;606.2
$LN495:
        mov       DWORD PTR [esp+324], ecx                      ;608.2
$LN496:
        mov       DWORD PTR [esp+328], ecx                      ;609.2
$LN497:

;;; 
;;; 	res = GetSaveFileName(&ofn);

        lea       eax, DWORD PTR [esp+260]                      ;612.24
        push      eax                                           ;612.24
$LN498:
        call      DWORD PTR __imp__GetSaveFileNameA@4           ;612.8
                                ; LOE eax ebp esi edi
$B11$2:                         ; Preds $B11$1
$LN499:

;;; 	if (res)

        test      eax, eax                                      ;613.2
        je        $B11$7        ; Prob 78%                      ;613.2
                                ; LOE ebp esi edi
$B11$3:                         ; Preds $B11$2
$LN500:

;;; 	{
;;; 		char *text = get_text();
;;; 		FILE *f;
;;; 
;;; 		f = fopen(filename, "w");

        lea       eax, DWORD PTR [esp]                          ;618.13
$LN501:
        push      OFFSET FLAT: ??_C@_01A@w?$AA@                 ;618.23
        push      eax                                           ;618.23
$LN502:
        call      _fopen                                        ;618.7
                                ; LOE eax ebp esi edi
$B11$11:                        ; Preds $B11$3
        mov       ebx, eax                                      ;618.7
                                ; LOE ebx ebp esi edi
$B11$4:                         ; Preds $B11$11
        push      ebx                                           ;618.7
        push      0                                             ;618.7
$LN503:

;;; 		fputs(text, f);

        call      _fputs                                        ;619.3
                                ; LOE ebx ebp esi edi
$B11$5:                         ; Preds $B11$4
$LN504:
        push      ebx                                           ;618.7
$LN505:

;;; 		fclose(f);

        call      _fclose                                       ;620.3
                                ; LOE ebp esi edi
$B11$6:                         ; Preds $B11$5
$LN506:
        push      0                                             ;615.16
$LN507:

;;; 		free(text);

        call      _free                                         ;621.3
                                ; LOE ebp esi edi
$B11$12:                        ; Preds $B11$6
        add       esp, 24                                       ;621.3
                                ; LOE ebp esi edi
$B11$7:                         ; Preds $B11$12 $B11$2
$LN508:

;;; 	}
;;; 
;;; return;

        add       esp, 336                                      ;624.1
        pop       ebx                                           ;624.1
        ret                                                     ;624.1
        ALIGN     4
                                ; LOE
; mark_end;
?save@@YAXXZ ENDP
.LN?save@@YAXXZ:
;?save@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?save@@YAXXZ
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?lastfilename@@4PADA	DB ?	; pad
	ORG $+258	; pad
	DB ?	; pad
	DD 7 DUP (?)	; pad
?tape_filename@@4PADA	DB ?	; pad
	ORG $+258	; pad
	DB ?	; pad
?start_regs@@4USTART_REGS@@A	DD 8 DUP (?)	; pad
_BSS	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rb?$AA@
;??_C@_02A@rb?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@rb?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rb?$AA@
??_C@_02A@rb?$AA@	DB	114
	DB	98
	DB	0
;??_C@_02A@rb?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@f?$AA@
;??_C@_01A@f?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@f?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@f?$AA@
??_C@_01A@f?$AA@	DB	102
	DB	0
;??_C@_01A@f?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?4?2files?4cpp?$AA@
;??_C@_0M@A@?4?2files?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?4?2files?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?4?2files?4cpp?$AA@
??_C@_0M@A@?4?2files?4cpp?$AA@	DB	46
	DB	92
	DB	102
	DB	105
	DB	108
	DB	101
	DB	115
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0M@A@?4?2files?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@l?$DN?$DN49179?$AA@
;??_C@_08A@l?$DN?$DN49179?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@l?$DN?$DN49179?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@l?$DN?$DN49179?$AA@
??_C@_08A@l?$DN?$DN49179?$AA@	DB	108
	DB	61
	DB	61
	DB	52
	DB	57
	DB	49
	DB	55
	DB	57
	DB	0
;??_C@_08A@l?$DN?$DN49179?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@
;??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@
??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@	DB	115
	DB	112
	DB	46
	DB	112
	DB	114
	DB	111
	DB	103
	DB	114
	DB	97
	DB	109
	DB	95
	DB	108
	DB	101
	DB	110
	DB	32
	DB	60
	DB	61
	DB	32
	DB	48
	DB	120
	DB	67
	DB	48
	DB	48
	DB	48
	DB	0
;??_C@_0BJ@A@sp?4program_len?5?$DM?$DN?50xC000?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@
;??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@
??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@	DB	40
	DB	118
	DB	49
	DB	46
	DB	102
	DB	108
	DB	97
	DB	103
	DB	115
	DB	38
	DB	40
	DB	49
	DB	60
	DB	60
	DB	53
	DB	41
	DB	41
	DB	61
	DB	61
	DB	48
	DB	0
;??_C@_0BF@A@?$CIv1?4flags?$CG?$CI1?$DM?$DM5?$CJ?$CJ?$DN?$DN0?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@
;??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@
??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@	DB	118
	DB	50
	DB	46
	DB	101
	DB	120
	DB	116
	DB	114
	DB	97
	DB	95
	DB	104
	DB	101
	DB	97
	DB	100
	DB	101
	DB	114
	DB	95
	DB	115
	DB	105
	DB	122
	DB	101
	DB	32
	DB	61
	DB	61
	DB	32
	DB	50
	DB	51
	DB	32
	DB	124
	DB	124
	DB	32
	DB	118
	DB	50
	DB	46
	DB	101
	DB	120
	DB	116
	DB	114
	DB	97
	DB	95
	DB	104
	DB	101
	DB	97
	DB	100
	DB	101
	DB	114
	DB	95
	DB	115
	DB	105
	DB	122
	DB	101
	DB	32
	DB	61
	DB	61
	DB	32
	DB	53
	DB	52
	DB	0
;??_C@_0DJ@A@v2?4extra_header_size?5?$DN?$DN?523?5?$HM?$HM?5v2?4extra_header_size?5?$DN?$DN?554?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@
;??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@
??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@	DB	112
	DB	97
	DB	103
	DB	101
	DB	62
	DB	61
	DB	48
	DB	32
	DB	38
	DB	38
	DB	32
	DB	112
	DB	97
	DB	103
	DB	101
	DB	32
	DB	60
	DB	61
	DB	32
	DB	49
	DB	49
	DB	0
;??_C@_0BG@A@page?$DO?$DN0?5?$CG?$CG?5page?5?$DM?$DN?511?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@0?$AA@
;??_C@_01A@0?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@0?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@0?$AA@
??_C@_01A@0?$AA@	DB	48
	DB	0
;??_C@_01A@0?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4sna?$AA@
;??_C@_04A@?4sna?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?4sna?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4sna?$AA@
??_C@_04A@?4sna?$AA@	DB	46
	DB	115
	DB	110
	DB	97
	DB	0
;??_C@_04A@?4sna?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4z80?$AA@
;??_C@_04A@?4z80?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?4z80?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4z80?$AA@
??_C@_04A@?4z80?$AA@	DB	46
	DB	122
	DB	56
	DB	48
	DB	0
;??_C@_04A@?4z80?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4tzx?$AA@
;??_C@_04A@?4tzx?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?4tzx?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4tzx?$AA@
??_C@_04A@?4tzx?$AA@	DB	46
	DB	116
	DB	122
	DB	120
	DB	0
;??_C@_04A@?4tzx?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4tap?$AA@
;??_C@_04A@?4tap?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?4tap?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4tap?$AA@
??_C@_04A@?4tap?$AA@	DB	46
	DB	116
	DB	97
	DB	112
	DB	0
;??_C@_04A@?4tap?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4scr?$AA@
;??_C@_04A@?4scr?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?4scr?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?4scr?$AA@
??_C@_04A@?4scr?$AA@	DB	46
	DB	115
	DB	99
	DB	114
	DB	0
;??_C@_04A@?4scr?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?4sp?$AA@
;??_C@_03A@?4sp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?4sp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?4sp?$AA@
??_C@_03A@?4sp?$AA@	DB	46
	DB	115
	DB	112
	DB	0
;??_C@_03A@?4sp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?4zx?$AA@
;??_C@_03A@?4zx?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?4zx?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?4zx?$AA@
??_C@_03A@?4zx?$AA@	DB	46
	DB	122
	DB	120
	DB	0
;??_C@_03A@?4zx?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@
;??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@
??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@	DB	83
	DB	110
	DB	97
	DB	112
	DB	115
	DB	104
	DB	111
	DB	116
	DB	32
	DB	70
	DB	105
	DB	108
	DB	101
	DB	115
	DB	0
	DB	42
	DB	46
	DB	83
	DB	78
	DB	65
	DB	59
	DB	42
	DB	46
	DB	90
	DB	56
	DB	48
	DB	59
	DB	42
	DB	46
	DB	83
	DB	80
	DB	59
	DB	42
	DB	46
	DB	83
	DB	67
	DB	82
	DB	0
	DB	0
;??_C@_0CH@A@Snapshot?5Files?$AA?$CK?4SNA?$DL?$CK?4Z80?$DL?$CK?4SP?$DL?$CK?4SCR?$AA?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Select?5Binary?5File?$AA@
;??_C@_0BD@A@Select?5Binary?5File?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BD@A@Select?5Binary?5File?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Select?5Binary?5File?$AA@
??_C@_0BD@A@Select?5Binary?5File?$AA@	DB	83
	DB	101
	DB	108
	DB	101
	DB	99
	DB	116
	DB	32
	DB	66
	DB	105
	DB	110
	DB	97
	DB	114
	DB	121
	DB	32
	DB	70
	DB	105
	DB	108
	DB	101
	DB	0
;??_C@_0BD@A@Select?5Binary?5File?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bin?$AA@
;??_C@_03A@bin?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@bin?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bin?$AA@
??_C@_03A@bin?$AA@	DB	98
	DB	105
	DB	110
	DB	0
;??_C@_03A@bin?$AA@	ENDS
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
;	COMDAT ??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@
;??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@
??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@	DB	84
	DB	97
	DB	112
	DB	101
	DB	32
	DB	70
	DB	105
	DB	108
	DB	101
	DB	115
	DB	0
	DB	42
	DB	46
	DB	84
	DB	90
	DB	88
	DB	59
	DB	42
	DB	46
	DB	84
	DB	65
	DB	80
	DB	0
	DB	0
;??_C@_0BI@A@Tape?5Files?$AA?$CK?4TZX?$DL?$CK?4TAP?$AA?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@
;??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@
??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@	DB	84
	DB	101
	DB	120
	DB	116
	DB	32
	DB	70
	DB	105
	DB	108
	DB	101
	DB	115
	DB	0
	DB	42
	DB	46
	DB	116
	DB	120
	DB	116
	DB	0
	DB	65
	DB	108
	DB	108
	DB	32
	DB	70
	DB	105
	DB	108
	DB	101
	DB	115
	DB	0
	DB	42
	DB	46
	DB	42
	DB	0
	DB	0
;??_C@_0CA@A@Text?5Files?$AA?$CK?4txt?$AAAll?5Files?$AA?$CK?4?$CK?$AA?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@txt?$AA@
;??_C@_03A@txt?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@txt?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@txt?$AA@
??_C@_03A@txt?$AA@	DB	116
	DB	120
	DB	116
	DB	0
;??_C@_03A@txt?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@w?$AA@
;??_C@_01A@w?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@w?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@w?$AA@
??_C@_01A@w?$AA@	DB	119
	DB	0
;??_C@_01A@w?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__GetOpenFileNameA@4:BYTE
EXTRN	__imp__GetSaveFileNameA@4:BYTE
EXTRN	?dis_window@@3PAUHWND__@@A:BYTE
EXTRN	?machine@@3PAVMACHINE@@A:BYTE
_DATA	ENDS
EXTRN	?peek_fastw@MACHINE@@QAEGG@Z:PROC
EXTRN	?page_ram@MACHINE@@QAEXH@Z:PROC
EXTRN	?set_ram@MACHINE@@QAEXGPAEI@Z:PROC
EXTRN	?update_screen@MACHINE@@QAEXXZ:PROC
EXTRN	?eject_tape@MACHINE@@QAEXXZ:PROC
EXTRN	?set_tape@MACHINE@@QAEXPAVTAPE@@@Z:PROC
EXTRN	?reset_machine@MACHINE@@QAEXXZ:PROC
EXTRN	?reinit_machine@MACHINE@@QAEXH@Z:PROC
EXTRN	?out@@YAXGE@Z:PROC
EXTRN	?load_tap@@YAPAVTAPE@@PBD@Z:PROC
EXTRN	?load_tzx@@YAPAVTAPE@@PBD@Z:PROC
EXTRN	__assert:PROC
EXTRN	_ftell:PROC
EXTRN	_fseek:PROC
EXTRN	_fread:PROC
EXTRN	_fputs:PROC
EXTRN	_fopen:PROC
EXTRN	_fclose:PROC
EXTRN	_free:PROC
EXTRN	_stricmp:PROC
EXTRN	_strrchr:PROC
EXTRN	__chkstk:PROC
	END
