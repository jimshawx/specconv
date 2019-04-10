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
;	COMDAT ??_GTAPE@@QAEPAXI@Z
; -- Begin  ??_GTAPE@@QAEPAXI@Z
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
	PUBLIC ??_GTAPE@@QAEPAXI@Z

??_GTAPE@@QAEPAXI@Z	PROC NEAR
; parameter 1: ecx
; parameter 2: 8 + esp
$B1$1:                          ; Preds $B1$0

;;; static bool emu_run=true;

$LN1:
        push      ebx                                           ;1112.13
        mov       ebx, ecx                                      ;1112.13
        mov       ecx, ebx                                      ;1112.13
        call      ??1TAPE@@QAE@XZ                               ;1112.13
                                ; LOE ebx ebp esi edi
$B1$2:                          ; Preds $B1$1
        mov       eax, DWORD PTR [esp+8]                        ;1112.13
        test      al, 1                                         ;1112.13
        jne       $B1$4         ; Prob 0%                       ;1112.13
                                ; LOE ebx ebp esi edi
$B1$3:                          ; Preds $B1$2
        pop       ebx                                           ;1112.13
        ret       4                                             ;1112.13
                                ; LOE
$B1$4:                          ; Preds $B1$2                   ; Infreq
        push      ebx                                           ;1112.13
        call      ??3@YAXPAX@Z                                  ;1112.13
                                ; LOE ebp esi edi
$B1$7:                          ; Preds $B1$4                   ; Infreq
        pop       ecx                                           ;1112.13
        pop       ebx                                           ;1112.13
        ret       4                                             ;1112.13
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
??_GTAPE@@QAEPAXI@Z ENDP
.LN??_GTAPE@@QAEPAXI@Z:
;??_GTAPE@@QAEPAXI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??_GTAPE@@QAEPAXI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??_GZXSCREEN@@QAEPAXI@Z
; -- Begin  ??_GZXSCREEN@@QAEPAXI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ??_GZXSCREEN@@QAEPAXI@Z

??_GZXSCREEN@@QAEPAXI@Z	PROC NEAR
; parameter 1: ecx
; parameter 2: 8 + esp
$B2$1:                          ; Preds $B2$0

;;; static bool emu_run=true;

$LN2:
        push      ebx                                           ;1112.13
        mov       ebx, ecx                                      ;1112.13
        mov       ecx, ebx                                      ;1112.13
        call      ??1ZXSCREEN@@QAE@XZ                           ;1112.13
                                ; LOE ebx ebp esi edi
$B2$2:                          ; Preds $B2$1
        mov       eax, DWORD PTR [esp+8]                        ;1112.13
        test      al, 1                                         ;1112.13
        jne       $B2$4         ; Prob 0%                       ;1112.13
                                ; LOE ebx ebp esi edi
$B2$3:                          ; Preds $B2$2
        pop       ebx                                           ;1112.13
        ret       4                                             ;1112.13
                                ; LOE
$B2$4:                          ; Preds $B2$2                   ; Infreq
        push      ebx                                           ;1112.13
        call      ??3@YAXPAX@Z                                  ;1112.13
                                ; LOE ebp esi edi
$B2$7:                          ; Preds $B2$4                   ; Infreq
        pop       ecx                                           ;1112.13
        pop       ebx                                           ;1112.13
        ret       4                                             ;1112.13
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
??_GZXSCREEN@@QAEPAXI@Z ENDP
.LN??_GZXSCREEN@@QAEPAXI@Z:
;??_GZXSCREEN@@QAEPAXI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??_GZXSCREEN@@QAEPAXI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?CreateMachine@@YAPAVMACHINE@@H@Z
; -- Begin  ?CreateMachine@@YAPAVMACHINE@@H@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?CreateMachine@@YAPAVMACHINE@@H@Z

?CreateMachine@@YAPAVMACHINE@@H@Z	PROC NEAR
; parameter 1(type): 8 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN3:
        push      ebx                                           ;1100.1
$LN4:

;;; 	MACHINE *machine;
;;; 
;;; 	machine = new MACHINE(type);

        push      584                                           ;1103.23
        call      ??2@YAPAXI@Z                                  ;1103.23
                                ; LOE eax ebp esi edi
$B3$10:                         ; Preds $B3$1
        pop       ecx                                           ;1103.23
        mov       ebx, eax                                      ;1103.23
                                ; LOE ebx ebp esi edi
$B3$2:                          ; Preds $B3$10
        test      ebx, ebx                                      ;1103.23
        je        $B3$5         ; Prob 33%                      ;1103.23
                                ; LOE ebx ebp esi edi
$B3$3:                          ; Preds $B3$2
$LN5:
        push      DWORD PTR [esp+8]                             ;1100.1
$LN6:
        mov       ecx, ebx                                      ;1103.24
        call      ??0MACHINE@@QAE@H@Z                           ;1103.24
        jmp       $B3$6         ; Prob 100%                     ;1103.24
                                ; LOE ebx ebp esi edi
$B3$5:                          ; Preds $B3$2
        xor       ebx, ebx                                      ;1103.24
                                ; LOE ebx ebp esi edi
$B3$6:                          ; Preds $B3$3 $B3$5
$LN7:

;;; 	machine->begin_emulation();

        mov       ecx, ebx                                      ;1104.11
        call      ?begin_emulation@MACHINE@@QAEXXZ              ;1104.11
                                ; LOE ebx ebp esi edi
$B3$7:                          ; Preds $B3$6
$LN8:
        mov       eax, ebx                                      ;1103.2

;;; 
;;; 	return machine;

$LN9:
        pop       ebx                                           ;1106.9
        ret                                                     ;1106.9
        ALIGN     4
                                ; LOE
; mark_end;
?CreateMachine@@YAPAVMACHINE@@H@Z ENDP
.LN?CreateMachine@@YAPAVMACHINE@@H@Z:
;?CreateMachine@@YAPAVMACHINE@@H@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?CreateMachine@@YAPAVMACHINE@@H@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??0MACHINE@@QAE@H@Z
; -- Begin  ??0MACHINE@@QAE@H@Z
; mark_begin;
       ALIGN     4
	PUBLIC ??0MACHINE@@QAE@H@Z

??0MACHINE@@QAE@H@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(type): 12 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN10:
        push      edi                                           ;1071.1
        push      esi                                           ;1071.1
        mov       esi, ecx                                      ;1071.1
$LN11:
        mov       eax, DWORD PTR [esp+12]                       ;1070.10
$LN12:

;;; 	tape = NULL;
;;; 	machine_id = type;
;;; 
;;; 	fast_screen = false;
;;; 
;;; 	init_parity();
;;; 	screen = new ZXSCREEN;

        push      324                                           ;1078.23
$LN13:
        xor       edx, edx                                      ;1072.2
        mov       DWORD PTR [esi+580], edx                      ;1072.2
$LN14:
        mov       DWORD PTR [esi+4], eax                        ;1073.2
$LN15:
        mov       BYTE PTR [esi+260], dl                        ;1075.2
$LN16:
        call      ??2@YAPAXI@Z                                  ;1078.23
                                ; LOE eax ebx ebp esi
$B4$10:                         ; Preds $B4$1
        pop       ecx                                           ;1078.23
        mov       edi, eax                                      ;1078.23
                                ; LOE ebx ebp esi edi
$B4$2:                          ; Preds $B4$10
        test      edi, edi                                      ;1078.23
        je        $B4$5         ; Prob 33%                      ;1078.23
                                ; LOE ebx ebp esi edi
$B4$3:                          ; Preds $B4$2
$LN17:
        mov       ecx, edi                                      ;1078.2
        call      ??0ZXSCREEN@@QAE@XZ                           ;1078.2
        jmp       $B4$6         ; Prob 100%                     ;1078.2
                                ; LOE ebx ebp esi edi
$B4$5:                          ; Preds $B4$2
        xor       edi, edi                                      ;1078.2
                                ; LOE ebx ebp esi edi
$B4$6:                          ; Preds $B4$3 $B4$5
        mov       DWORD PTR [esi+248], edi                      ;1078.2
$LN18:

;;; 
;;; 	fast_screen = false;

        xor       eax, eax                                      ;1080.2
        mov       BYTE PTR [esi+260], al                        ;1080.2
$LN19:

;;; 
;;; 	last_was_ei = false;

        mov       BYTE PTR [esi], al                            ;1082.2
$LN20:

;;; 
;;; 	init_machine();

        mov       ecx, esi                                      ;1084.2
        call      ?init_machine@MACHINE@@AAEXXZ                 ;1084.2
                                ; LOE ebx ebp esi
$B4$7:                          ; Preds $B4$6
$LN21:
        mov       eax, esi                                      ;1071.1

;;; }

$LN22:
        pop       esi                                           ;1085.1
        pop       edi                                           ;1085.1
        ret       4                                             ;1085.1
        ALIGN     4
                                ; LOE
; mark_end;
??0MACHINE@@QAE@H@Z ENDP
.LN??0MACHINE@@QAE@H@Z:
;??0MACHINE@@QAE@H@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??0MACHINE@@QAE@H@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?begin_emulation@MACHINE@@QAEXXZ
; -- Begin  ?begin_emulation@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?begin_emulation@MACHINE@@QAEXXZ

?begin_emulation@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B5$1:                          ; Preds $B5$0

;;; {

$LN23:
        push      edi                                           ;1091.1
        mov       edi, ecx                                      ;1091.1
$LN24:

;;; 	emulator = _beginthreadex(NULL, 0, ::emulation, this, 0, &handle);

        xor       edx, edx                                      ;1092.13
$LN25:
        lea       eax, DWORD PTR [edi+256]                      ;1092.60
        push      eax                                           ;1092.60
        push      edx                                           ;1092.60
        push      edi                                           ;1092.60
        push      OFFSET FLAT: ?emulation@@YGIPAX@Z             ;1092.60
        push      edx                                           ;1092.60
        push      edx                                           ;1092.60
$LN26:
        call      __beginthreadex                               ;1092.13
                                ; LOE eax ebx ebp esi edi
$B5$5:                          ; Preds $B5$1
        add       esp, 24                                       ;1092.13
                                ; LOE eax ebx ebp esi edi
$B5$2:                          ; Preds $B5$5
$LN27:

;;; 	emulating = EMU_RUN;

        mov       DWORD PTR [edi+264], 1                        ;1093.2
$LN28:
        mov       DWORD PTR [edi+252], eax                      ;1092.2

;;; }

$LN29:
        pop       edi                                           ;1094.1
        ret                                                     ;1094.1
        ALIGN     4
                                ; LOE
; mark_end;
?begin_emulation@MACHINE@@QAEXXZ ENDP
.LN?begin_emulation@MACHINE@@QAEXXZ:
;?begin_emulation@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?begin_emulation@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?emulation@@YGIPAX@Z
; -- Begin  ?emulation@@YGIPAX@Z
; mark_begin;
       ALIGN     4

?emulation@@YGIPAX@Z	PROC NEAR PRIVATE
; parameter 1(mach): 4 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN30:
$LN31:

;;; 	MACHINE *machine = (MACHINE *)mach;
;;; 	machine->emulation();

        mov       ecx, DWORD PTR [esp+4]                        ;1129.11
        call      ?emulation@MACHINE@@QAEXXZ                    ;1129.11
                                ; LOE ebx ebp esi edi
$B6$2:                          ; Preds $B6$1
$LN32:

;;; 	emu_run = true;

        mov       BYTE PTR ?emu_run@@4_NA, 1                    ;1130.2
$LN33:

;;; return 0;

        xor       eax, eax                                      ;1131.8
        ret       4                                             ;1131.8
        ALIGN     4
                                ; LOE
; mark_end;
?emulation@@YGIPAX@Z ENDP
.LN?emulation@@YGIPAX@Z:
;?emulation@@YGIPAX@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?emulation@@YGIPAX@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?emulation@MACHINE@@QAEXXZ
; -- Begin  ?emulation@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?emulation@MACHINE@@QAEXXZ

?emulation@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B7$1:                          ; Preds $B7$0

;;; {

$LN34:
        push      ebx                                           ;1138.1
        mov       eax, ecx                                      ;1138.1
        mov       ebx, eax                                      ;1138.1
        
                                ; LOE ebx ebp esi edi
$B7$2:                          ; Preds $B7$7 $B7$1
$LN35:

;;; 	do
;;; 	{
;;; 		if (emulating==EMU_RUN || emulating == EMU_STEP)

        mov       edx, DWORD PTR [ebx+264]                      ;1141.7
$LN36:
        cmp       edx, 1                                        ;1141.3
        jne       $B7$9         ; Prob 10%                      ;1141.3
                                ; LOE edx ebx ebp esi edi
$B7$3:                          ; Preds $B7$9 $B7$2
$LN37:

;;; 		{
;;; 			emulate_next();

        mov       ecx, ebx                                      ;1143.4
        call      ?emulate_next@MACHINE@@AAEGXZ                 ;1143.4
                                ; LOE ebx ebp esi edi
$B7$4:                          ; Preds $B7$3
$LN38:

;;; 			if (check_breakpoints())

        call      ?check_breakpoints@@YAHXZ                     ;1144.8
                                ; LOE eax ebx ebp esi edi
$B7$5:                          ; Preds $B7$4
$LN39:
        test      eax, eax                                      ;1144.4
        je        $B7$7         ; Prob 78%                      ;1144.4
                                ; LOE ebx ebp esi edi
$B7$6:                          ; Preds $B7$5
$LN40:

;;; 			{
;;; 				emulating = EMU_STOP;

        mov       DWORD PTR [ebx+264], 0                        ;1146.5
$LN41:

;;; 				update_display();

        call      ?update_display@@YAXXZ                        ;1147.5
                                ; LOE ebx ebp esi edi
$B7$7:                          ; Preds $B7$10 $B7$6 $B7$5 $B7$13
$LN42:

;;; 			}
;;; 		}
;;; 		else if (emulating==EMU_STEPINTO)
;;; 		{
;;; 			emulate_next();
;;; 			update_display();
;;; 			emulating = EMU_STOP;
;;; 		}
;;; 	} while (emu_run == true);

        movzx     edx, BYTE PTR ?emu_run@@4_NA                  ;1156.26
$LN43:
        cmp       edx, 1                                        ;1156.22
        je        $B7$2         ; Prob 90%                      ;1156.22
                                ; LOE ebx ebp esi edi
$B7$8:                          ; Preds $B7$7

;;; }

$LN44:
        pop       ebx                                           ;1157.1
        ret                                                     ;1157.1
                                ; LOE
$B7$9:                          ; Preds $B7$2                   ; Infreq
$LN45:
        cmp       edx, 2                                        ;1141.3
        je        $B7$3         ; Prob 5%                       ;1141.3
                                ; LOE edx ebx ebp esi edi
$B7$10:                         ; Preds $B7$9                   ; Infreq
$LN46:
        cmp       edx, 3                                        ;1150.8
        jne       $B7$7         ; Prob 95%                      ;1150.8
                                ; LOE ebx ebp esi edi
$B7$11:                         ; Preds $B7$10                  ; Infreq
$LN47:
        mov       ecx, ebx                                      ;1152.4
        call      ?emulate_next@MACHINE@@AAEGXZ                 ;1152.4
                                ; LOE ebx ebp esi edi
$B7$12:                         ; Preds $B7$11                  ; Infreq
$LN48:
        call      ?update_display@@YAXXZ                        ;1153.4
                                ; LOE ebx ebp esi edi
$B7$13:                         ; Preds $B7$12                  ; Infreq
$LN49:
        mov       DWORD PTR [ebx+264], 0                        ;1154.4
        jmp       $B7$7         ; Prob 100%                     ;1154.4
        ALIGN     4
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?emulation@MACHINE@@QAEXXZ ENDP
.LN?emulation@MACHINE@@QAEXXZ:
;?emulation@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?emulation@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?emulate_next@MACHINE@@AAEGXZ
; -- Begin  ?emulate_next@MACHINE@@AAEGXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?emulate_next@MACHINE@@AAEGXZ

?emulate_next@MACHINE@@AAEGXZ	PROC NEAR
; parameter 1(this): ecx
$B8$1:                          ; Preds $B8$0

;;; {

$LN50:
        push      edi                                           ;693.1
        push      esi                                           ;693.1
        push      ebx                                           ;693.1
        mov       esi, ecx                                      ;693.1
$LN51:

;;; 	unsigned char i;
;;; //	int scanline;
;;; 	REG_PACK *sregs;
;;; 
;;; 	sregs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;698.10
                                ; LOE eax ebp esi
$B8$50:                         ; Preds $B8$1
        mov       ebx, eax                                      ;698.10
                                ; LOE ebx ebp esi
$B8$2:                          ; Preds $B8$50
$LN52:

;;; 
;;; 	incr();

        call      ?incr@@YAXXZ                                  ;700.2
                                ; LOE ebx ebp esi
$B8$3:                          ; Preds $B8$2
$LN53:

;;; 
;;; 	cycles_used = 0;
;;; 
;;; 	pc_trace(sregs->pc);

        movzx     edx, WORD PTR [ebx+10]                        ;704.11
$LN54:
        mov       DWORD PTR ?cycles_used@@3IA, 0                ;702.2
$LN55:
        push      edx                                           ;704.11
$LN56:
        call      ?pc_trace@@YAXG@Z                             ;704.2
                                ; LOE ebx ebp esi
$B8$51:                         ; Preds $B8$3
        pop       ecx                                           ;704.2
                                ; LOE ebx ebp esi
$B8$4:                          ; Preds $B8$51
$LN57:

;;; 	//i = get_imm8();
;;; 	i = peekc(sregs->pc++);

        movzx     edi, WORD PTR [ebx+10]                        ;706.12
        push      edi                                           ;706.12
        lea       edx, DWORD PTR [edi+1]                        ;706.12
        mov       WORD PTR [ebx+10], dx                         ;706.12
$LN58:
        mov       ecx, esi                                      ;706.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;706.6
                                ; LOE eax ebx ebp esi
$B8$52:                         ; Preds $B8$4
        mov       edi, eax                                      ;706.6
                                ; LOE ebx ebp esi edi
$B8$5:                          ; Preds $B8$52
        push      edi                                           ;706.6
        push      0                                             ;706.6
$LN59:

;;; 
;;; 	do_stats(CS_NORMAL, i);

        call      ?do_stats@@YAXHE@Z                            ;708.2
                                ; LOE ebx ebp esi edi
$B8$6:                          ; Preds $B8$5
$LN60:
        push      edi                                           ;706.6
$LN61:

;;; 
;;; 	execute(i);

        call      ?execute@@YAXE@Z                              ;710.2
                                ; LOE ebx ebp esi
$B8$53:                         ; Preds $B8$6
        add       esp, 12                                       ;710.2
                                ; LOE ebx ebp esi
$B8$7:                          ; Preds $B8$53
$LN62:

;;; 
;;; 	assert(cycles_used);

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;712.2
        test      edx, edx                                      ;712.2
        jne       $B8$10        ; Prob 78%                      ;712.2
                                ; LOE edx ebx ebp esi
$B8$8:                          ; Preds $B8$7
        push      712                                           ;712.2
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;712.2
        push      OFFSET FLAT: ??_C@_0M@A@cycles_used?$AA@      ;712.2
        call      __assert                                      ;712.2
                                ; LOE ebx ebp esi
$B8$54:                         ; Preds $B8$8
        add       esp, 12                                       ;712.2
                                ; LOE ebx ebp esi
$B8$9:                          ; Preds $B8$54
$LN63:

;;; 
;;; 	//3.5MHz = 70000 cycles per 1/50th (ish)
;;; 	interrupt_timer -= cycles_used;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;715.21
                                ; LOE edx ebx ebp esi
$B8$10:                         ; Preds $B8$7 $B8$9
$LN64:
        mov       edi, DWORD PTR [esi+228]                      ;715.2
        sub       edi, edx                                      ;715.2
        mov       DWORD PTR [esi+228], edi                      ;715.2
$LN65:

;;; 	if (interrupt_timer < 0 && !last_was_ei)

        test      edi, edi                                      ;716.2
        jl        $B8$43        ; Prob 16%                      ;716.2
                                ; LOE edx ebx ebp esi
$B8$11:                         ; Preds $B8$47 $B8$43 $B8$10
$LN66:

;;; 	{
;;; 		if (peek_fast(sregs->pc)==118)//halt
;;; 			sregs->pc++;
;;; 		interrupt();
;;; 		interrupt_timer = frame_length;
;;; 	}
;;; 
;;; 	//process the audio
;;; 	if (!tape_playing)

        movzx     edi, BYTE PTR [esi+244]                       ;725.7
$LN67:
        test      edi, edi                                      ;725.2
        jne       $B8$18        ; Prob 50%                      ;725.2
                                ; LOE edx ebx ebp esi
$B8$12:                         ; Preds $B8$11
$LN68:

;;; 	{
;;; 		ear_timer -= cycles_used;

        mov       edi, DWORD PTR [esi+224]                      ;727.3
        sub       edi, edx                                      ;727.3
        mov       DWORD PTR [esi+224], edi                      ;727.3
$LN69:

;;; 		if (ear_timer < 0)

        test      edi, edi                                      ;728.3
        jl        $B8$25        ; Prob 5%                       ;728.3
                                ; LOE edx ebx ebp esi
$B8$13:                         ; Preds $B8$26 $B8$12
$LN70:

;;; 		{
;;; 			add_click(ear);
;;; 			ear_timer += ear_cycle;
;;; 		}
;;; 		if (machine_id >= SPEC_128K)

        mov       edi, DWORD PTR [esi+4]                        ;733.7
$LN71:
        cmp       edi, 2                                        ;733.3
        jl        $B8$16        ; Prob 50%                      ;733.3
                                ; LOE edx ebx ebp esi
$B8$14:                         ; Preds $B8$13
$LN72:

;;; 		{
;;; 			ay_timer -= cycles_used;

        mov       eax, DWORD PTR [esi+236]                      ;735.4
        sub       eax, edx                                      ;735.4
$LN73:

;;; 			if (ay_timer < 0)

        test      eax, eax                                      ;736.4
        jl        $B8$22        ; Prob 16%                      ;736.4
                                ; LOE eax edx ebx ebp esi
$B8$15:                         ; Preds $B8$14
$LN74:

;;; 			{
;;; 				ay_timer += ay_countdown;
;;; 				if (fast_screen == false)
;;; 					AY_update(ay_timer);
;;; 			}
;;; 		}
;;; 		
;;; 		ay_cycles += cycles_used;
;;; 		tape_cycles = 0;
;;; 	}
;;; 	else
;;; 	{
;;; 		tape_cycles += cycles_used;
;;; 		tape_cycles -= tape_cycles_adjust;
;;; 		tape_cycles_adjust = 0;
;;; 	}
;;; 
;;; 	//process the screen
;;; 	if (fast_screen == true)

        movzx     edi, BYTE PTR [esi+260]                       ;755.6
$LN75:
        mov       DWORD PTR [esi+236], eax                      ;738.5
        jmp       $B8$17        ; Prob 100%                     ;738.5
                                ; LOE edx ebx ebp esi edi
$B8$16:                         ; Preds $B8$13
$LN76:
        movzx     edi, BYTE PTR [esi+260]                       ;755.6
                                ; LOE edx ebx ebp esi edi
$B8$17:                         ; Preds $B8$24 $B8$22 $B8$15 $B8$16
$LN77:
        add       DWORD PTR ?ay_cycles@@3IA, edx                ;744.3
$LN78:
        mov       DWORD PTR ?tape_cycles@@3IA, 0                ;745.3
        jmp       $B8$19        ; Prob 100%                     ;745.3
                                ; LOE edx ebx ebp esi edi
$B8$18:                         ; Preds $B8$11
$LN79:
        mov       edi, edx                                      ;749.3
        add       edi, DWORD PTR ?tape_cycles@@3IA              ;749.3
$LN80:
        sub       edi, DWORD PTR ?tape_cycles_adjust@@3IA       ;750.3
$LN81:
        mov       DWORD PTR ?tape_cycles_adjust@@3IA, 0         ;751.3
$LN82:
        mov       DWORD PTR ?tape_cycles@@3IA, edi              ;750.3
$LN83:
        movzx     edi, BYTE PTR [esi+260]                       ;755.6
                                ; LOE edx ebx ebp esi edi
$B8$19:                         ; Preds $B8$17 $B8$18
$LN84:
        cmp       edi, 1                                        ;755.2
        je        $B8$35        ; Prob 16%                      ;755.2
                                ; LOE edx ebx ebp esi
$B8$20:                         ; Preds $B8$19
$LN85:

;;; 	{
;;; 		frame_timer -= cycles_used;
;;; 		if (frame_timer < 0)
;;; 		{
;;; 			unsigned int scanline;
;;; 
;;; 			scanline = (cycle % frame_length) / line_length;
;;; 			borders[scanline] = border;
;;; 
;;; 			if (scanline == scanlines-1)
;;; 			{
;;; 				if (machine_id >= SPEC_128K)
;;; 				{
;;; 					if (shadow_screen)
;;; 						screen->convert_screen(first_scanline, scanlines, rambanks[7].memory, (cycle>>13)&1, borders);
;;; 					else
;;; 						screen->convert_screen(first_scanline, scanlines, rambanks[5].memory, (cycle>>13)&1, borders);
;;; 				}
;;; 				else
;;; 				{
;;; 					screen->convert_screen(first_scanline, scanlines, membank[1]->memory, (cycle>>13)&1, borders);
;;; 				}
;;; 			}
;;; 
;;; 			frame_timer += line_length;
;;; 		}
;;; 	}
;;; 	else
;;; 	{
;;; 		frame_timer -= cycles_used;

        mov       edi, DWORD PTR [esi+232]                      ;785.3
        sub       edi, edx                                      ;785.3
        mov       DWORD PTR [esi+232], edi                      ;785.3
$LN86:

;;; 		if (frame_timer < 0)

        test      edi, edi                                      ;786.3
        jl        $B8$27        ; Prob 16%                      ;786.3
                                ; LOE ebx ebp esi
$B8$21:                         ; Preds $B8$42 $B8$35 $B8$34 $B8$20
$LN87:

;;; 		{
;;; 			unsigned int scanline;
;;; 
;;; 			scanline = (cycle % frame_length) / line_length;
;;; 			borders[scanline] = border;
;;; 
;;; 			if (machine_id >= SPEC_128K)
;;; 			{
;;; 				if (shadow_screen)
;;; 					screen->convert_scanline(first_scanline, scanline, rambanks[7].memory, (cycle>>13)&1, border);
;;; 				else
;;; 					screen->convert_scanline(first_scanline, scanline, rambanks[5].memory, (cycle>>13)&1, border);
;;; 			}
;;; 			else
;;; 			{
;;; 				screen->convert_scanline(first_scanline, scanline, membank[1]->memory, (cycle>>13)&1, border);
;;; 			}
;;; 			if (scanline == scanlines-1)
;;; 			{
;;; 				screen->repaint_screen(first_scanline);
;;; 			}
;;; 			
;;; 			frame_timer += line_length;
;;; 		}
;;; 	}
;;; 
;;; 	last_was_ei = 0;

        mov       BYTE PTR [esi], 0                             ;813.2
$LN88:

;;; 
;;; 	cycle += cycles_used;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;815.11
$LN89:
        add       DWORD PTR [esi+12], edx                       ;815.2
$LN90:

;;; return sregs->pc;

        movzx     eax, WORD PTR [ebx+10]                        ;816.8
        pop       ebx                                           ;816.8
        pop       esi                                           ;816.8
        pop       edi                                           ;816.8
        ret                                                     ;816.8
                                ; LOE
$B8$22:                         ; Preds $B8$14                  ; Infreq
$LN91:
        mov       edi, DWORD PTR [esi+240]                      ;738.17
$LN92:
        add       eax, edi                                      ;738.5
$LN93:
        movzx     edi, BYTE PTR [esi+260]                       ;739.9
$LN94:
        mov       DWORD PTR [esi+236], eax                      ;738.5
$LN95:
        test      edi, edi                                      ;739.5
        jne       $B8$17        ; Prob 78%                      ;739.5
                                ; LOE eax edx ebx ebp esi edi
$B8$23:                         ; Preds $B8$22                  ; Infreq
$LN96:
        push      eax                                           ;738.5
$LN97:
        call      ?AY_update@@YAXH@Z                            ;740.6
                                ; LOE ebx ebp esi
$B8$55:                         ; Preds $B8$23                  ; Infreq
        pop       ecx                                           ;740.6
                                ; LOE ebx ebp esi
$B8$24:                         ; Preds $B8$55                  ; Infreq
$LN98:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;744.16
$LN99:
        movzx     edi, BYTE PTR [esi+260]                       ;755.6
        jmp       $B8$17        ; Prob 100%                     ;755.6
                                ; LOE edx ebx ebp esi edi
$B8$25:                         ; Preds $B8$12                  ; Infreq
$LN100:
        movzx     edx, BYTE PTR [esi+10]                        ;730.14
        push      edx                                           ;730.14
$LN101:
        call      ?add_click@@YAXE@Z                            ;730.4
                                ; LOE ebx ebp esi
$B8$56:                         ; Preds $B8$25                  ; Infreq
        pop       ecx                                           ;730.4
                                ; LOE ebx ebp esi
$B8$26:                         ; Preds $B8$56                  ; Infreq
$LN102:
        mov       edx, DWORD PTR [esi+216]                      ;731.17
$LN103:
        add       DWORD PTR [esi+224], edx                      ;731.4
$LN104:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;735.16
        jmp       $B8$13        ; Prob 100%                     ;735.16
                                ; LOE edx ebx ebp esi
$B8$27:                         ; Preds $B8$20                  ; Infreq
$LN105:
        mov       ecx, DWORD PTR [esi+208]                      ;790.24
        mov       eax, DWORD PTR [esi+12]                       ;790.24
        xor       edx, edx                                      ;790.24
        div       ecx                                           ;790.24
$LN106:
        mov       ecx, DWORD PTR [esi+204]                      ;790.40
        mov       eax, edx                                      ;790.40
        xor       edx, edx                                      ;790.40
        div       ecx                                           ;790.40
        mov       edi, eax                                      ;790.40
$LN107:
        movzx     eax, BYTE PTR [esi+8]                         ;791.24
$LN108:
        mov       BYTE PTR [edi+esi+268], al                    ;791.4
$LN109:
        mov       eax, DWORD PTR [esi+4]                        ;793.8
$LN110:
        cmp       eax, 2                                        ;793.4
        jl        $B8$31        ; Prob 22%                      ;793.4
                                ; LOE ebx ebp esi edi
$B8$28:                         ; Preds $B8$27                  ; Infreq
$LN111:
        mov       eax, DWORD PTR [esi+16]                       ;795.9
$LN112:
        test      eax, eax                                      ;795.5
        je        $B8$30        ; Prob 50%                      ;795.5
                                ; LOE ebx ebp esi edi
$B8$29:                         ; Preds $B8$28                  ; Infreq
$LN113:
        mov       edx, DWORD PTR [esi+12]                       ;796.78
$LN114:
        movzx     eax, BYTE PTR [esi+8]                         ;796.92
        push      eax                                           ;796.92
$LN115:
        mov       ecx, DWORD PTR [esi+248]                      ;796.14
$LN116:
        shr       edx, 13                                       ;796.85
$LN117:
        and       edx, 1                                        ;796.89
$LN118:
        push      edx                                           ;796.92
        push      DWORD PTR [esi+132]                           ;796.92
        push      edi                                           ;796.92
        push      DWORD PTR [esi+196]                           ;796.92
$LN119:
        call      ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z     ;796.14
        jmp       $B8$32        ; Prob 100%                     ;796.14
                                ; LOE ebx ebp esi edi
$B8$30:                         ; Preds $B8$28                  ; Infreq
$LN120:
        mov       edx, DWORD PTR [esi+12]                       ;798.78
$LN121:
        movzx     eax, BYTE PTR [esi+8]                         ;798.92
        push      eax                                           ;798.92
$LN122:
        mov       ecx, DWORD PTR [esi+248]                      ;798.14
$LN123:
        shr       edx, 13                                       ;798.85
$LN124:
        and       edx, 1                                        ;798.89
$LN125:
        push      edx                                           ;798.92
        push      DWORD PTR [esi+108]                           ;798.92
        push      edi                                           ;798.92
        push      DWORD PTR [esi+196]                           ;798.92
$LN126:
        call      ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z     ;798.14
        jmp       $B8$32        ; Prob 100%                     ;798.14
                                ; LOE ebx ebp esi edi
$B8$31:                         ; Preds $B8$27                  ; Infreq
$LN127:
        mov       ecx, DWORD PTR [esi+28]                       ;802.56
$LN128:
        mov       edx, DWORD PTR [esi+12]                       ;802.77
$LN129:
        movzx     eax, BYTE PTR [esi+8]                         ;802.91
        push      eax                                           ;802.91
$LN130:
        shr       edx, 13                                       ;802.84
$LN131:
        and       edx, 1                                        ;802.88
$LN132:
        push      edx                                           ;802.91
        push      DWORD PTR [ecx+8]                             ;802.91
$LN133:
        mov       ecx, DWORD PTR [esi+248]                      ;802.13
$LN134:
        push      edi                                           ;802.91
        push      DWORD PTR [esi+196]                           ;802.91
$LN135:
        call      ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z     ;802.13
                                ; LOE ebx ebp esi edi
$B8$32:                         ; Preds $B8$29 $B8$30 $B8$31    ; Infreq
$LN136:
        mov       eax, DWORD PTR [esi+212]                      ;804.20
$LN137:
        add       eax, -1                                       ;804.30
$LN138:
        cmp       edi, eax                                      ;804.4
        jne       $B8$34        ; Prob 78%                      ;804.4
                                ; LOE ebx ebp esi
$B8$33:                         ; Preds $B8$32                  ; Infreq
$LN139:
        push      DWORD PTR [esi+196]                           ;806.28
$LN140:
        mov       ecx, DWORD PTR [esi+248]                      ;806.13
        call      ?repaint_screen@ZXSCREEN@@QAEXI@Z             ;806.13
                                ; LOE ebx ebp esi
$B8$34:                         ; Preds $B8$33 $B8$32           ; Infreq
$LN141:
        mov       edx, DWORD PTR [esi+204]                      ;809.19
$LN142:
        add       DWORD PTR [esi+232], edx                      ;809.4
        jmp       $B8$21        ; Prob 100%                     ;809.4
                                ; LOE ebx ebp esi
$B8$35:                         ; Preds $B8$19                  ; Infreq
$LN143:
        mov       edi, DWORD PTR [esi+232]                      ;757.3
        sub       edi, edx                                      ;757.3
        mov       DWORD PTR [esi+232], edi                      ;757.3
$LN144:
        test      edi, edi                                      ;758.3
        jge       $B8$21        ; Prob 84%                      ;758.3
                                ; LOE ebx ebp esi
$B8$36:                         ; Preds $B8$35                  ; Infreq
$LN145:
        mov       edi, DWORD PTR [esi+208]                      ;762.24
        mov       eax, DWORD PTR [esi+12]                       ;762.24
        xor       edx, edx                                      ;762.24
        div       edi                                           ;762.24
$LN146:
        mov       edi, DWORD PTR [esi+204]                      ;762.40
        mov       eax, edx                                      ;762.40
        xor       edx, edx                                      ;762.40
        div       edi                                           ;762.40
        mov       edx, eax                                      ;762.40
$LN147:
        movzx     eax, BYTE PTR [esi+8]                         ;763.24
$LN148:
        mov       BYTE PTR [edx+esi+268], al                    ;763.4
$LN149:
        mov       edi, DWORD PTR [esi+212]                      ;765.20
$LN150:
        lea       eax, DWORD PTR [edi-1]                        ;765.30
$LN151:
        cmp       edx, eax                                      ;765.4
        jne       $B8$42        ; Prob 50%                      ;765.4
                                ; LOE ebx ebp esi edi
$B8$37:                         ; Preds $B8$36                  ; Infreq
$LN152:
        mov       edx, DWORD PTR [esi+4]                        ;767.9
$LN153:
        cmp       edx, 2                                        ;767.5
        jl        $B8$41        ; Prob 22%                      ;767.5
                                ; LOE ebx ebp esi edi
$B8$38:                         ; Preds $B8$37                  ; Infreq
$LN154:
        mov       edx, DWORD PTR [esi+16]                       ;769.10
$LN155:
        test      edx, edx                                      ;769.6
        je        $B8$40        ; Prob 50%                      ;769.6
                                ; LOE ebx ebp esi edi
$B8$39:                         ; Preds $B8$38                  ; Infreq
$LN156:
        mov       eax, DWORD PTR [esi+12]                       ;770.78
$LN157:
        mov       ecx, DWORD PTR [esi+248]                      ;770.15
$LN158:
        shr       eax, 13                                       ;770.85
$LN159:
        and       eax, 1                                        ;770.89
$LN160:
        lea       edx, DWORD PTR [esi+268]                      ;770.92
        push      edx                                           ;770.92
        push      eax                                           ;770.92
        push      DWORD PTR [esi+132]                           ;770.92
        push      edi                                           ;770.92
        push      DWORD PTR [esi+196]                           ;770.92
$LN161:
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;770.15
        jmp       $B8$42        ; Prob 100%                     ;770.15
                                ; LOE ebx ebp esi
$B8$40:                         ; Preds $B8$38                  ; Infreq
$LN162:
        mov       eax, DWORD PTR [esi+12]                       ;772.78
$LN163:
        mov       ecx, DWORD PTR [esi+248]                      ;772.15
$LN164:
        shr       eax, 13                                       ;772.85
$LN165:
        and       eax, 1                                        ;772.89
$LN166:
        lea       edx, DWORD PTR [esi+268]                      ;772.92
        push      edx                                           ;772.92
        push      eax                                           ;772.92
        push      DWORD PTR [esi+108]                           ;772.92
        push      edi                                           ;772.92
        push      DWORD PTR [esi+196]                           ;772.92
$LN167:
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;772.15
        jmp       $B8$42        ; Prob 100%                     ;772.15
                                ; LOE ebx ebp esi
$B8$41:                         ; Preds $B8$37                  ; Infreq
$LN168:
        mov       ecx, DWORD PTR [esi+28]                       ;776.56
$LN169:
        mov       eax, DWORD PTR [esi+12]                       ;776.77
$LN170:
        shr       eax, 13                                       ;776.84
$LN171:
        and       eax, 1                                        ;776.88
$LN172:
        lea       edx, DWORD PTR [esi+268]                      ;776.91
        push      edx                                           ;776.91
        push      eax                                           ;776.91
        push      DWORD PTR [ecx+8]                             ;776.91
        push      edi                                           ;776.91
        push      DWORD PTR [esi+196]                           ;776.91
$LN173:
        mov       ecx, DWORD PTR [esi+248]                      ;776.14
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;776.14
                                ; LOE ebx ebp esi
$B8$42:                         ; Preds $B8$39 $B8$40 $B8$41 $B8$36 ; Infreq
$LN174:
        mov       edx, DWORD PTR [esi+204]                      ;780.19
$LN175:
        add       DWORD PTR [esi+232], edx                      ;780.4
        jmp       $B8$21        ; Prob 100%                     ;780.4
                                ; LOE ebx ebp esi
$B8$43:                         ; Preds $B8$10                  ; Infreq
$LN176:
        movzx     edi, BYTE PTR [esi]                           ;716.30
$LN177:
        test      edi, edi                                      ;716.2
        jne       $B8$11        ; Prob 95%                      ;716.2
                                ; LOE edx ebx ebp esi
$B8$44:                         ; Preds $B8$43                  ; Infreq
$LN178:
        movzx     edx, WORD PTR [ebx+10]                        ;718.17
$LN179:
        mov       edi, edx                                      ;718.7
        sar       edi, 14                                       ;718.7
        mov       edi, DWORD PTR [esi+edi*4+24]                 ;718.7
        mov       edi, DWORD PTR [edi+8]                        ;718.7
        mov       eax, edx                                      ;718.7
        and       eax, 16383                                    ;718.7
        movzx     edi, BYTE PTR [eax+edi]                       ;718.7
$LN180:
        cmp       edi, 118                                      ;718.3
        jne       $B8$46        ; Prob 84%                      ;718.3
                                ; LOE edx ebx ebp esi
$B8$45:                         ; Preds $B8$44                  ; Infreq
$LN181:
        add       edx, 1                                        ;719.4
        mov       WORD PTR [ebx+10], dx                         ;719.4
                                ; LOE ebx ebp esi
$B8$46:                         ; Preds $B8$45 $B8$44           ; Infreq
$LN182:
        call      ?interrupt@@YAXXZ                             ;720.3
                                ; LOE ebx ebp esi
$B8$47:                         ; Preds $B8$46                  ; Infreq
$LN183:
        mov       edx, DWORD PTR [esi+208]                      ;721.21
$LN184:
        mov       DWORD PTR [esi+228], edx                      ;721.3
$LN185:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;727.16
        jmp       $B8$11        ; Prob 100%                     ;727.16
        ALIGN     4
                                ; LOE edx ebx ebp esi
; mark_end;
?emulate_next@MACHINE@@AAEGXZ ENDP
.LN?emulate_next@MACHINE@@AAEGXZ:
;?emulate_next@MACHINE@@AAEGXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?emulate_next@MACHINE@@AAEGXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peekc@MACHINE@@QAEEG@Z
; -- Begin  ?peekc@MACHINE@@QAEEG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peekc@MACHINE@@QAEEG@Z

?peekc@MACHINE@@QAEEG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 12 + esp
$B9$1:                          ; Preds $B9$0

;;; {

$LN186:
        push      esi                                           ;192.1
        push      ebp                                           ;192.1
        mov       esi, ecx                                      ;192.1
$LN187:
        movzx     ebp, WORD PTR [esp+12]                        ;191.24
$LN188:

;;; 	int bank;
;;; 
;;; 	mark_type(a, MK_CODE);

        push      1                                             ;195.15
        push      ebp                                           ;195.15
$LN189:
        call      ?mark_type@@YAXGH@Z                           ;195.2
                                ; LOE ebx ebp esi edi
$B9$2:                          ; Preds $B9$1
$LN190:

;;; 
;;; 	bank = a>>14;

        mov       edx, ebp                                      ;197.12
        sar       edx, 14                                       ;197.12
$LN191:

;;; 	contend(bank);
;;; 	return membank[bank]->memory[a&0x3fff];

        mov       ecx, DWORD PTR [esi+edx*4+24]                 ;199.9
        mov       eax, DWORD PTR [ecx+8]                        ;199.9
$LN192:
        and       ebp, 16383                                    ;199.33
$LN193:
        movzx     eax, BYTE PTR [eax+ebp]                       ;199.9
        add       esp, 8                                        ;199.9
        pop       ebp                                           ;199.9
        pop       esi                                           ;199.9
        ret       4                                             ;199.9
        ALIGN     4
                                ; LOE
; mark_end;
?peekc@MACHINE@@QAEEG@Z ENDP
.LN?peekc@MACHINE@@QAEEG@Z:
;?peekc@MACHINE@@QAEEG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peekc@MACHINE@@QAEEG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?contend@MACHINE@@AAEXH@Z
; -- Begin  ?contend@MACHINE@@AAEXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?contend@MACHINE@@AAEXH@Z

?contend@MACHINE@@AAEXH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(bank): 4 + esp
$B10$1:                         ; Preds $B10$0

;;; {

$LN194:

;;; 	bank;
;;; #if READ_CONTENTION
;;; 	if (bank==1 || (membank[bank]->flags&BF_CONTENDED))
;;; 	{
;;; 
;;; 		int scanline;
;;; 		int scanpixel;
;;; 		scanline = (cycle%frame_length) / line_length;
;;; 		scanpixel = (cycle%frame_length) % line_length;
;;; 		if (scanline >= (int)first_scanline && scanline < (int)first_scanline+192)
;;; 		{
;;; 			//we're on a visible scanline, check for borders
;;; 			if (scanpixel >= 47 && scanpixel < 47+128)
;;; 			{
;;; 				int contention;
;;; 				contention = (scanpixel-47)&7;
;;; 				switch (machine_id)
;;; 				{
;;; 					case SPEC_48K:
;;; 					case SPEC_16K:
;;; 						cycles_used += max(0, contention-2);
;;; 						break;
;;; 					default:
;;; 						cycles_used += max(0, contention-1);
;;; 				}
;;; 
;;; 			}
;;; 		}
;;; 	}
;;; #endif
;;; }

$LN195:
        ret       4                                             ;169.1
        ALIGN     4
                                ; LOE
; mark_end;
?contend@MACHINE@@AAEXH@Z ENDP
.LN?contend@MACHINE@@AAEXH@Z:
;?contend@MACHINE@@AAEXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?contend@MACHINE@@AAEXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??1MACHINE@@QAE@XZ
; -- Begin  ??1MACHINE@@QAE@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ??1MACHINE@@QAE@XZ

??1MACHINE@@QAE@XZ	PROC NEAR
; parameter 1(this): ecx
$B11$1:                         ; Preds $B11$0

;;; {

$LN196:
        push      ebp                                           ;1114.1
        mov       eax, ecx                                      ;1114.1
$LN197:

;;; 	emulating = EMU_QUIT;
;;; 	emu_run = false;

        mov       ebp, eax                                      ;1116.2
$LN198:
        mov       DWORD PTR [eax+264], 4                        ;1115.2
$LN199:
        mov       BYTE PTR ?emu_run@@4_NA, 0                    ;1116.2
        
                                ; LOE ebx ebp esi edi
$B11$2:                         ; Preds $B11$1 $B11$3
$LN200:

;;; 	while (emu_run == false)
;;; 		Sleep(1);

        push      1                                             ;1118.9
$LN201:
        call      DWORD PTR __imp__Sleep@4                      ;1118.3
                                ; LOE ebx ebp esi edi
$B11$3:                         ; Preds $B11$2
$LN202:
        movzx     edx, BYTE PTR ?emu_run@@4_NA                  ;1117.25
$LN203:
        test      edx, edx                                      ;1117.2
        je        $B11$2        ; Prob 90%                      ;1117.2
                                ; LOE ebx ebp esi edi
$B11$4:                         ; Preds $B11$3
        mov       eax, ebp                                      ;
$LN204:

;;; 
;;; 	delete screen;

        mov       ecx, DWORD PTR [eax+248]                      ;1120.9
        test      ecx, ecx                                      ;1120.9
        je        $B11$6        ; Prob 33%                      ;1120.9
                                ; LOE ecx ebx ebp esi edi
$B11$5:                         ; Preds $B11$4
$LN205:
        push      1                                             ;1120.2
        call      ??_EZXSCREEN@@QAEPAXI@Z                       ;1120.2
                                ; LOE ebx ebp esi edi
$B11$6:                         ; Preds $B11$5 $B11$4

;;; }

$LN206:
        pop       ebp                                           ;1121.1
        ret                                                     ;1121.1
        ALIGN     4
                                ; LOE
; mark_end;
??1MACHINE@@QAE@XZ ENDP
.LN??1MACHINE@@QAE@XZ:
;??1MACHINE@@QAE@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??1MACHINE@@QAE@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z
; -- Begin  ?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z

?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(start_regs): 16 + esp
$B12$1:                         ; Preds $B12$0

;;; {

$LN207:
        push      edi                                           ;645.1
        push      esi                                           ;645.1
        push      ebx                                           ;645.1
        mov       edi, ecx                                      ;645.1
$LN208:
        mov       esi, DWORD PTR [esp+16]                       ;644.25
$LN209:

;;; //	init_parity();
;;; 	REG_PACK *sregs;
;;; 
;;; 	sregs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;649.10
                                ; LOE eax ebp esi edi
$B12$7:                         ; Preds $B12$1
        mov       ebx, eax                                      ;649.10
                                ; LOE ebx ebp esi edi
$B12$2:                         ; Preds $B12$7
$LN210:

;;; 
;;; 	sregs->i = start_regs->I;

        movzx     edx, BYTE PTR [esi]                           ;651.13
$LN211:
        mov       BYTE PTR [ebx+12], dl                         ;651.2
$LN212:

;;; 	sregs->exregs.hl = start_regs->HL_alt;

        movzx     edx, WORD PTR [esi+2]                         ;652.21
$LN213:
        mov       WORD PTR [ebx+30], dx                         ;652.2
$LN214:

;;; 	sregs->exregs.de = start_regs->DE_alt;

        movzx     edx, WORD PTR [esi+4]                         ;653.21
$LN215:
        mov       WORD PTR [ebx+28], dx                         ;653.2
$LN216:

;;; 	sregs->exregs.bc = start_regs->BC_alt;

        movzx     edx, WORD PTR [esi+6]                         ;654.21
$LN217:
        mov       WORD PTR [ebx+26], dx                         ;654.2
$LN218:

;;; 	sregs->exregs.af = start_regs->AF_alt;

        movzx     edx, WORD PTR [esi+8]                         ;655.21
$LN219:
        mov       WORD PTR [ebx+24], dx                         ;655.2
$LN220:

;;; 
;;; 	sregs->w.hl = start_regs->HL;

        movzx     edx, WORD PTR [esi+10]                        ;657.16
$LN221:
        mov       WORD PTR [ebx+6], dx                          ;657.2
$LN222:

;;; 	sregs->w.de = start_regs->DE;

        movzx     edx, WORD PTR [esi+12]                        ;658.16
$LN223:
        mov       WORD PTR [ebx+4], dx                          ;658.2
$LN224:

;;; 	sregs->w.bc = start_regs->BC;

        movzx     edx, WORD PTR [esi+14]                        ;659.16
$LN225:
        mov       WORD PTR [ebx+2], dx                          ;659.2
$LN226:

;;; 	sregs->w.af = start_regs->AF;

        movzx     edx, WORD PTR [esi+22]                        ;660.16
$LN227:
        mov       WORD PTR [ebx], dx                            ;660.2
$LN228:

;;; 
;;; 	sregs->ix[R_IX].i = start_regs->IX;

        movzx     edx, WORD PTR [esi+18]                        ;662.22
$LN229:
        mov       WORD PTR [ebx+20], dx                         ;662.2
$LN230:

;;; 	sregs->ix[R_IY].i = start_regs->IY;

        movzx     edx, WORD PTR [esi+16]                        ;663.22
$LN231:
        mov       WORD PTR [ebx+22], dx                         ;663.2
$LN232:

;;; 
;;; 	setr(start_regs->R);

        movzx     edx, BYTE PTR [esi+21]                        ;665.7
        push      edx                                           ;665.7
$LN233:
        call      ?setr@@YAXE@Z                                 ;665.2
                                ; LOE ebx ebp esi edi
$B12$8:                         ; Preds $B12$2
        pop       ecx                                           ;665.2
                                ; LOE ebx ebp esi edi
$B12$3:                         ; Preds $B12$8
$LN234:

;;; 
;;; 	sregs->sp = start_regs->SP;

        movzx     edx, WORD PTR [esi+24]                        ;667.14
$LN235:
        mov       WORD PTR [ebx+8], dx                          ;667.2
$LN236:

;;; 
;;; 	sregs->im = start_regs->interrupt_mode;

        movzx     edx, BYTE PTR [esi+26]                        ;669.14
$LN237:
        mov       BYTE PTR [ebx+17], dl                         ;669.2
$LN238:

;;; 
;;; 	sregs->iff1 = start_regs->interrupt&1;

        movzx     edx, BYTE PTR [esi+20]                        ;671.16
$LN239:
        and       edx, 1                                        ;671.38
$LN240:
        mov       BYTE PTR [ebx+15], dl                         ;671.2
$LN241:

;;; 	sregs->iff2 = (start_regs->interrupt>>1)&1;

        movzx     edx, BYTE PTR [esi+20]                        ;672.17
$LN242:
        sar       edx, 1                                        ;672.40
$LN243:
        and       edx, 1                                        ;672.43
$LN244:
        mov       BYTE PTR [ebx+16], dl                         ;672.2
$LN245:

;;; 
;;; 	border = start_regs->border_colour;

        movzx     edx, BYTE PTR [esi+27]                        ;674.11
$LN246:
        mov       BYTE PTR [edi+8], dl                          ;674.2
$LN247:

;;; 
;;; //	retn();
;;; 	sregs->pc = start_regs->PC;

        movzx     edx, WORD PTR [esi+28]                        ;677.14
$LN248:
        mov       WORD PTR [ebx+10], dx                         ;677.2
$LN249:

;;; 
;;; 	sregs->r7 = start_regs->R7;

        movzx     edx, BYTE PTR [esi+31]                        ;679.14
$LN250:
        mov       BYTE PTR [ebx+14], dl                         ;679.2
$LN251:

;;; 
;;; 	cycle = 0;
;;; 
;;; 	port_7FFD = start_regs->port_7ffd;
;;; 	out(0x7ffd, port_7FFD);

        mov       ecx, edi                                      ;684.2
$LN252:
        mov       DWORD PTR [edi+12], 0                         ;681.2
$LN253:
        movzx     edx, BYTE PTR [esi+30]                        ;683.14
$LN254:
        mov       BYTE PTR [edi+220], dl                        ;683.2
        push      edx                                           ;683.2
        push      32765                                         ;683.2
$LN255:
        call      ?out@MACHINE@@QAEXGE@Z                        ;684.2
                                ; LOE ebx ebp
$B12$4:                         ; Preds $B12$3
$LN256:

;;; 
;;; return sregs->pc;

        movzx     eax, WORD PTR [ebx+10]                        ;686.8
        pop       ebx                                           ;686.8
        pop       esi                                           ;686.8
        pop       edi                                           ;686.8
        ret       4                                             ;686.8
        ALIGN     4
                                ; LOE
; mark_end;
?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z ENDP
.LN?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z:
;?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?emulate_start_game@MACHINE@@QAEGPAUSTART_REGS@@@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?out@MACHINE@@QAEXGE@Z
; -- Begin  ?out@MACHINE@@QAEXGE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?out@MACHINE@@QAEXGE@Z

?out@MACHINE@@QAEXGE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(p): 8 + esp
; parameter 3(d): 12 + esp
$B13$1:                         ; Preds $B13$0

;;; {

$LN257:
        push      ebx                                           ;907.1
$LN258:
        movzx     eax, WORD PTR [esp+8]                         ;906.15
$LN259:

;;; 
;;; 	//AY register 11xx xxxx xxxx xx0x
;;; 	if ((p&0xC002) == 0xC000)

        mov       edx, eax                                      ;910.9
        and       edx, 49154                                    ;910.9
$LN260:
        cmp       edx, 49152                                    ;910.2
        je        $B13$57       ; Prob 16%                      ;910.2
                                ; LOE eax edx ecx ebp esi edi
$B13$2:                         ; Preds $B13$58 $B13$57 $B13$1
$LN261:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_128K:
;;; 			case SPEC_PLUS2:
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				AY_reg(d);
;;; 				return;
;;; 		}
;;; 	}
;;; 	//AY data 10xx xxxx xxxx xx0x
;;; 	if ((p&0xC002) == 0x8000)

        cmp       edx, 32768                                    ;923.2
        je        $B13$53       ; Prob 16%                      ;923.2
                                ; LOE eax edx ecx ebp esi edi
$B13$3:                         ; Preds $B13$54 $B13$53 $B13$2
$LN262:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_128K:
;;; 			case SPEC_PLUS2:
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				AY_data(d);
;;; 				//AY_update(ay_cycles);
;;; 				//ay_cycles=0;
;;; 				return;
;;; 		}
;;; 	}
;;; 	//128k memory page 01xx xxxx xxxx xx0x
;;; 	if ((p&0xC002) == 0x4000)

        cmp       edx, 16384                                    ;938.2
        je        $B13$36       ; Prob 16%                      ;938.2
                                ; LOE eax ecx ebp esi edi
$B13$4:                         ; Preds $B13$36 $B13$44 $B13$43 $B13$3 $B13$38
                                ;       $B13$45
$LN263:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_128K:
;;; 			case SPEC_PLUS2:
;;; 				if (port_7FFD & 0x20)
;;; 					break;
;;; 				membank[3] = &rambanks[d&0x7];
;;; 				shadow_screen = !!(d&0x8);
;;; 
;;; 				membank[0] = &rombanks[!!(d&0x10)];
;;; 				port_7FFD = d;
;;; 				return;
;;; 
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				if (port_7FFD & 0x20)
;;; 					break;
;;; 
;;; 				{
;;; 				int rom;
;;; 				membank[3] = &rambanks[d&0x7];
;;; 				shadow_screen = !!(d&0x8);
;;; 
;;; 				rom = !!(d&0x10);
;;; 				rom += 2*(!!(port_1FFD&0x4));
;;; 
;;; 				membank[0] = &rombanks[rom];
;;; 				port_7FFD = d;
;;; 				}
;;; 				return;
;;; 		}
;;; 	}
;;; 	//+3 memory page 0001 xxxx xxxx xx0x
;;; 	if ((p&0xF002) == 0x1000)

        mov       ebx, eax                                      ;973.9
        and       ebx, 61442                                    ;973.9
$LN264:
        cmp       ebx, 4096                                     ;973.2
        je        $B13$16       ; Prob 16%                      ;973.2
                                ; LOE eax ecx ebx ebp esi edi
$B13$5:                         ; Preds $B13$17 $B13$16 $B13$4 $B13$18
$LN265:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				if (port_7FFD & 0x20)
;;; 					break;
;;; 				port_1FFD = d;
;;; 				if (d&1)
;;; 				{
;;; 					//special mode
;;; 					switch ((d>>1)&0x3)
;;; 					{
;;; 						case 0:
;;; 							membank[0] = &rambanks[0];
;;; 							membank[1] = &rambanks[1];
;;; 							membank[2] = &rambanks[2];
;;; 							membank[3] = &rambanks[3];
;;; 							break;
;;; 						case 1:
;;; 							membank[0] = &rambanks[4];
;;; 							membank[1] = &rambanks[5];
;;; 							membank[2] = &rambanks[6];
;;; 							membank[3] = &rambanks[7];
;;; 							break;
;;; 						case 2:
;;; 							membank[0] = &rambanks[4];
;;; 							membank[1] = &rambanks[5];
;;; 							membank[2] = &rambanks[6];
;;; 							membank[3] = &rambanks[3];
;;; 							break;
;;; 						case 3:
;;; 							membank[0] = &rambanks[4];
;;; 							membank[1] = &rambanks[7];
;;; 							membank[2] = &rambanks[6];
;;; 							membank[3] = &rambanks[3];
;;; 							break;
;;; 					}
;;; 				}
;;; 				else
;;; 				{
;;; 					int rom;
;;; 					membank[3] = &rambanks[port_7FFD&0x7];
;;; 					shadow_screen = !!(port_7FFD&0x8);
;;; 
;;; 					rom = !!(port_7FFD&0x10);
;;; 					rom += 2*(!!(d&0x4));
;;; 
;;; 					membank[0] = &rombanks[rom];
;;; 				}
;;; 				return;
;;; 		}
;;; 	}
;;; 
;;; 	//+3 uPD765A Disk Controller Status Register (Read)
;;; 	if ((p&0xF002) == 0x2000)

        cmp       ebx, 8192                                     ;1029.2
        je        $B13$13       ; Prob 16%                      ;1029.2
                                ; LOE eax ecx ebx ebp esi edi
$B13$6:                         ; Preds $B13$14 $B13$13 $B13$5
$LN266:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				return;
;;; 		}
;;; 	}
;;; 
;;; 	//FDC Data Port (Read/Write)
;;; 	if ((p&0xF002) == 0x3000)

        cmp       ebx, 12288                                    ;1040.2
        je        $B13$10       ; Prob 16%                      ;1040.2
                                ; LOE eax ecx ebp esi edi
$B13$7:                         ; Preds $B13$11 $B13$10 $B13$6
$LN267:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				return;
;;; 		}
;;; 	}
;;; 
;;; 	//ULA port xxxx-xxxx-xxxx-xxx0
;;; 	if ((p&0x0001)==0)

        test      al, 1                                         ;1051.9
$LN268:
        jne       $B13$9        ; Prob 40%                      ;1051.2
                                ; LOE ecx ebp esi edi
$B13$8:                         ; Preds $B13$7
$LN269:

;;; 	{
;;; 		border = d&0x7;

        movzx     eax, BYTE PTR [esp+12]                        ;1053.14
$LN270:

;;; 		ear = (unsigned char)!!(d&0x10);

        movzx     edx, BYTE PTR [esp+12]                        ;1054.29
$LN271:
        and       eax, 7                                        ;1053.14
$LN272:
        mov       BYTE PTR [ecx+8], al                          ;1053.3
$LN273:
        and       edx, 16                                       ;1054.29
$LN274:
        xor       ebx, ebx                                      ;1054.3
$LN275:

;;; 		mic = (unsigned char)!!(d&0x8);

        movzx     eax, BYTE PTR [esp+12]                        ;1055.29
$LN276:
        test      edx, edx                                      ;1054.3
        setne     bl                                            ;1054.3
$LN277:
        and       eax, 8                                        ;1055.29
$LN278:
        mov       BYTE PTR [ecx+10], bl                         ;1054.3
$LN279:
        xor       edx, edx                                      ;1055.3
        test      eax, eax                                      ;1055.3
        setne     dl                                            ;1055.3
        mov       BYTE PTR [ecx+9], dl                          ;1055.3
                                ; LOE ebp esi edi
$B13$9:                         ; Preds $B13$8 $B13$7

;;; 	}
;;; }

$LN280:
        pop       ebx                                           ;1057.1
        ret       8                                             ;1057.1
                                ; LOE
$B13$10:                        ; Preds $B13$6                  ; Infreq
$LN281:
        mov       edx, DWORD PTR [ecx+4]                        ;1042.11
$LN282:
        cmp       edx, 4                                        ;1042.3
        jl        $B13$7        ; Prob 50%                      ;1042.3
                                ; LOE eax edx ecx ebp esi edi
$B13$11:                        ; Preds $B13$10                 ; Infreq
        cmp       edx, 5                                        ;1042.3
        jg        $B13$7        ; Prob 72%                      ;1042.3
                                ; LOE eax ecx ebp esi edi
$B13$12:                        ; Preds $B13$11                 ; Infreq
$LN283:
        pop       ebx                                           ;1046.5
        ret       8                                             ;1046.5
                                ; LOE
$B13$13:                        ; Preds $B13$5                  ; Infreq
$LN284:
        mov       edx, DWORD PTR [ecx+4]                        ;1031.11
$LN285:
        cmp       edx, 4                                        ;1031.3
        jl        $B13$6        ; Prob 50%                      ;1031.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B13$14:                        ; Preds $B13$13                 ; Infreq
        cmp       edx, 5                                        ;1031.3
        jg        $B13$6        ; Prob 72%                      ;1031.3
                                ; LOE eax ecx ebx ebp esi edi
$B13$15:                        ; Preds $B13$14                 ; Infreq
$LN286:
        pop       ebx                                           ;1035.5
        ret       8                                             ;1035.5
                                ; LOE
$B13$16:                        ; Preds $B13$4                  ; Infreq
$LN287:
        mov       edx, DWORD PTR [ecx+4]                        ;975.11
$LN288:
        cmp       edx, 4                                        ;975.3
        jl        $B13$5        ; Prob 50%                      ;975.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B13$17:                        ; Preds $B13$16                 ; Infreq
        cmp       edx, 5                                        ;975.3
        jg        $B13$5        ; Prob 50%                      ;975.3
                                ; LOE eax ecx ebx ebp esi edi
$B13$18:                        ; Preds $B13$17                 ; Infreq
$LN289:
        movzx     edx, BYTE PTR [ecx+220]                       ;979.9
$LN290:
        test      dl, 32                                        ;979.21
$LN291:
        jne       $B13$5        ; Prob 40%                      ;979.5
                                ; LOE eax edx ecx ebx ebp esi edi
$B13$19:                        ; Preds $B13$18                 ; Infreq
$LN292:
        movzx     eax, BYTE PTR [esp+12]                        ;981.5
$LN293:
        movzx     ebx, BYTE PTR [esp+12]                        ;982.11
$LN294:
        mov       BYTE PTR [ecx+221], al                        ;981.5
$LN295:
        test      bl, 1                                         ;982.11
$LN296:
        je        $B13$27       ; Prob 60%                      ;982.5
                                ; LOE edx ecx ebp esi edi
$B13$20:                        ; Preds $B13$19                 ; Infreq
$LN297:
        movzx     eax, BYTE PTR [esp+12]                        ;985.18
        sar       eax, 1                                        ;985.18
$LN298:
        and       eax, 3                                        ;985.21
$LN299:
        je        $B13$35       ; Prob 20%                      ;985.6
                                ; LOE eax ecx ebp esi edi
$B13$21:                        ; Preds $B13$20                 ; Infreq
        cmp       eax, 1                                        ;985.6
        je        $B13$26       ; Prob 25%                      ;985.6
                                ; LOE eax ecx ebp esi edi
$B13$22:                        ; Preds $B13$21                 ; Infreq
        cmp       eax, 2                                        ;985.6
        jne       $B13$24       ; Prob 67%                      ;985.6
                                ; LOE eax ecx ebp esi edi
$B13$23:                        ; Preds $B13$22                 ; Infreq
$LN300:
        lea       eax, DWORD PTR [ecx+88]                       ;1000.8
        mov       DWORD PTR [ecx+24], eax                       ;1000.8
$LN301:
        lea       edx, DWORD PTR [ecx+100]                      ;1001.8
        mov       DWORD PTR [ecx+28], edx                       ;1001.8
$LN302:
        lea       ebx, DWORD PTR [ecx+112]                      ;1002.8
        mov       DWORD PTR [ecx+32], ebx                       ;1002.8
$LN303:
        lea       eax, DWORD PTR [ecx+76]                       ;1003.8
        mov       DWORD PTR [ecx+36], eax                       ;1003.8
        pop       ebx                                           ;1003.8
        ret       8                                             ;1003.8
                                ; LOE ebp esi edi
$B13$24:                        ; Preds $B13$22                 ; Infreq
$LN304:
        cmp       eax, 3                                        ;985.6
        jne       $B13$34       ; Prob 50%                      ;985.6
                                ; LOE ecx ebp esi edi
$B13$25:                        ; Preds $B13$24                 ; Infreq
$LN305:
        lea       eax, DWORD PTR [ecx+88]                       ;1006.8
        mov       DWORD PTR [ecx+24], eax                       ;1006.8
$LN306:
        lea       edx, DWORD PTR [ecx+124]                      ;1007.8
        mov       DWORD PTR [ecx+28], edx                       ;1007.8
$LN307:
        lea       ebx, DWORD PTR [ecx+112]                      ;1008.8
        mov       DWORD PTR [ecx+32], ebx                       ;1008.8
$LN308:
        lea       eax, DWORD PTR [ecx+76]                       ;1009.8
        mov       DWORD PTR [ecx+36], eax                       ;1009.8
        pop       ebx                                           ;1009.8
        ret       8                                             ;1009.8
                                ; LOE ebp esi edi
$B13$26:                        ; Preds $B13$21                 ; Infreq
$LN309:
        lea       eax, DWORD PTR [ecx+88]                       ;994.8
        mov       DWORD PTR [ecx+24], eax                       ;994.8
$LN310:
        lea       edx, DWORD PTR [ecx+100]                      ;995.8
        mov       DWORD PTR [ecx+28], edx                       ;995.8
$LN311:
        lea       ebx, DWORD PTR [ecx+112]                      ;996.8
        mov       DWORD PTR [ecx+32], ebx                       ;996.8
$LN312:
        lea       eax, DWORD PTR [ecx+124]                      ;997.8
        mov       DWORD PTR [ecx+36], eax                       ;997.8
        pop       ebx                                           ;997.8
        ret       8                                             ;997.8
                                ; LOE ebp esi edi
$B13$27:                        ; Preds $B13$19                 ; Infreq
$LN313:
        mov       eax, edx                                      ;1016.39
        and       eax, 7                                        ;1016.39
        add       eax, eax                                      ;1016.39
        add       eax, eax                                      ;1016.39
        lea       ebx, DWORD PTR [eax+eax]                      ;1016.39
        add       ebx, eax                                      ;1016.39
$LN314:
        lea       eax, DWORD PTR [ecx+ebx+40]                   ;1016.6
        mov       DWORD PTR [ecx+36], eax                       ;1016.6
$LN315:
        test      dl, 8                                         ;1017.35
$LN316:
        je        $B13$29       ; Prob 60%                      ;1017.6
                                ; LOE edx ecx ebp esi edi
$B13$28:                        ; Preds $B13$27                 ; Infreq
        mov       DWORD PTR [ecx+16], 1                         ;1017.6
        jmp       $B13$30       ; Prob 100%                     ;1017.6
                                ; LOE edx ecx ebp esi edi
$B13$29:                        ; Preds $B13$27                 ; Infreq
        mov       DWORD PTR [ecx+16], 0                         ;1017.6
                                ; LOE edx ecx ebp esi edi
$B13$30:                        ; Preds $B13$28 $B13$29         ; Infreq
$LN317:
        test      dl, 16                                        ;1019.25
$LN318:
        je        $B13$32       ; Prob 60%                      ;1019.6
                                ; LOE ecx ebp esi edi
$B13$31:                        ; Preds $B13$30                 ; Infreq
        mov       ebx, 1                                        ;1019.6
        jmp       $B13$33       ; Prob 100%                     ;1019.6
                                ; LOE ecx ebx ebp esi edi
$B13$32:                        ; Preds $B13$30                 ; Infreq
        xor       ebx, ebx                                      ;1019.6
                                ; LOE ecx ebx ebp esi edi
$B13$33:                        ; Preds $B13$31 $B13$32         ; Infreq
$LN319:
        movzx     edx, BYTE PTR [esp+12]                        ;1020.21
        and       edx, 4                                        ;1020.21
$LN320:
        xor       eax, eax                                      ;1020.6
        test      edx, edx                                      ;1020.6
        setne     al                                            ;1020.6
$LN321:
        add       eax, eax                                      ;1020.21
$LN322:
        add       eax, ebx                                      ;1020.6
$LN323:
        add       eax, eax                                      ;1022.6
        add       eax, eax                                      ;1022.6
        lea       ebx, DWORD PTR [eax+eax]                      ;1022.6
        add       ebx, eax                                      ;1022.6
        lea       eax, DWORD PTR [ecx+ebx+136]                  ;1022.6
        mov       DWORD PTR [ecx+24], eax                       ;1022.6
                                ; LOE ebp esi edi
$B13$34:                        ; Preds $B13$24 $B13$33         ; Infreq
$LN324:
        pop       ebx                                           ;1024.5
        ret       8                                             ;1024.5
                                ; LOE
$B13$35:                        ; Preds $B13$20                 ; Infreq
$LN325:
        lea       eax, DWORD PTR [ecx+40]                       ;988.8
        mov       DWORD PTR [ecx+24], eax                       ;988.8
$LN326:
        lea       edx, DWORD PTR [ecx+52]                       ;989.8
        mov       DWORD PTR [ecx+28], edx                       ;989.8
$LN327:
        lea       ebx, DWORD PTR [ecx+64]                       ;990.8
        mov       DWORD PTR [ecx+32], ebx                       ;990.8
$LN328:
        lea       eax, DWORD PTR [ecx+76]                       ;991.8
        mov       DWORD PTR [ecx+36], eax                       ;991.8
        pop       ebx                                           ;991.8
        ret       8                                             ;991.8
                                ; LOE ebp esi edi
$B13$36:                        ; Preds $B13$3                  ; Infreq
$LN329:
        mov       edx, DWORD PTR [ecx+4]                        ;940.11
$LN330:
        cmp       edx, 2                                        ;940.3
        jl        $B13$4        ; Prob 67%                      ;940.3
                                ; LOE eax edx ecx ebp esi edi
$B13$37:                        ; Preds $B13$36                 ; Infreq
        cmp       edx, 3                                        ;940.3
        jg        $B13$43       ; Prob 50%                      ;940.3
                                ; LOE eax edx ecx ebp esi edi
$B13$38:                        ; Preds $B13$37                 ; Infreq
$LN331:
        movzx     edx, BYTE PTR [ecx+220]                       ;944.9
$LN332:
        test      dl, 32                                        ;944.21
$LN333:
        jne       $B13$4        ; Prob 40%                      ;944.5
                                ; LOE eax ecx ebp esi edi
$B13$39:                        ; Preds $B13$38                 ; Infreq
$LN334:
        movzx     eax, BYTE PTR [esp+12]                        ;946.30
        and       eax, 7                                        ;946.30
        add       eax, eax                                      ;946.30
        add       eax, eax                                      ;946.30
        lea       edx, DWORD PTR [eax+eax]                      ;946.30
        add       edx, eax                                      ;946.30
$LN335:
        movzx     eax, BYTE PTR [esp+12]                        ;947.26
$LN336:
        lea       ebx, DWORD PTR [ecx+edx+40]                   ;946.5
        mov       DWORD PTR [ecx+36], ebx                       ;946.5
$LN337:
        test      al, 8                                         ;947.26
$LN338:
        je        $B13$41       ; Prob 60%                      ;947.5
                                ; LOE ecx ebp esi edi
$B13$40:                        ; Preds $B13$39                 ; Infreq
        mov       DWORD PTR [ecx+16], 1                         ;947.5
        jmp       $B13$42       ; Prob 100%                     ;947.5
                                ; LOE ecx ebp esi edi
$B13$41:                        ; Preds $B13$39                 ; Infreq
        mov       DWORD PTR [ecx+16], 0                         ;947.5
                                ; LOE ecx ebp esi edi
$B13$42:                        ; Preds $B13$40 $B13$41         ; Infreq
$LN339:
        movzx     eax, BYTE PTR [esp+12]                        ;949.33
        and       eax, 16                                       ;949.33
$LN340:
        xor       edx, edx                                      ;949.5
        test      eax, eax                                      ;949.5
        setne     dl                                            ;949.5
$LN341:
        add       edx, edx                                      ;949.33
        add       edx, edx                                      ;949.33
        lea       ebx, DWORD PTR [edx+edx]                      ;949.33
        add       ebx, edx                                      ;949.33
$LN342:
        lea       eax, DWORD PTR [ecx+ebx+136]                  ;949.5
        mov       DWORD PTR [ecx+24], eax                       ;949.5
$LN343:
        movzx     eax, BYTE PTR [esp+12]                        ;950.5
        mov       BYTE PTR [ecx+220], al                        ;950.5
$LN344:
        pop       ebx                                           ;951.5
        ret       8                                             ;951.5
                                ; LOE
$B13$43:                        ; Preds $B13$37                 ; Infreq
$LN345:
        cmp       edx, 4                                        ;940.3
        jl        $B13$4        ; Prob 50%                      ;940.3
                                ; LOE eax edx ecx ebp esi edi
$B13$44:                        ; Preds $B13$43                 ; Infreq
        cmp       edx, 5                                        ;940.3
        jg        $B13$4        ; Prob 50%                      ;940.3
                                ; LOE eax ecx ebp esi edi
$B13$45:                        ; Preds $B13$44                 ; Infreq
$LN346:
        movzx     edx, BYTE PTR [ecx+220]                       ;955.9
$LN347:
        test      dl, 32                                        ;955.21
$LN348:
        jne       $B13$4        ; Prob 40%                      ;955.5
                                ; LOE eax ecx ebp esi edi
$B13$46:                        ; Preds $B13$45                 ; Infreq
$LN349:
        movzx     eax, BYTE PTR [esp+12]                        ;960.30
        and       eax, 7                                        ;960.30
        add       eax, eax                                      ;960.30
        add       eax, eax                                      ;960.30
        lea       edx, DWORD PTR [eax+eax]                      ;960.30
        add       edx, eax                                      ;960.30
$LN350:
        movzx     eax, BYTE PTR [esp+12]                        ;961.26
$LN351:
        lea       ebx, DWORD PTR [ecx+edx+40]                   ;960.5
        mov       DWORD PTR [ecx+36], ebx                       ;960.5
$LN352:
        test      al, 8                                         ;961.26
$LN353:
        je        $B13$48       ; Prob 60%                      ;961.5
                                ; LOE ecx ebp esi edi
$B13$47:                        ; Preds $B13$46                 ; Infreq
        mov       DWORD PTR [ecx+16], 1                         ;961.5
        jmp       $B13$49       ; Prob 100%                     ;961.5
                                ; LOE ecx ebp esi edi
$B13$48:                        ; Preds $B13$46                 ; Infreq
        mov       DWORD PTR [ecx+16], 0                         ;961.5
                                ; LOE ecx ebp esi edi
$B13$49:                        ; Preds $B13$47 $B13$48         ; Infreq
$LN354:
        movzx     eax, BYTE PTR [esp+12]                        ;963.16
        test      al, 16                                        ;963.16
$LN355:
        je        $B13$51       ; Prob 60%                      ;963.5
                                ; LOE ecx ebp esi edi
$B13$50:                        ; Preds $B13$49                 ; Infreq
        mov       eax, 1                                        ;963.5
        jmp       $B13$52       ; Prob 100%                     ;963.5
                                ; LOE eax ecx ebp esi edi
$B13$51:                        ; Preds $B13$49                 ; Infreq
        xor       eax, eax                                      ;963.5
                                ; LOE eax ecx ebp esi edi
$B13$52:                        ; Preds $B13$50 $B13$51         ; Infreq
$LN356:
        movzx     edx, BYTE PTR [ecx+221]                       ;964.18
$LN357:
        and       edx, 4                                        ;964.28
$LN358:
        xor       ebx, ebx                                      ;964.5
        test      edx, edx                                      ;964.5
        setne     bl                                            ;964.5
$LN359:
        add       ebx, ebx                                      ;964.28
$LN360:
        add       eax, ebx                                      ;964.5
$LN361:
        add       eax, eax                                      ;966.5
        add       eax, eax                                      ;966.5
        lea       edx, DWORD PTR [eax+eax]                      ;966.5
        add       edx, eax                                      ;966.5
        lea       eax, DWORD PTR [ecx+edx+136]                  ;966.5
        mov       DWORD PTR [ecx+24], eax                       ;966.5
$LN362:
        movzx     eax, BYTE PTR [esp+12]                        ;967.5
        mov       BYTE PTR [ecx+220], al                        ;967.5
$LN363:
        pop       ebx                                           ;969.5
        ret       8                                             ;969.5
                                ; LOE
$B13$53:                        ; Preds $B13$2                  ; Infreq
$LN364:
        mov       ebx, DWORD PTR [ecx+4]                        ;925.11
$LN365:
        cmp       ebx, 2                                        ;925.3
        jl        $B13$3        ; Prob 50%                      ;925.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B13$54:                        ; Preds $B13$53                 ; Infreq
        cmp       ebx, 5                                        ;925.3
        jg        $B13$3        ; Prob 78%                      ;925.3
                                ; LOE eax edx ecx ebp esi edi
$B13$55:                        ; Preds $B13$54                 ; Infreq
$LN366:
        movzx     eax, BYTE PTR [esp+12]                        ;907.1
        push      eax                                           ;907.1
$LN367:
        call      ?AY_data@@YAXE@Z                              ;931.5
                                ; LOE ebp esi edi
$B13$56:                        ; Preds $B13$55                 ; Infreq
$LN368:
        pop       ecx                                           ;934.5
        pop       ebx                                           ;934.5
        ret       8                                             ;934.5
                                ; LOE
$B13$57:                        ; Preds $B13$1                  ; Infreq
$LN369:
        mov       ebx, DWORD PTR [ecx+4]                        ;912.11
$LN370:
        cmp       ebx, 2                                        ;912.3
        jl        $B13$2        ; Prob 50%                      ;912.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B13$58:                        ; Preds $B13$57                 ; Infreq
        cmp       ebx, 5                                        ;912.3
        jg        $B13$2        ; Prob 78%                      ;912.3
                                ; LOE eax edx ecx ebp esi edi
$B13$59:                        ; Preds $B13$58                 ; Infreq
$LN371:
        movzx     eax, BYTE PTR [esp+12]                        ;907.1
        push      eax                                           ;907.1
$LN372:
        call      ?AY_reg@@YAXE@Z                               ;918.5
                                ; LOE ebp esi edi
$B13$60:                        ; Preds $B13$59                 ; Infreq
$LN373:
        pop       ecx                                           ;919.5
        pop       ebx                                           ;919.5
        ret       8                                             ;919.5
        ALIGN     4
                                ; LOE
; mark_end;
?out@MACHINE@@QAEXGE@Z ENDP
.LN?out@MACHINE@@QAEXGE@Z:
;?out@MACHINE@@QAEXGE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?out@MACHINE@@QAEXGE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_emulating@MACHINE@@QAEXH@Z
; -- Begin  ?set_emulating@MACHINE@@QAEXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_emulating@MACHINE@@QAEXH@Z

?set_emulating@MACHINE@@QAEXH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(emu_state): 4 + esp
$B14$1:                         ; Preds $B14$0

;;; {

$LN374:
$LN375:
        mov       eax, DWORD PTR [esp+4]                        ;1162.15
$LN376:

;;; 	emulating = emu_state;

        mov       DWORD PTR [ecx+264], eax                      ;1164.2

;;; }

$LN377:
        ret       4                                             ;1165.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_emulating@MACHINE@@QAEXH@Z ENDP
.LN?set_emulating@MACHINE@@QAEXH@Z:
;?set_emulating@MACHINE@@QAEXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_emulating@MACHINE@@QAEXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_fastscreen@MACHINE@@QAEXXZ
; -- Begin  ?toggle_fastscreen@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_fastscreen@MACHINE@@QAEXXZ

?toggle_fastscreen@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B15$1:                         ; Preds $B15$0

;;; {

$LN378:
$LN379:

;;; 	fast_screen ^= 1;

        movzx     eax, BYTE PTR [ecx+260]                       ;618.2
        xor       edx, edx                                      ;618.2
        cmp       eax, 1                                        ;618.2
        setne     dl                                            ;618.2
        mov       BYTE PTR [ecx+260], dl                        ;618.2

;;; }

$LN380:
        ret                                                     ;619.1
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_fastscreen@MACHINE@@QAEXXZ ENDP
.LN?toggle_fastscreen@MACHINE@@QAEXXZ:
;?toggle_fastscreen@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_fastscreen@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?machine_play_tape@MACHINE@@QAEX_N@Z
; -- Begin  ?machine_play_tape@MACHINE@@QAEX_N@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?machine_play_tape@MACHINE@@QAEX_N@Z

?machine_play_tape@MACHINE@@QAEX_N@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(motor): 4 + esp
$B16$1:                         ; Preds $B16$0

;;; {

$LN381:
$LN382:
        movzx     eax, BYTE PTR [esp+4]                         ;562.15
$LN383:

;;; 	tape_playing = motor;

        mov       BYTE PTR [ecx+244], al                        ;564.2
$LN384:

;;; 	if (motor)

        test      eax, eax                                      ;565.2
        je        $B16$4        ; Prob 5%                       ;565.2
                                ; LOE ecx ebx ebp esi edi
$B16$2:                         ; Preds $B16$1
$LN385:

;;; 		tape->start_tape();

        mov       ecx, DWORD PTR [ecx+580]                      ;566.9
        call      ?start_tape@TAPE@@QAEXXZ                      ;566.9
                                ; LOE ebx ebp esi edi
$B16$3:                         ; Preds $B16$2

;;; 	else
;;; 		tape->stop_tape();
;;; }

$LN386:
        ret       4                                             ;569.1
                                ; LOE
$B16$4:                         ; Preds $B16$1                  ; Infreq
$LN387:
        mov       ecx, DWORD PTR [ecx+580]                      ;568.9
        call      ?stop_tape@TAPE@@QAEXXZ                       ;568.9
        ret       4                                             ;568.9
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?machine_play_tape@MACHINE@@QAEX_N@Z ENDP
.LN?machine_play_tape@MACHINE@@QAEX_N@Z:
;?machine_play_tape@MACHINE@@QAEX_N@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?machine_play_tape@MACHINE@@QAEX_N@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?machine_page_rom@MACHINE@@QAEXXZ
; -- Begin  ?machine_page_rom@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?machine_page_rom@MACHINE@@QAEXXZ

?machine_page_rom@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B17$1:                         ; Preds $B17$0

;;; {

$LN388:
        push      ebp                                           ;587.1
        mov       ebp, ecx                                      ;587.1
$LN389:

;;; 	int n_roms;
;;; 	int curr_rom;
;;; 
;;; 	switch (machine_id)

        mov       eax, DWORD PTR [ebp+4]                        ;591.10
$LN390:
        cmp       eax, 2                                        ;591.2
        jl        $B17$7        ; Prob 67%                      ;591.2
                                ; LOE eax ebx ebp esi edi
$B17$2:                         ; Preds $B17$1
        cmp       eax, 3                                        ;591.2
        jg        $B17$4        ; Prob 50%                      ;591.2
                                ; LOE eax ebx ebp esi edi
$B17$3:                         ; Preds $B17$2
$LN391:

;;; 	{
;;; 		case SPEC_128K:
;;; 		case SPEC_PLUS2:
;;; 			n_roms = 2;

        mov       ecx, 2                                        ;595.4
        jmp       $B17$8        ; Prob 100%                     ;595.4
                                ; LOE ecx ebx ebp esi edi
$B17$4:                         ; Preds $B17$2
$LN392:
        cmp       eax, 4                                        ;591.2
        jl        $B17$7        ; Prob 50%                      ;591.2
                                ; LOE eax ebx ebp esi edi
$B17$5:                         ; Preds $B17$4
        cmp       eax, 5                                        ;591.2
        jg        $B17$7        ; Prob 50%                      ;591.2
                                ; LOE ebx ebp esi edi
$B17$6:                         ; Preds $B17$5
$LN393:

;;; 			break;
;;; 		case SPEC_PLUS2A:
;;; 		case SPEC_PLUS3:
;;; 			n_roms = 4;

        mov       ecx, 4                                        ;599.4
        jmp       $B17$8        ; Prob 100%                     ;599.4
                                ; LOE ecx ebx ebp esi edi
$B17$7:                         ; Preds $B17$1 $B17$4 $B17$5
$LN394:

;;; 			break;
;;; 		default:
;;; 			n_roms = 1;

        mov       ecx, 1                                        ;602.4
                                ; LOE ecx ebx ebp esi edi
$B17$8:                         ; Preds $B17$3 $B17$6 $B17$7
$LN395:

;;; 	}
;;; 
;;; 	curr_rom = membank[0]->bank_no;

        mov       eax, DWORD PTR [ebp+24]                       ;605.13
        mov       eax, DWORD PTR [eax]                          ;605.13
$LN396:

;;; 	curr_rom++;

        add       eax, 1                                        ;606.2
$LN397:

;;; 	curr_rom %= n_roms;

        cdq                                                     ;607.2
        idiv      ecx                                           ;607.2
$LN398:

;;; 	membank[0] = &rombanks[curr_rom];

        add       edx, edx                                      ;608.2
        add       edx, edx                                      ;608.2
        lea       eax, DWORD PTR [edx+edx]                      ;608.2
        add       eax, edx                                      ;608.2
        lea       eax, DWORD PTR [ebp+eax+136]                  ;608.2
        mov       DWORD PTR [ebp+24], eax                       ;608.2
$LN399:

;;; 
;;; 	disassemble_plain();

        call      ?disassemble_plain@@YAXXZ                     ;610.2
                                ; LOE ebx esi edi
$B17$9:                         ; Preds $B17$8

;;; }

$LN400:
        pop       ebp                                           ;611.1
        ret                                                     ;611.1
        ALIGN     4
                                ; LOE
; mark_end;
?machine_page_rom@MACHINE@@QAEXXZ ENDP
.LN?machine_page_rom@MACHINE@@QAEXXZ:
;?machine_page_rom@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?machine_page_rom@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z
; -- Begin  ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z

?set_tape@MACHINE@@QAEXPAVTAPE@@@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(tap): 4 + esp
$B18$1:                         ; Preds $B18$0

;;; {

$LN401:
$LN402:
        mov       eax, DWORD PTR [esp+4]                        ;546.15
$LN403:

;;; 	tape = tap;

        mov       DWORD PTR [ecx+580], eax                      ;548.2

;;; }

$LN404:
        ret       4                                             ;549.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_tape@MACHINE@@QAEXPAVTAPE@@@Z ENDP
.LN?set_tape@MACHINE@@QAEXPAVTAPE@@@Z:
;?set_tape@MACHINE@@QAEXPAVTAPE@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_tape@MACHINE@@QAEXPAVTAPE@@@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?eject_tape@MACHINE@@QAEXXZ
; -- Begin  ?eject_tape@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?eject_tape@MACHINE@@QAEXXZ

?eject_tape@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B19$1:                         ; Preds $B19$0

;;; {

$LN405:
$LN406:

;;; 	if (tape) delete tape;

        mov       ecx, DWORD PTR [ecx+580]                      ;556.6
$LN407:
        test      ecx, ecx                                      ;556.2
        je        $B19$4        ; Prob 12%                      ;556.2
                                ; LOE ecx ebx ebp esi edi
$B19$2:                         ; Preds $B19$1
$LN408:
        je        $B19$4        ; Prob 33%                      ;556.19
                                ; LOE ecx ebx ebp esi edi
$B19$3:                         ; Preds $B19$2
$LN409:
        push      1                                             ;556.12
        call      ??_ETAPE@@QAEPAXI@Z                           ;556.12
                                ; LOE ebx ebp esi edi
$B19$4:                         ; Preds $B19$3 $B19$2 $B19$1

;;; }

$LN410:
        ret                                                     ;557.1
        ALIGN     4
                                ; LOE
; mark_end;
?eject_tape@MACHINE@@QAEXXZ ENDP
.LN?eject_tape@MACHINE@@QAEXXZ:
;?eject_tape@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?eject_tape@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?update_screen@MACHINE@@QAEXXZ
; -- Begin  ?update_screen@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?update_screen@MACHINE@@QAEXXZ

?update_screen@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B20$1:                         ; Preds $B20$0

;;; {

$LN411:
        push      esi                                           ;527.1
        mov       esi, ecx                                      ;527.1
$LN412:

;;; 	screen->dirty_whole_screen();

        mov       ecx, DWORD PTR [esi+248]                      ;528.10
        call      ?dirty_whole_screen@ZXSCREEN@@QAEXXZ          ;528.10
                                ; LOE ebx ebp esi edi
$B20$2:                         ; Preds $B20$1
$LN413:

;;; 
;;; 	if (machine_id >= SPEC_128K)

        mov       eax, DWORD PTR [esi+4]                        ;530.6
$LN414:
        cmp       eax, 2                                        ;530.2
        jl        $B20$6        ; Prob 22%                      ;530.2
                                ; LOE ebx ebp esi edi
$B20$3:                         ; Preds $B20$2
$LN415:

;;; 	{
;;; 		if (shadow_screen)

        mov       edx, DWORD PTR [esi+16]                       ;532.7
$LN416:

;;; 			screen->convert_screen(first_scanline, scanlines, rambanks[7].memory, (cycle>>13)&1, borders);

        lea       eax, DWORD PTR [esi+268]                      ;533.89
$LN417:
        test      edx, edx                                      ;532.3
        je        $B20$5        ; Prob 50%                      ;532.3
                                ; LOE eax ebx ebp esi edi
$B20$4:                         ; Preds $B20$3
$LN418:
        push      eax                                           ;533.89
$LN419:
        mov       edx, DWORD PTR [esi+12]                       ;533.75
$LN420:
        mov       ecx, DWORD PTR [esi+248]                      ;533.12
$LN421:
        shr       edx, 13                                       ;533.82
$LN422:
        and       edx, 1                                        ;533.86
$LN423:
        push      edx                                           ;533.89
        push      DWORD PTR [esi+132]                           ;533.89
        push      DWORD PTR [esi+212]                           ;533.89
        push      DWORD PTR [esi+196]                           ;533.89
$LN424:
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;533.12
        pop       esi                                           ;533.12
        ret                                                     ;533.12
                                ; LOE ebx ebp edi
$B20$5:                         ; Preds $B20$3
$LN425:
        push      eax                                           ;533.89
$LN426:

;;; 		else
;;; 			screen->convert_screen(first_scanline, scanlines, rambanks[5].memory, (cycle>>13)&1, borders);

        mov       edx, DWORD PTR [esi+12]                       ;535.75
$LN427:
        mov       ecx, DWORD PTR [esi+248]                      ;535.12
$LN428:
        shr       edx, 13                                       ;535.82
$LN429:
        and       edx, 1                                        ;535.86
$LN430:
        push      edx                                           ;533.89
        push      DWORD PTR [esi+108]                           ;533.89
        push      DWORD PTR [esi+212]                           ;533.89
        push      DWORD PTR [esi+196]                           ;533.89
$LN431:
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;535.12
        pop       esi                                           ;535.12
        ret                                                     ;535.12
                                ; LOE ebx ebp edi
$B20$6:                         ; Preds $B20$2
$LN432:

;;; 	}
;;; 	else
;;; 	{
;;; 		screen->convert_screen(first_scanline, scanlines, membank[1]->memory, (cycle>>13)&1, borders);

        mov       ecx, DWORD PTR [esi+28]                       ;539.53
$LN433:
        mov       edx, DWORD PTR [esi+12]                       ;539.74
$LN434:
        lea       eax, DWORD PTR [esi+268]                      ;539.88
        push      eax                                           ;539.88
$LN435:
        shr       edx, 13                                       ;539.81
$LN436:
        and       edx, 1                                        ;539.85
$LN437:
        push      edx                                           ;539.88
        push      DWORD PTR [ecx+8]                             ;539.88
$LN438:
        mov       ecx, DWORD PTR [esi+248]                      ;539.11
$LN439:
        push      DWORD PTR [esi+212]                           ;539.88
        push      DWORD PTR [esi+196]                           ;539.88
$LN440:
        call      ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z       ;539.11
                                ; LOE ebx ebp edi
$B20$7:                         ; Preds $B20$6

;;; 	}
;;; }

$LN441:
        pop       esi                                           ;541.1
        ret                                                     ;541.1
        ALIGN     4
                                ; LOE
; mark_end;
?update_screen@MACHINE@@QAEXXZ ENDP
.LN?update_screen@MACHINE@@QAEXXZ:
;?update_screen@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?update_screen@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_ram@MACHINE@@QAEXGPAEI@Z
; -- Begin  ?set_ram@MACHINE@@QAEXGPAEI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_ram@MACHINE@@QAEXGPAEI@Z

?set_ram@MACHINE@@QAEXGPAEI@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(dest): 20 + esp
; parameter 3(src): 24 + esp
; parameter 4(length): 28 + esp
$B21$1:                         ; Preds $B21$0

;;; {

$LN442:
        push      esi                                           ;636.1
        push      ebx                                           ;636.1
        sub       esp, 8                                        ;636.1
        mov       esi, ecx                                      ;636.1
$LN443:
        movzx     ebx, WORD PTR [esp+20]                        ;635.15
        mov       ecx, DWORD PTR [esp+24]                       ;635.15
        mov       eax, DWORD PTR [esp+28]                       ;635.15
$LN444:

;;; 	while (length--)

        lea       edx, DWORD PTR [eax-1]                        ;637.9
$LN445:
        test      eax, eax                                      ;637.2
        je        $B21$5        ; Prob 2%                       ;637.2
                                ; LOE edx ecx ebx ebp esi edi
$B21$2:                         ; Preds $B21$1
        mov       DWORD PTR [esp+4], edi                        ;
        mov       DWORD PTR [esp], ebp                          ;
        
                                ; LOE edx ecx ebx esi
$B21$3:                         ; Preds $B21$3 $B21$2
$LN446:

;;; 		poke_fast(dest++, *src++);

        movzx     eax, BYTE PTR [ecx]                           ;638.22
$LN447:
        movzx     ebp, bx                                       ;638.3
        mov       edi, ebp                                      ;638.3
        sar       edi, 14                                       ;638.3
        mov       edi, DWORD PTR [esi+edi*4+24]                 ;638.3
        mov       edi, DWORD PTR [edi+8]                        ;638.3
        and       ebp, 16383                                    ;638.3
        mov       BYTE PTR [ebp+edi], al                        ;638.3
$LN448:
        add       edx, -1                                       ;637.9
$LN449:
        add       ebx, 1                                        ;638.13
$LN450:
        add       ecx, 1                                        ;638.22
$LN451:
        cmp       edx, -1                                       ;637.2
        jne       $B21$3        ; Prob 90%                      ;637.2
                                ; LOE edx ecx ebx esi
$B21$4:                         ; Preds $B21$3
        mov       edi, DWORD PTR [esp+4]                        ;
        mov       ebp, DWORD PTR [esp]                          ;
                                ; LOE ebp edi
$B21$5:                         ; Preds $B21$4 $B21$1

;;; }

$LN452:
        add       esp, 8                                        ;639.1
        pop       ebx                                           ;639.1
        pop       esi                                           ;639.1
        ret       12                                            ;639.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_ram@MACHINE@@QAEXGPAEI@Z ENDP
.LN?set_ram@MACHINE@@QAEXGPAEI@Z:
;?set_ram@MACHINE@@QAEXGPAEI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_ram@MACHINE@@QAEXGPAEI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?page_ram@MACHINE@@QAEXH@Z
; -- Begin  ?page_ram@MACHINE@@QAEXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?page_ram@MACHINE@@QAEXH@Z

?page_ram@MACHINE@@QAEXH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(bank): 4 + esp
$B22$1:                         ; Preds $B22$0

;;; {

$LN453:
$LN454:
        mov       eax, DWORD PTR [esp+4]                        ;46.15
$LN455:

;;; 	membank[3] = &rambanks[bank];

        lea       edx, DWORD PTR [eax+eax]                      ;48.2
        add       edx, edx                                      ;48.2
        lea       eax, DWORD PTR [edx+edx]                      ;48.2
        add       eax, edx                                      ;48.2
        lea       eax, DWORD PTR [ecx+eax+40]                   ;48.2
        mov       DWORD PTR [ecx+36], eax                       ;48.2

;;; }

$LN456:
        ret       4                                             ;49.1
        ALIGN     4
                                ; LOE
; mark_end;
?page_ram@MACHINE@@QAEXH@Z ENDP
.LN?page_ram@MACHINE@@QAEXH@Z:
;?page_ram@MACHINE@@QAEXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?page_ram@MACHINE@@QAEXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?poke_fast@MACHINE@@QAEXGE@Z
; -- Begin  ?poke_fast@MACHINE@@QAEXGE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?poke_fast@MACHINE@@QAEXGE@Z

?poke_fast@MACHINE@@QAEXGE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 4 + esp
; parameter 3(b): 8 + esp
$B23$1:                         ; Preds $B23$0

;;; {

$LN457:
$LN458:
        movzx     eax, WORD PTR [esp+4]                         ;79.15
$LN459:

;;; 	membank[a>>14]->memory[a&0x3fff]=b;

        mov       edx, eax                                      ;81.13
        sar       edx, 14                                       ;81.13
$LN460:
        mov       edx, DWORD PTR [ecx+edx*4+24]                 ;81.2
        mov       ecx, DWORD PTR [edx+8]                        ;81.2
        movzx     edx, BYTE PTR [esp+8]                         ;81.2
$LN461:
        and       eax, 16383                                    ;81.27
$LN462:
        mov       BYTE PTR [eax+ecx], dl                        ;81.2

;;; }

$LN463:
        ret       8                                             ;82.1
        ALIGN     4
                                ; LOE
; mark_end;
?poke_fast@MACHINE@@QAEXGE@Z ENDP
.LN?poke_fast@MACHINE@@QAEXGE@Z:
;?poke_fast@MACHINE@@QAEXGE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?poke_fast@MACHINE@@QAEXGE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peek@MACHINE@@QAEEG@Z
; -- Begin  ?peek@MACHINE@@QAEEG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peek@MACHINE@@QAEEG@Z

?peek@MACHINE@@QAEEG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 12 + esp
$B24$1:                         ; Preds $B24$0

;;; {

$LN464:
        push      esi                                           ;176.1
        push      ebp                                           ;176.1
        mov       esi, ecx                                      ;176.1
$LN465:
        movzx     ebp, WORD PTR [esp+12]                        ;175.24
$LN466:

;;; 	int bank;
;;; 
;;; 	mark_type(a, MK_DATA_RD);

        push      2                                             ;179.15
        push      ebp                                           ;179.15
$LN467:
        call      ?mark_type@@YAXGH@Z                           ;179.2
                                ; LOE ebx ebp esi edi
$B24$2:                         ; Preds $B24$1
$LN468:

;;; 
;;; 	bank = a>>14;

        mov       edx, ebp                                      ;181.12
        sar       edx, 14                                       ;181.12
$LN469:

;;; 	contend(bank);
;;; 	
;;; 	return membank[bank]->memory[a&0x3fff];

        mov       ecx, DWORD PTR [esi+edx*4+24]                 ;184.9
        mov       eax, DWORD PTR [ecx+8]                        ;184.9
$LN470:
        and       ebp, 16383                                    ;184.33
$LN471:
        movzx     eax, BYTE PTR [eax+ebp]                       ;184.9
        add       esp, 8                                        ;184.9
        pop       ebp                                           ;184.9
        pop       esi                                           ;184.9
        ret       4                                             ;184.9
        ALIGN     4
                                ; LOE
; mark_end;
?peek@MACHINE@@QAEEG@Z ENDP
.LN?peek@MACHINE@@QAEEG@Z:
;?peek@MACHINE@@QAEEG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peek@MACHINE@@QAEEG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peek_fast@MACHINE@@QAEEG@Z
; -- Begin  ?peek_fast@MACHINE@@QAEEG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peek_fast@MACHINE@@QAEEG@Z

?peek_fast@MACHINE@@QAEEG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 4 + esp
$B25$1:                         ; Preds $B25$0

;;; {

$LN472:
$LN473:
        movzx     edx, WORD PTR [esp+4]                         ;120.24
$LN474:

;;; 	return membank[a>>14]->memory[a&0x3fff];

        mov       eax, edx                                      ;122.20
        sar       eax, 14                                       ;122.20
$LN475:
        mov       eax, DWORD PTR [ecx+eax*4+24]                 ;122.9
        mov       eax, DWORD PTR [eax+8]                        ;122.9
$LN476:
        and       edx, 16383                                    ;122.34
$LN477:
        movzx     eax, BYTE PTR [edx+eax]                       ;122.9
        ret       4                                             ;122.9
        ALIGN     4
                                ; LOE
; mark_end;
?peek_fast@MACHINE@@QAEEG@Z ENDP
.LN?peek_fast@MACHINE@@QAEEG@Z:
;?peek_fast@MACHINE@@QAEEG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peek_fast@MACHINE@@QAEEG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peek_fastw@MACHINE@@QAEGG@Z
; -- Begin  ?peek_fastw@MACHINE@@QAEGG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peek_fastw@MACHINE@@QAEGG@Z

?peek_fastw@MACHINE@@QAEGG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 8 + esp
$B26$1:                         ; Preds $B26$0

;;; {

$LN478:
        push      edi                                           ;130.1
$LN479:
        movzx     edi, WORD PTR [esp+8]                         ;129.25
$LN480:

;;; 	return membank[a>>14]->memory[a&0x3fff] + 256*membank[(a+1)>>14]->memory[(a+1)&0x3fff];

        lea       eax, DWORD PTR [edi+1]                        ;131.59
$LN481:
        mov       edx, edi                                      ;131.20
        sar       edx, 14                                       ;131.20
$LN482:
        mov       edx, DWORD PTR [ecx+edx*4+24]                 ;131.9
        mov       edx, DWORD PTR [edx+8]                        ;131.9
$LN483:
        and       edi, 16383                                    ;131.34
$LN484:
        movzx     edi, BYTE PTR [edi+edx]                       ;131.9
$LN485:
        mov       edx, eax                                      ;131.63
        sar       edx, 14                                       ;131.63
$LN486:
        mov       edx, DWORD PTR [ecx+edx*4+24]                 ;131.48
        mov       edx, DWORD PTR [edx+8]                        ;131.48
$LN487:
        and       eax, 16383                                    ;131.81
$LN488:
        movzx     eax, BYTE PTR [eax+edx]                       ;131.48
        shl       eax, 8                                        ;131.48
        add       edi, eax                                      ;131.48
        movzx     eax, di                                       ;131.48
        pop       edi                                           ;131.48
        ret       4                                             ;131.48
        ALIGN     4
                                ; LOE
; mark_end;
?peek_fastw@MACHINE@@QAEGG@Z ENDP
.LN?peek_fastw@MACHINE@@QAEGG@Z:
;?peek_fastw@MACHINE@@QAEGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peek_fastw@MACHINE@@QAEGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peeka@MACHINE@@QAEPAEG@Z
; -- Begin  ?peeka@MACHINE@@QAEPAEG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peeka@MACHINE@@QAEPAEG@Z

?peeka@MACHINE@@QAEPAEG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 12 + esp
$B27$1:                         ; Preds $B27$0

;;; {

$LN489:
        push      edi                                           ;208.1
        push      ebx                                           ;208.1
        mov       ebx, ecx                                      ;208.1
$LN490:
        movzx     edi, WORD PTR [esp+12]                        ;207.25
$LN491:

;;; 	int bank;
;;; 
;;; 	mark_type(a, MK_DATA_RD);

        push      2                                             ;211.15
        push      edi                                           ;211.15
$LN492:
        call      ?mark_type@@YAXGH@Z                           ;211.2
                                ; LOE ebx ebp esi edi
$B27$7:                         ; Preds $B27$1
        add       esp, 8                                        ;211.2
                                ; LOE ebx ebp esi edi
$B27$2:                         ; Preds $B27$7
$LN493:

;;; 
;;; 	bank = a>>14;

        mov       eax, edi                                      ;213.12
        sar       eax, 14                                       ;213.12
$LN494:

;;; 	contend(bank);
;;; 
;;; 	//ensure we don't corrupt rom
;;; 	if (membank[bank]->flags & BF_READONLY)

        mov       eax, DWORD PTR [ebx+eax*4+24]                 ;217.6
        mov       edx, DWORD PTR [eax+4]                        ;217.6
$LN495:
        test      dl, 2                                         ;217.29
$LN496:
        je        $B27$4        ; Prob 50%                      ;217.2
                                ; LOE eax ebp esi edi
$B27$3:                         ; Preds $B27$2
$LN497:

;;; 	{
;;; 		rom = membank[bank]->memory[a&0x3fff];

        mov       edx, DWORD PTR [eax+8]                        ;219.9
$LN498:
        and       edi, 16383                                    ;219.33
$LN499:
        movzx     ecx, BYTE PTR [edx+edi]                       ;219.9
$LN500:

;;; 		return &rom;

        mov       eax, OFFSET FLAT: ?rom@@4EA                   ;220.10
$LN501:
        mov       BYTE PTR ?rom@@4EA, cl                        ;219.3
$LN502:
        pop       ebx                                           ;220.10
        pop       edi                                           ;220.10
        ret       4                                             ;220.10
                                ; LOE
$B27$4:                         ; Preds $B27$2
$LN503:

;;; 	}
;;; 
;;; 	return &membank[bank]->memory[a&0x3fff];

        and       edi, 16383                                    ;223.34
$LN504:
        add       edi, DWORD PTR [eax+8]                        ;223.10
        mov       eax, edi                                      ;223.10
        pop       ebx                                           ;223.10
        pop       edi                                           ;223.10
        ret       4                                             ;223.10
        ALIGN     4
                                ; LOE
; mark_end;
?peeka@MACHINE@@QAEPAEG@Z ENDP
.LN?peeka@MACHINE@@QAEPAEG@Z:
;?peeka@MACHINE@@QAEPAEG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peeka@MACHINE@@QAEPAEG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?in@MACHINE@@QAEEGPAE@Z
; -- Begin  ?in@MACHINE@@QAEEGPAE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?in@MACHINE@@QAEEGPAE@Z

?in@MACHINE@@QAEEGPAE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(p): 16 + esp
; parameter 3(d): 20 + esp
$B28$1:                         ; Preds $B28$0

;;; {

$LN505:
        push      esi                                           ;823.1
        push      ebp                                           ;823.1
        push      ebx                                           ;823.1
        mov       esi, ecx                                      ;823.1
$LN506:
        movzx     ebx, WORD PTR [esp+16]                        ;822.24
        mov       ebp, DWORD PTR [esp+20]                       ;822.24
$LN507:

;;; 	//other devices have priority over ULA
;;; 
;;; 	//AY register 11xx xxxx xxxx xx0x
;;; //	if ((p&0xC002) == 0xC000)
;;; //	{
;;; //		return;
;;; //	}
;;; 	//AY data 10xx xxxx xxxx xx0x
;;; 	if ((p&0xC002) == 0x8000)

        mov       eax, ebx                                      ;832.9
        and       eax, 49154                                    ;832.9
$LN508:
        cmp       eax, 32768                                    ;832.2
        je        $B28$33       ; Prob 16%                      ;832.2
                                ; LOE ebx ebp esi edi
$B28$2:                         ; Preds $B28$34 $B28$33 $B28$1
$LN509:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_128K:
;;; 			case SPEC_PLUS2:
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				*d = AY_read_data();
;;; 				return *d;
;;; 		}
;;; 	}
;;; 
;;; 	//FDC Data Port (Read/Write)
;;; 	if ((p&0xF002) == 0x3000)

        mov       eax, ebx                                      ;846.9
        and       eax, 61442                                    ;846.9
$LN510:
        cmp       eax, 12288                                    ;846.2
        je        $B28$30       ; Prob 16%                      ;846.2
                                ; LOE ebx ebp esi edi
$B28$3:                         ; Preds $B28$31 $B28$30 $B28$2
$LN511:

;;; 	{
;;; 		switch (machine_id)
;;; 		{
;;; 			case SPEC_PLUS2A:
;;; 			case SPEC_PLUS3:
;;; 				return 0;
;;; 		}
;;; 	}
;;; 
;;; 	//Kempston joysick
;;; 	if ((p&0xE0)==0)

        test      ebx, 224                                      ;857.9
$LN512:
        je        $B28$29       ; Prob 28%                      ;857.2
                                ; LOE ebx ebp esi edi
$B28$4:                         ; Preds $B28$3
$LN513:

;;; 	{
;;; //		(000FUDLR, active high)
;;; 		return kempston_keys;
;;; 	}
;;; 
;;; 	//if (tape_playing)
;;; 	//	*d &= ~((ear^1)<<6);
;;; 		//*d &= ~(ear<<6);
;;; 		//*d &= ~((ear^1)<<4);
;;; 
;;; 	//ULA port xxxx-xxxx-xxxx-xxx0
;;; 	if ((p&0x0001)==0)

        test      bl, 1                                         ;869.9
$LN514:
        jne       $B28$27       ; Prob 40%                      ;869.2
                                ; LOE ebx ebp esi edi
$B28$5:                         ; Preds $B28$4
$LN515:

;;; 	{
;;; 		*d=191;

        mov       BYTE PTR [ebp], 191                           ;871.3
$LN516:

;;; 		if (tape_playing)

        movzx     eax, BYTE PTR [esi+244]                       ;872.7
$LN517:
        test      eax, eax                                      ;872.3
        je        $B28$10       ; Prob 78%                      ;872.3
                                ; LOE ebx ebp esi edi
$B28$6:                         ; Preds $B28$5
$LN518:

;;; 		{
;;; 			tape_cycles_adjust = 0;
;;; 			retrieve_tape_bits(tape_cycles+tape_cycles_adjust);

        push      DWORD PTR ?tape_cycles@@3IA                   ;875.35
$LN519:
        mov       DWORD PTR ?tape_cycles_adjust@@3IA, 0         ;874.4
$LN520:
        mov       ecx, esi                                      ;875.4
        call      ?retrieve_tape_bits@MACHINE@@AAEEH@Z          ;875.4
                                ; LOE ebx ebp esi edi
$B28$7:                         ; Preds $B28$6
$LN521:

;;; 			if (ear) 

        movzx     eax, BYTE PTR [esi+10]                        ;876.8
$LN522:
        test      eax, eax                                      ;876.4
        je        $B28$9        ; Prob 50%                      ;876.4
                                ; LOE ebx ebp edi
$B28$8:                         ; Preds $B28$7
$LN523:

;;; 				*d |= 1<<6;

        or        BYTE PTR [ebp], 64                            ;877.5
        jmp       $B28$10       ; Prob 100%                     ;877.5
                                ; LOE ebx ebp edi
$B28$9:                         ; Preds $B28$7
$LN524:

;;; 			else
;;; 				*d &= ~(1<<6);

        and       BYTE PTR [ebp], -65                           ;879.5
                                ; LOE ebx ebp edi
$B28$10:                        ; Preds $B28$8 $B28$9 $B28$5
$LN525:

;;; 		}
;;; 		tape_cycles = 0;

        mov       DWORD PTR ?tape_cycles@@3IA, 0                ;881.3
$LN526:

;;; 
;;; 		if (!(p&0x8000))

        test      ebx, 32768                                    ;883.11
$LN527:
        jne       $B28$12       ; Prob 40%                      ;883.3
                                ; LOE ebx ebp edi
$B28$11:                        ; Preds $B28$10
$LN528:

;;; 			*d &= speckeys[7];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+7              ;884.10
$LN529:
        movzx     eax, BYTE PTR [ebp]                           ;884.4
        and       eax, edx                                      ;884.4
        movzx     eax, al                                       ;884.4
        mov       BYTE PTR [ebp], al                            ;884.4
        jmp       $B28$13       ; Prob 100%                     ;884.4
                                ; LOE eax ebx ebp edi
$B28$12:                        ; Preds $B28$10
$LN530:

;;; 		if (!(p&0x4000))
;;; 			*d &= speckeys[5];

        movzx     eax, BYTE PTR [ebp]                           ;886.4
                                ; LOE eax ebx ebp edi
$B28$13:                        ; Preds $B28$11 $B28$12
$LN531:
        test      ebx, 16384                                    ;885.11
$LN532:
        jne       $B28$15       ; Prob 40%                      ;885.3
                                ; LOE eax ebx ebp edi
$B28$14:                        ; Preds $B28$13
$LN533:
        movzx     edx, BYTE PTR ?speckeys@@3PAEA+5              ;886.10
$LN534:
        and       eax, edx                                      ;886.4
        movzx     eax, al                                       ;886.4
        mov       BYTE PTR [ebp], al                            ;886.4
                                ; LOE eax ebx ebp edi
$B28$15:                        ; Preds $B28$14 $B28$13
$LN535:

;;; 		if (!(p&0x2000))

        test      ebx, 8192                                     ;887.11
$LN536:
        jne       $B28$17       ; Prob 40%                      ;887.3
                                ; LOE eax ebx ebp edi
$B28$16:                        ; Preds $B28$15
$LN537:

;;; 			*d &= speckeys[3];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+3              ;888.10
$LN538:
        and       eax, edx                                      ;888.4
        movzx     eax, al                                       ;888.4
        mov       BYTE PTR [ebp], al                            ;888.4
                                ; LOE eax ebx ebp edi
$B28$17:                        ; Preds $B28$16 $B28$15
$LN539:

;;; 		if (!(p&0x1000))

        test      ebx, 4096                                     ;889.11
$LN540:
        jne       $B28$19       ; Prob 40%                      ;889.3
                                ; LOE eax ebx ebp edi
$B28$18:                        ; Preds $B28$17
$LN541:

;;; 			*d &= speckeys[1];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+1              ;890.10
$LN542:
        and       eax, edx                                      ;890.4
        movzx     eax, al                                       ;890.4
        mov       BYTE PTR [ebp], al                            ;890.4
                                ; LOE eax ebx ebp edi
$B28$19:                        ; Preds $B28$18 $B28$17
$LN543:

;;; 		if (!(p&0x0800))

        test      ebx, 2048                                     ;891.11
$LN544:
        jne       $B28$21       ; Prob 40%                      ;891.3
                                ; LOE eax ebx ebp edi
$B28$20:                        ; Preds $B28$19
$LN545:

;;; 			*d &= speckeys[0];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA                ;892.10
$LN546:
        and       eax, edx                                      ;892.4
        movzx     eax, al                                       ;892.4
        mov       BYTE PTR [ebp], al                            ;892.4
                                ; LOE eax ebx ebp edi
$B28$21:                        ; Preds $B28$20 $B28$19
$LN547:

;;; 		if (!(p&0x0400))

        test      ebx, 1024                                     ;893.11
$LN548:
        jne       $B28$23       ; Prob 40%                      ;893.3
                                ; LOE eax ebx ebp edi
$B28$22:                        ; Preds $B28$21
$LN549:

;;; 			*d &= speckeys[2];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+2              ;894.10
$LN550:
        and       eax, edx                                      ;894.4
        movzx     eax, al                                       ;894.4
        mov       BYTE PTR [ebp], al                            ;894.4
                                ; LOE eax ebx ebp edi
$B28$23:                        ; Preds $B28$22 $B28$21
$LN551:

;;; 		if (!(p&0x0200))

        test      ebx, 512                                      ;895.11
$LN552:
        jne       $B28$25       ; Prob 40%                      ;895.3
                                ; LOE eax ebx ebp edi
$B28$24:                        ; Preds $B28$23
$LN553:

;;; 			*d &= speckeys[4];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+4              ;896.10
$LN554:
        and       eax, edx                                      ;896.4
        movzx     eax, al                                       ;896.4
        mov       BYTE PTR [ebp], al                            ;896.4
                                ; LOE eax ebx ebp edi
$B28$25:                        ; Preds $B28$24 $B28$23
$LN555:

;;; 		if (!(p&0x0100))

        test      ebx, 256                                      ;897.11
$LN556:
        jne       $B28$28       ; Prob 40%                      ;897.3
                                ; LOE eax ebp edi
$B28$26:                        ; Preds $B28$25
$LN557:

;;; 			*d &= speckeys[6];

        movzx     edx, BYTE PTR ?speckeys@@3PAEA+6              ;898.10
$LN558:
        and       eax, edx                                      ;898.4
        movzx     eax, al                                       ;898.4
        mov       BYTE PTR [ebp], al                            ;898.4
        pop       ebx                                           ;898.4
        pop       ebp                                           ;898.4
        pop       esi                                           ;898.4
        ret       8                                             ;898.4
                                ; LOE eax edi
$B28$27:                        ; Preds $B28$4
$LN559:

;;; 	}
;;; 	return *d;

        movzx     eax, BYTE PTR [ebp]                           ;900.10
                                ; LOE eax edi
$B28$28:                        ; Preds $B28$25 $B28$27
        pop       ebx                                           ;900.10
        pop       ebp                                           ;900.10
        pop       esi                                           ;900.10
        ret       8                                             ;900.10
                                ; LOE
$B28$29:                        ; Preds $B28$3
$LN560:
        movzx     eax, BYTE PTR ?kempston_keys@@3EA             ;860.10
        pop       ebx                                           ;860.10
        pop       ebp                                           ;860.10
        pop       esi                                           ;860.10
        ret       8                                             ;860.10
                                ; LOE
$B28$30:                        ; Preds $B28$2                  ; Infreq
$LN561:
        mov       eax, DWORD PTR [esi+4]                        ;848.11
$LN562:
        cmp       eax, 4                                        ;848.3
        jl        $B28$3        ; Prob 50%                      ;848.3
                                ; LOE eax ebx ebp esi edi
$B28$31:                        ; Preds $B28$30                 ; Infreq
        cmp       eax, 5                                        ;848.3
        jg        $B28$3        ; Prob 72%                      ;848.3
                                ; LOE ebx ebp esi edi
$B28$32:                        ; Preds $B28$31                 ; Infreq
$LN563:
        xor       eax, eax                                      ;852.12
        pop       ebx                                           ;852.12
        pop       ebp                                           ;852.12
        pop       esi                                           ;852.12
        ret       8                                             ;852.12
                                ; LOE
$B28$33:                        ; Preds $B28$1                  ; Infreq
$LN564:
        mov       eax, DWORD PTR [esi+4]                        ;834.11
$LN565:
        cmp       eax, 2                                        ;834.3
        jl        $B28$2        ; Prob 50%                      ;834.3
                                ; LOE eax ebx ebp esi edi
$B28$34:                        ; Preds $B28$33                 ; Infreq
        cmp       eax, 5                                        ;834.3
        jg        $B28$2        ; Prob 78%                      ;834.3
                                ; LOE ebx ebp esi edi
$B28$35:                        ; Preds $B28$34                 ; Infreq
$LN566:
        call      ?AY_read_data@@YAEXZ                          ;840.10
                                ; LOE eax ebp edi
$B28$36:                        ; Preds $B28$35                 ; Infreq
$LN567:
        mov       BYTE PTR [ebp], al                            ;840.5
$LN568:
        pop       ebx                                           ;841.13
        pop       ebp                                           ;841.13
        pop       esi                                           ;841.13
        ret       8                                             ;841.13
        ALIGN     4
                                ; LOE
; mark_end;
?in@MACHINE@@QAEEGPAE@Z ENDP
.LN?in@MACHINE@@QAEEGPAE@Z:
;?in@MACHINE@@QAEEGPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?in@MACHINE@@QAEEGPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retrieve_tape_bits@MACHINE@@AAEEH@Z
; -- Begin  ?retrieve_tape_bits@MACHINE@@AAEEH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?retrieve_tape_bits@MACHINE@@AAEEH@Z

?retrieve_tape_bits@MACHINE@@AAEEH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(cycles_used): 8 + esp
$B29$1:                         ; Preds $B29$0

;;; {

$LN569:
        push      edi                                           ;575.1
        mov       edi, ecx                                      ;575.1
        push      DWORD PTR [esp+8]                             ;575.1
$LN570:

;;; 	unsigned char bit;
;;; 	bit = tape->get_next_bit(cycles_used);

        mov       ecx, DWORD PTR [edi+580]                      ;577.14
        call      ?get_next_bit@TAPE@@QAEEI@Z                   ;577.14
                                ; LOE eax ebx ebp esi edi
$B29$2:                         ; Preds $B29$1
$LN571:

;;; 	ear = bit;

        mov       BYTE PTR [edi+10], al                         ;578.2
$LN572:

;;; 	mic = bit;

        mov       BYTE PTR [edi+9], al                          ;579.2
$LN573:

;;; 	return (unsigned char)(0xff&~(bit<<6));

        movzx     eax, al                                       ;580.32
$LN574:
        shl       eax, 6                                        ;580.37
        not       eax                                           ;580.37
        movzx     eax, al                                       ;580.37
        pop       edi                                           ;580.37
        ret       4                                             ;580.37
        ALIGN     4
                                ; LOE
; mark_end;
?retrieve_tape_bits@MACHINE@@AAEEH@Z ENDP
.LN?retrieve_tape_bits@MACHINE@@AAEEH@Z:
;?retrieve_tape_bits@MACHINE@@AAEEH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retrieve_tape_bits@MACHINE@@AAEEH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z
; -- Begin  ?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z

?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(hdc): 4 + esp
$B30$1:                         ; Preds $B30$0

;;; {

$LN575:
$LN576:

;;; 	screen->paint_screen(hdc, first_scanline);

        push      DWORD PTR [ecx+196]                           ;1064.28
        push      DWORD PTR [esp+8]                             ;1064.28
$LN577:
        mov       ecx, DWORD PTR [ecx+248]                      ;1064.10
        call      ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z     ;1064.10
                                ; LOE ebx ebp esi edi
$B30$2:                         ; Preds $B30$1

;;; }

$LN578:
        ret       4                                             ;1065.1
        ALIGN     4
                                ; LOE
; mark_end;
?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z ENDP
.LN?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z:
;?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?paint_screen@MACHINE@@QAEXPAUHDC__@@@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_ram@MACHINE@@AAEXPAE@Z
; -- Begin  ?load_ram@MACHINE@@AAEXPAE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_ram@MACHINE@@AAEXPAE@Z

?load_ram@MACHINE@@AAEXPAE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(code): 16 + esp
$B31$1:                         ; Preds $B31$0

;;; {

$LN579:
        push      edi                                           ;625.1
        push      esi                                           ;625.1
        push      ebx                                           ;625.1
$LN580:
        mov       edx, DWORD PTR [esp+16]                       ;624.15
$LN581:

;;; 	int x;
;;; 
;;; 	for (x = 0x4000; x < 0x10000; x++)

        mov       eax, 16384                                    ;628.7
        mov       ebx, eax                                      ;628.7
        mov       esi, edx                                      ;628.7
        mov       edi, ecx                                      ;628.7
        
                                ; LOE ebx ebp esi edi
$B31$2:                         ; Preds $B31$3 $B31$1
$LN582:

;;; 		poke((unsigned short)x, code[x]);

        movzx     eax, BYTE PTR [esi+ebx]                       ;629.27
        push      eax                                           ;629.27
$LN583:
        movzx     edx, bx                                       ;629.24
$LN584:
        mov       ecx, edi                                      ;629.3
$LN585:
        push      edx                                           ;629.27
$LN586:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;629.3
                                ; LOE ebx ebp esi edi
$B31$3:                         ; Preds $B31$2
$LN587:
        add       ebx, 1                                        ;628.32
$LN588:
        cmp       ebx, 65536                                    ;628.2
        jl        $B31$2        ; Prob 99%                      ;628.2
                                ; LOE ebx ebp esi edi
$B31$4:                         ; Preds $B31$3

;;; }

$LN589:
        pop       ebx                                           ;630.1
        pop       esi                                           ;630.1
        pop       edi                                           ;630.1
        ret       4                                             ;630.1
        ALIGN     4
                                ; LOE
; mark_end;
?load_ram@MACHINE@@AAEXPAE@Z ENDP
.LN?load_ram@MACHINE@@AAEXPAE@Z:
;?load_ram@MACHINE@@AAEXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_ram@MACHINE@@AAEXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?poke@MACHINE@@QAEXGE@Z
; -- Begin  ?poke@MACHINE@@QAEXGE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?poke@MACHINE@@QAEXGE@Z

?poke@MACHINE@@QAEXGE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(a): 16 + esp
; parameter 3(b): 20 + esp
$B32$1:                         ; Preds $B32$0

;;; {

$LN590:
        push      edi                                           ;89.1
        push      esi                                           ;89.1
        push      ebp                                           ;89.1
        mov       edi, ecx                                      ;89.1
$LN591:
        movzx     ebp, WORD PTR [esp+16]                        ;88.15
$LN592:

;;; 	int bank;
;;; 
;;; 	mark_type(a, MK_DATA_WR);

        push      4                                             ;92.15
        push      ebp                                           ;92.15
$LN593:
        call      ?mark_type@@YAXGH@Z                           ;92.2
                                ; LOE ebx ebp edi
$B32$11:                        ; Preds $B32$1
        add       esp, 8                                        ;92.2
                                ; LOE ebx ebp edi
$B32$2:                         ; Preds $B32$11
$LN594:

;;; 
;;; 	bank = a>>14;

        mov       esi, ebp                                      ;94.12
        sar       esi, 14                                       ;94.12
$LN595:

;;; 
;;; 	if (bank == 1) screen->dirty_screen(first_scanline, a);

        cmp       esi, 1                                        ;96.2
        je        $B32$8        ; Prob 5%                       ;96.2
                                ; LOE ebx ebp esi edi
$B32$3:                         ; Preds $B32$8 $B32$2
$LN596:

;;; 
;;; 	if (membank[bank]->flags&BF_READONLY)

        mov       edx, DWORD PTR [edi+esi*4+24]                 ;98.6
        mov       eax, DWORD PTR [edx+4]                        ;98.6
$LN597:
        test      al, 2                                         ;98.27
$LN598:
        jne       $B32$7        ; Prob 50%                      ;98.2
                                ; LOE eax edx ebx ebp
$B32$4:                         ; Preds $B32$3
$LN599:

;;; 	{
;;; 		//write to ROM! (spectrum ROM does this in normal operation!)
;;; 	}
;;; 	else if (membank[bank]->flags&BF_CONTENDED)

        test      al, 1                                         ;102.32
$LN600:
        je        $B32$6        ; Prob 50%                      ;102.7
                                ; LOE edx ebx ebp
$B32$5:                         ; Preds $B32$4
$LN601:

;;; 	{
;;; #if WRITE_CONTENTION
;;; #endif
;;; 		//contended write
;;; 		membank[bank]->memory[a&0x3fff]=b;

        movzx     eax, BYTE PTR [esp+20]                        ;107.3
        mov       edx, DWORD PTR [edx+8]                        ;107.3
$LN602:
        and       ebp, 16383                                    ;107.27
$LN603:
        mov       BYTE PTR [edx+ebp], al                        ;107.3
        pop       ebp                                           ;107.3
        pop       esi                                           ;107.3
        pop       edi                                           ;107.3
        ret       8                                             ;107.3
                                ; LOE ebx
$B32$6:                         ; Preds $B32$4
$LN604:

;;; 	}
;;; 	else
;;; 	{
;;; 		//non-contended write
;;; 		membank[bank]->memory[a&0x3fff]=b;

        mov       eax, DWORD PTR [edx+8]                        ;112.3
        movzx     edx, BYTE PTR [esp+20]                        ;112.3
$LN605:
        and       ebp, 16383                                    ;112.27
$LN606:
        mov       BYTE PTR [eax+ebp], dl                        ;112.3
                                ; LOE ebx
$B32$7:                         ; Preds $B32$6 $B32$3

;;; 	}
;;; }

$LN607:
        pop       ebp                                           ;114.1
        pop       esi                                           ;114.1
        pop       edi                                           ;114.1
        ret       8                                             ;114.1
                                ; LOE
$B32$8:                         ; Preds $B32$2                  ; Infreq
$LN608:
        push      ebp                                           ;89.1
        push      DWORD PTR [edi+196]                           ;89.1
$LN609:
        mov       ecx, DWORD PTR [edi+248]                      ;96.25
        call      ?dirty_screen@ZXSCREEN@@QAEXIG@Z              ;96.25
        jmp       $B32$3        ; Prob 100%                     ;96.25
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?poke@MACHINE@@QAEXGE@Z ENDP
.LN?poke@MACHINE@@QAEXGE@Z:
;?poke@MACHINE@@QAEXGE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?poke@MACHINE@@QAEXGE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reset_machine@MACHINE@@QAEXXZ
; -- Begin  ?reset_machine@MACHINE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?reset_machine@MACHINE@@QAEXXZ

?reset_machine@MACHINE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B33$1:                         ; Preds $B33$0

;;; {

$LN610:
        push      ebx                                           ;256.1
        mov       ebx, ecx                                      ;256.1
$LN611:

;;; 	REG_PACK *sregs;
;;; 
;;; 	tape_playing = 0;

        xor       eax, eax                                      ;259.2
        mov       BYTE PTR [ebx+244], al                        ;259.2
$LN612:

;;; 	last_was_ei = 0;

        mov       BYTE PTR [ebx], al                            ;260.2
$LN613:

;;; 
;;; 	switch (machine_id)

        mov       eax, DWORD PTR [ebx+4]                        ;262.10
$LN614:
        test      eax, eax                                      ;262.2
        je        $B33$15       ; Prob 16%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B33$2:                         ; Preds $B33$1
        cmp       eax, 1                                        ;262.2
        je        $B33$14       ; Prob 20%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B33$3:                         ; Preds $B33$2
        cmp       eax, 2                                        ;262.2
        je        $B33$10       ; Prob 25%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B33$4:                         ; Preds $B33$3
        cmp       eax, 3                                        ;262.2
        jne       $B33$6        ; Prob 67%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B33$5:                         ; Preds $B33$4
$LN615:

;;; 	{
;;; 		case SPEC_16K:
;;; 			membank[0] = &rombanks[0];
;;; 			membank[1] = &rambanks[0];
;;; 			membank[2] = &nullbank;
;;; 			membank[3] = &nullbank;
;;; 			break;
;;; 
;;; 		case SPEC_48K:
;;; 			membank[0] = &rombanks[0];
;;; 			membank[1] = &rambanks[0];
;;; 			membank[2] = &rambanks[1];
;;; 			membank[3] = &rambanks[2];
;;; 			break;
;;; 
;;; 		case SPEC_128K:
;;; 			membank[0] = &rombanks[0];
;;; 			membank[1] = &rambanks[5];
;;; 			membank[2] = &rambanks[2];
;;; 			membank[3] = &rambanks[0];
;;; 			break;
;;; 
;;; 		case SPEC_PLUS2:
;;; 			membank[0] = &rombanks[0];

        lea       eax, DWORD PTR [ebx+136]                      ;286.4
        mov       DWORD PTR [ebx+24], eax                       ;286.4
$LN616:

;;; 			membank[1] = &rambanks[5];

        lea       edx, DWORD PTR [ebx+100]                      ;287.4
        mov       DWORD PTR [ebx+28], edx                       ;287.4
$LN617:

;;; 			membank[2] = &rambanks[2];

        lea       eax, DWORD PTR [ebx+64]                       ;288.4
        mov       DWORD PTR [ebx+32], eax                       ;288.4
$LN618:

;;; 			membank[3] = &rambanks[0];

        lea       eax, DWORD PTR [ebx+40]                       ;289.4
        mov       DWORD PTR [ebx+36], eax                       ;289.4
        jmp       $B33$11       ; Prob 100%                     ;289.4
                                ; LOE ebx ebp esi edi
$B33$6:                         ; Preds $B33$4
$LN619:
        cmp       eax, 4                                        ;262.2
        jl        $B33$9        ; Prob 50%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B33$7:                         ; Preds $B33$6
        cmp       eax, 5                                        ;262.2
        jg        $B33$9        ; Prob 50%                      ;262.2
                                ; LOE ebx ebp esi edi
$B33$8:                         ; Preds $B33$7
$LN620:

;;; 			break;
;;; 
;;; 		case SPEC_PLUS2A:
;;; 		case SPEC_PLUS3:
;;; 			membank[0] = &rombanks[0];

        lea       eax, DWORD PTR [ebx+136]                      ;294.4
        mov       DWORD PTR [ebx+24], eax                       ;294.4
$LN621:

;;; 			membank[1] = &rambanks[5];

        lea       edx, DWORD PTR [ebx+100]                      ;295.4
        mov       DWORD PTR [ebx+28], edx                       ;295.4
$LN622:

;;; 			membank[2] = &rambanks[2];

        lea       eax, DWORD PTR [ebx+64]                       ;296.4
        mov       DWORD PTR [ebx+32], eax                       ;296.4
$LN623:

;;; 			membank[3] = &rambanks[0];

        lea       eax, DWORD PTR [ebx+40]                       ;297.4
        mov       DWORD PTR [ebx+36], eax                       ;297.4
        jmp       $B33$11       ; Prob 100%                     ;297.4
                                ; LOE ebx ebp esi edi
$B33$9:                         ; Preds $B33$6 $B33$7
$LN624:

;;; 			break;
;;; 		default:
;;; 			assert(0);

        push      300                                           ;300.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;300.4
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;300.4
        call      __assert                                      ;300.4
                                ; LOE ebx ebp esi edi
$B33$18:                        ; Preds $B33$9
        add       esp, 12                                       ;300.4
        jmp       $B33$11       ; Prob 100%                     ;300.4
                                ; LOE ebx ebp esi edi
$B33$10:                        ; Preds $B33$3
$LN625:
        lea       eax, DWORD PTR [ebx+136]                      ;279.4
        mov       DWORD PTR [ebx+24], eax                       ;279.4
$LN626:
        lea       edx, DWORD PTR [ebx+100]                      ;280.4
        mov       DWORD PTR [ebx+28], edx                       ;280.4
$LN627:
        lea       eax, DWORD PTR [ebx+64]                       ;281.4
        mov       DWORD PTR [ebx+32], eax                       ;281.4
$LN628:
        lea       eax, DWORD PTR [ebx+40]                       ;282.4
        mov       DWORD PTR [ebx+36], eax                       ;282.4
                                ; LOE ebx ebp esi edi
$B33$11:                        ; Preds $B33$18 $B33$15 $B33$14 $B33$10 $B33$5
                                ;       $B33$8
$LN629:

;;; 
;;; 	}
;;; 
;;; 	sregs = get_regs();

        call      ?get_regs@@YAPAUREG_PACK@@XZ                  ;304.10
                                ; LOE eax ebx ebp esi edi
$B33$12:                        ; Preds $B33$11
$LN630:

;;; 	memset(sregs, 0, sizeof *sregs);

        xor       edx, edx                                      ;305.2
        mov       DWORD PTR [eax], edx                          ;305.2
        mov       DWORD PTR [eax+4], edx                        ;305.2
        mov       DWORD PTR [eax+8], edx                        ;305.2
        mov       DWORD PTR [eax+12], edx                       ;305.2
        mov       DWORD PTR [eax+16], edx                       ;305.2
        mov       DWORD PTR [eax+20], edx                       ;305.2
        mov       DWORD PTR [eax+24], edx                       ;305.2
        mov       DWORD PTR [eax+28], edx                       ;305.2
        mov       BYTE PTR [eax+32], dl                         ;305.2
                                ; LOE eax ebx ebp esi edi
$B33$13:                        ; Preds $B33$12
$LN631:

;;; 	sregs->ix[0].i = 0xffff;
;;; 	sregs->ix[1].i = 0xffff;
;;; 	sregs->b.f = FLAGS_ZF;

        mov       BYTE PTR [eax], 64                            ;308.2
$LN632:
        mov       edx, 65535                                    ;306.2
        mov       WORD PTR [eax+20], dx                         ;306.2
$LN633:

;;; 	sregs->r=0x80;

        mov       BYTE PTR [eax+13], 128                        ;309.2
$LN634:
        mov       WORD PTR [eax+22], dx                         ;307.2
$LN635:

;;; 	cycle=0;

        mov       DWORD PTR [ebx+12], 0                         ;310.2

;;; }

$LN636:
        pop       ebx                                           ;311.1
        ret                                                     ;311.1
                                ; LOE
$B33$14:                        ; Preds $B33$2                  ; Infreq
$LN637:
        lea       eax, DWORD PTR [ebx+136]                      ;272.4
        mov       DWORD PTR [ebx+24], eax                       ;272.4
$LN638:
        lea       edx, DWORD PTR [ebx+40]                       ;273.4
        mov       DWORD PTR [ebx+28], edx                       ;273.4
$LN639:
        lea       eax, DWORD PTR [ebx+52]                       ;274.4
        mov       DWORD PTR [ebx+32], eax                       ;274.4
$LN640:
        lea       eax, DWORD PTR [ebx+64]                       ;275.4
        mov       DWORD PTR [ebx+36], eax                       ;275.4
        jmp       $B33$11       ; Prob 100%                     ;275.4
                                ; LOE ebx ebp esi edi
$B33$15:                        ; Preds $B33$1                  ; Infreq
$LN641:
        lea       eax, DWORD PTR [ebx+136]                      ;265.4
        mov       DWORD PTR [ebx+24], eax                       ;265.4
$LN642:
        lea       edx, DWORD PTR [ebx+40]                       ;266.4
        mov       DWORD PTR [ebx+28], edx                       ;266.4
$LN643:
        lea       eax, DWORD PTR [ebx+184]                      ;267.18
$LN644:
        mov       DWORD PTR [ebx+32], eax                       ;267.4
$LN645:
        mov       DWORD PTR [ebx+36], eax                       ;268.4
        jmp       $B33$11       ; Prob 100%                     ;268.4
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?reset_machine@MACHINE@@QAEXXZ ENDP
.LN?reset_machine@MACHINE@@QAEXXZ:
;?reset_machine@MACHINE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reset_machine@MACHINE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?kill_machine@MACHINE@@AAEXXZ
; -- Begin  ?kill_machine@MACHINE@@AAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?kill_machine@MACHINE@@AAEXXZ

?kill_machine@MACHINE@@AAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B34$1:                         ; Preds $B34$0

;;; {

$LN646:
        push      edi                                           ;230.1
        push      esi                                           ;230.1
        push      ebx                                           ;230.1
        mov       eax, ecx                                      ;230.1
$LN647:

;;; 	int x;
;;; 
;;; 	for (x = 0; x < 4; x++)

        lea       ecx, DWORD PTR [eax+144]                      ;233.7
        lea       edx, DWORD PTR [eax+192]                      ;233.7
        mov       ebx, eax                                      ;233.7
        mov       esi, edx                                      ;233.7
        mov       edi, ecx                                      ;233.7
        
                                ; LOE ebx ebp esi edi
$B34$2:                         ; Preds $B34$5 $B34$1
$LN648:

;;; 	{
;;; 		if (rombanks[x].memory)

        mov       eax, DWORD PTR [edi]                          ;235.7
$LN649:
        test      eax, eax                                      ;235.3
        je        $B34$5        ; Prob 33%                      ;235.3
                                ; LOE eax ebx ebp esi edi
$B34$3:                         ; Preds $B34$2
$LN650:
        push      eax                                           ;235.7
$LN651:

;;; 		{
;;; 			free(rombanks[x].memory);

        call      _free                                         ;237.4
                                ; LOE ebx ebp esi edi
$B34$14:                        ; Preds $B34$3
        pop       ecx                                           ;237.4
                                ; LOE ebx ebp esi edi
$B34$4:                         ; Preds $B34$14
$LN652:

;;; 			rombanks[x].memory=NULL;

        mov       DWORD PTR [edi], 0                            ;238.4
                                ; LOE ebx ebp esi edi
$B34$5:                         ; Preds $B34$4 $B34$2
$LN653:
        add       edi, 12                                       ;233.21
$LN654:
        cmp       esi, edi                                      ;233.2
        ja        $B34$2        ; Prob 75%                      ;233.2
                                ; LOE ebx ebp esi edi
$B34$6:                         ; Preds $B34$5
        mov       eax, ebx                                      ;
$LN655:

;;; 		}
;;; 	}
;;; 
;;; 	for (x = 0; x < 8; x++)

        lea       edx, DWORD PTR [eax+48]                       ;242.7
        add       eax, 144                                      ;242.7
        mov       ebx, eax                                      ;242.7
        mov       esi, edx                                      ;242.7
        
                                ; LOE ebx ebp esi edi
$B34$7:                         ; Preds $B34$10 $B34$6
$LN656:

;;; 	{
;;; 		if (rambanks[x].memory)

        mov       ecx, DWORD PTR [esi]                          ;244.7
$LN657:
        test      ecx, ecx                                      ;244.3
        je        $B34$10       ; Prob 33%                      ;244.3
                                ; LOE ecx ebx ebp esi edi
$B34$8:                         ; Preds $B34$7
$LN658:
        push      ecx                                           ;244.7
$LN659:

;;; 		{
;;; 			free(rambanks[x].memory);

        call      _free                                         ;246.4
                                ; LOE ebx ebp esi edi
$B34$15:                        ; Preds $B34$8
        pop       ecx                                           ;246.4
                                ; LOE ebx ebp esi edi
$B34$9:                         ; Preds $B34$15
$LN660:

;;; 			rambanks[x].memory=NULL;

        mov       DWORD PTR [esi], 0                            ;247.4
                                ; LOE ebx ebp esi edi
$B34$10:                        ; Preds $B34$9 $B34$7
$LN661:
        add       esi, 12                                       ;242.21
$LN662:
        cmp       ebx, esi                                      ;242.2
        ja        $B34$7        ; Prob 87%                      ;242.2
                                ; LOE ebx ebp esi edi
$B34$11:                        ; Preds $B34$10

;;; 		}
;;; 	}
;;; }

$LN663:
        pop       ebx                                           ;250.1
        pop       esi                                           ;250.1
        pop       edi                                           ;250.1
        ret                                                     ;250.1
        ALIGN     4
                                ; LOE
; mark_end;
?kill_machine@MACHINE@@AAEXXZ ENDP
.LN?kill_machine@MACHINE@@AAEXXZ:
;?kill_machine@MACHINE@@AAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?kill_machine@MACHINE@@AAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?init_parity@MACHINE@@AAEXXZ
; -- Begin  ?init_parity@MACHINE@@AAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?init_parity@MACHINE@@AAEXXZ

?init_parity@MACHINE@@AAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B35$1:                         ; Preds $B35$0

;;; {

$LN664:

;;; 	/*
;;; //	FILE *f = fopen("parity.txt", "w");
;;; 	int x, b, c;
;;; 	for (x = 0; x < 256; x++)
;;; 	{
;;; 		c = 1;
;;; 		for (b = 1; b < 256; b<<=1)
;;; 		{
;;; 			c ^= !!(x&b);
;;; 		}
;;; //		c ^= 1;
;;; 		parity[x] = c * FLAGS_PF;
;;; //		fprintf(f, "%02X, ", parity[x]);
;;; //		fputc('\n', f);
;;; 	}
;;; //	fclose(f);
;;; 	*/
;;; }

$LN665:
        ret                                                     ;73.1
        ALIGN     4
                                ; LOE
; mark_end;
?init_parity@MACHINE@@AAEXXZ ENDP
.LN?init_parity@MACHINE@@AAEXXZ:
;?init_parity@MACHINE@@AAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?init_parity@MACHINE@@AAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?init_machine@MACHINE@@AAEXXZ
; -- Begin  ?init_machine@MACHINE@@AAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?init_machine@MACHINE@@AAEXXZ

?init_machine@MACHINE@@AAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B36$1:                         ; Preds $B36$0

;;; {

$LN666:
        push      edi                                           ;327.1
        push      esi                                           ;327.1
        push      ebp                                           ;327.1
        push      ebx                                           ;327.1
        sub       esp, 260                                      ;327.1
        mov       ebx, ecx                                      ;327.1
$LN667:

;;; 	FILE *f;
;;; 	int x;
;;; 	char *folder;
;;; 	char rompath[_MAX_PATH];
;;; 
;;; 	static const char * const rom_names[4]=
;;; 	{
;;; 		"roms\\48.rom",
;;; 		"roms\\128.rom",
;;; 		"roms\\plus2.rom",
;;; 		"roms\\plus3.rom",
;;; 	};
;;; 
;;; 	folder = get_working_folder();

        call      ?get_working_folder@@YAPADXZ                  ;341.11
                                ; LOE eax ebx
$B36$88:                        ; Preds $B36$1
        mov       ebp, eax                                      ;341.11
                                ; LOE ebx ebp
$B36$2:                         ; Preds $B36$88
$LN668:

;;; 	strcat(folder, "\\");

        mov       edi, ebp                                      ;342.2
        mov       edx, OFFSET FLAT: ??_C@_01A@?2?$AA@           ;342.2
        mov       ecx, -1                                       ;342.2
        xor       eax, eax                                      ;342.2
        repnz scasb                                             ;342.2
        add       edi, -1                                       ;342.2
$L1:                                                            ;
        mov       al, BYTE PTR [edx]                            ;342.2
        add       edx, 1                                        ;342.2
        mov       BYTE PTR [edi], al                            ;342.2
        add       edi, 1                                        ;342.2
        test      al, al                                        ;342.2
        jne       $L1           ; Prob 50%                      ;342.2
                                ; LOE ebx ebp
$B36$3:                         ; Preds $B36$2
$LN669:

;;; 
;;; //	kill_machine();
;;; //	memset(&machine, 0, sizeof machine);
;;; 	set_rom_menu(machine_id);

        push      DWORD PTR [ebx+4]                             ;346.15
$LN670:
        call      ?set_rom_menu@@YAXH@Z                         ;346.2
                                ; LOE ebx ebp
$B36$89:                        ; Preds $B36$3
        pop       ecx                                           ;346.2
                                ; LOE ebx ebp
$B36$4:                         ; Preds $B36$89
$LN671:

;;; 
;;; 	switch (machine_id)

        mov       edx, DWORD PTR [ebx+4]                        ;348.10
$LN672:
        test      edx, edx                                      ;348.2
        je        $B36$76       ; Prob 16%                      ;348.2
                                ; LOE edx ebx ebp
$B36$5:                         ; Preds $B36$4
        cmp       edx, 1                                        ;348.2
        je        $B36$62       ; Prob 20%                      ;348.2
                                ; LOE edx ebx ebp
$B36$6:                         ; Preds $B36$5
        cmp       edx, 2                                        ;348.2
        je        $B36$42       ; Prob 25%                      ;348.2
                                ; LOE edx ebx ebp
$B36$7:                         ; Preds $B36$6
        cmp       edx, 3                                        ;348.2
        je        $B36$27       ; Prob 33%                      ;348.2
                                ; LOE edx ebx ebp
$B36$8:                         ; Preds $B36$7
        cmp       edx, 4                                        ;348.2
        jl        $B36$25       ; Prob 50%                      ;348.2
                                ; LOE edx ebx ebp
$B36$9:                         ; Preds $B36$8
        cmp       edx, 5                                        ;348.2
        jg        $B36$25       ; Prob 50%                      ;348.2
                                ; LOE ebx ebp
$B36$10:                        ; Preds $B36$9
$LN673:

;;; 	{
;;; 		case SPEC_16K:
;;; 			for (x = 0; x < 1; x++)
;;; 			{
;;; 				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
;;; 				rambanks[x].flags = (x==0)?BF_CONTENDED:0;
;;; 				rambanks[x].bank_no = x;
;;; 			}
;;; 			for (x = 1; x < 8; x++)
;;; 				rambanks[x].memory = NULL;
;;; 
;;; 			rombanks[0].memory = (unsigned char *)malloc(0x4000);
;;; 			rombanks[0].flags = BF_READONLY;
;;; 			sprintf(rompath, "%s%s", folder, rom_names[0]);
;;; 			f = fopen(rompath, "rb");
;;; 			assert(f);
;;; 			fread(rombanks[0].memory, 0x4000, 1, f);
;;; 			fclose(f);
;;; 			rombanks[0].bank_no = 0;
;;; 
;;; 			rombanks[1].memory=NULL;
;;; 			rombanks[2].memory=NULL;
;;; 			rombanks[3].memory=NULL;
;;; 
;;; 			screen_start = 14336;//224*64 border lines
;;; 			first_scanline = 64;
;;; 			line_length  = 224;
;;; 			frame_length = 69888;
;;; 			scanlines    = 312;
;;; 			cpu_hz = 3500000;
;;; 
;;; 			nullbank.memory = (unsigned char *)calloc(0x4000,1);
;;; 			nullbank.bank_no = -1;
;;; 			nullbank.flags = BF_READONLY;
;;; 
;;; 			break;
;;; 
;;; 		case SPEC_48K:
;;; 			for (x = 0; x < 3; x++)
;;; 			{
;;; 				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
;;; 				rambanks[x].flags = (x==0)?BF_CONTENDED:0;
;;; 				rambanks[x].bank_no = x;
;;; 			}
;;; 			for (x = 3; x < 8; x++)
;;; 				rambanks[x].memory = NULL;
;;; 
;;; 			rombanks[0].memory = (unsigned char *)malloc(0x4000);
;;; 			rombanks[0].flags = BF_READONLY;
;;; 			sprintf(rompath, "%s%s", folder, rom_names[0]);
;;; 			f = fopen(rompath, "rb");
;;; 			assert(f);
;;; 			fread(rombanks[0].memory, 0x4000, 1, f);
;;; 			fclose(f);
;;; 			rombanks[0].bank_no = 0;
;;; 
;;; 			rombanks[1].memory=NULL;
;;; 			rombanks[2].memory=NULL;
;;; 			rombanks[3].memory=NULL;
;;; 
;;; 			screen_start = 14336;//224*64 border lines
;;; 			first_scanline = 64;
;;; 			line_length  = 224;
;;; 			frame_length = 69888;
;;; 			scanlines    = 312;
;;; 			cpu_hz = 3500000;
;;; 			break;
;;; 
;;; 		case SPEC_128K:
;;; 			for (x = 0; x < 8; x++)
;;; 			{
;;; 				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
;;; 				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
;;; 				rambanks[x].bank_no = x;
;;; 			}
;;; 
;;; 			sprintf(rompath, "%s%s", folder, rom_names[1]);
;;; 			f = fopen(rompath, "rb");
;;; 			assert(f);
;;; 			for (x = 0; x < 2; x++)
;;; 			{
;;; 				rombanks[x].memory = (unsigned char *)malloc(0x4000);
;;; 				fread(rombanks[x].memory, 0x4000, 1, f);
;;; 				rombanks[x].flags = BF_READONLY;
;;; 				rombanks[x].bank_no = x;
;;; 			}
;;; 			fclose(f);
;;; 			rombanks[2].memory=NULL;
;;; 			rombanks[3].memory=NULL;
;;; 
;;; 			screen_start = 14364;//228*63 border lines
;;; 			first_scanline = 63;
;;; 			line_length  = 228;
;;; 			frame_length = 70908;
;;; 			scanlines    = 311;
;;; 			cpu_hz = 3546900;
;;; 			break;
;;; 
;;; 		case SPEC_PLUS2:
;;; 			for (x = 0; x < 8; x++)
;;; 			{
;;; 				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);
;;; 				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;
;;; 				rambanks[x].bank_no = x;
;;; 			}
;;; 
;;; 			sprintf(rompath, "%s%s", folder, rom_names[2]);
;;; 			f = fopen(rompath, "rb");
;;; 			assert(f);
;;; 			for (x = 0; x < 2; x++)
;;; 			{
;;; 				rombanks[x].memory = (unsigned char *)malloc(0x4000);
;;; 				rombanks[x].flags = BF_READONLY;
;;; 				fread(rombanks[x].memory, 0x4000, 1, f);
;;; 				rombanks[x].bank_no = x;
;;; 			}
;;; 			fclose(f);
;;; 			rombanks[2].memory=NULL;
;;; 			rombanks[3].memory=NULL;
;;; 
;;; 			screen_start = 14364;//228*63 border lines
;;; 			first_scanline = 63;
;;; 			line_length  = 228;                       
;;; 			frame_length = 70908;                     
;;; 			scanlines    = 311;                       
;;; 			cpu_hz = 3546900;
;;; 			break;
;;; 
;;; 		case SPEC_PLUS2A:
;;; 		case SPEC_PLUS3:
;;; 			for (x = 0; x < 8; x++)

        xor       edi, edi                                      ;479.9
        lea       esi, DWORD PTR [ebx+40]                       ;479.9
        
                                ; LOE ebx ebp esi edi
$B36$11:                        ; Preds $B36$15 $B36$10
$LN674:

;;; 			{
;;; 				rambanks[x].memory = (unsigned char *)calloc(0x4000,1);

        push      1                                             ;481.57
        push      16384                                         ;481.57
$LN675:
        call      _calloc                                       ;481.43
                                ; LOE eax ebx ebp esi edi
$B36$90:                        ; Preds $B36$11
        add       esp, 8                                        ;481.43
                                ; LOE eax ebx ebp esi edi
$B36$12:                        ; Preds $B36$90
$LN676:
        mov       DWORD PTR [esi+8], eax                        ;481.5
$LN677:

;;; 				rambanks[x].flags = (x&1)?BF_CONTENDED:0;//(x>=4)?BF_CONTENDED:0;

        test      edi, 1                                        ;482.28
        je        $B36$14       ; Prob 60%                      ;482.28
                                ; LOE ebx ebp esi edi
$B36$13:                        ; Preds $B36$12
        mov       edx, 1                                        ;482.28
        jmp       $B36$15       ; Prob 100%                     ;482.28
        ALIGN     4
                                ; LOE edx ebx ebp esi edi
$B36$14:                        ; Preds $B36$12
        xor       edx, edx                                      ;482.28
                                ; LOE edx ebx ebp esi edi
$B36$15:                        ; Preds $B36$13 $B36$14
$LN678:
        mov       DWORD PTR [esi+4], edx                        ;482.5
$LN679:

;;; 				rambanks[x].bank_no = x;

        mov       DWORD PTR [esi], edi                          ;483.5
$LN680:
        add       esi, 12                                       ;479.23
        add       edi, 1                                        ;479.23
$LN681:
        cmp       edi, 8                                        ;479.4
        jl        $B36$11       ; Prob 87%                      ;479.4
                                ; LOE ebx ebp esi edi
$B36$16:                        ; Preds $B36$15
$LN682:

;;; 			}
;;; 
;;; 			sprintf(rompath, "%s%s", folder, rom_names[3]);

        lea       edx, DWORD PTR [esp]                          ;486.12
$LN683:
        push      OFFSET FLAT: ??_C@_0P@A@roms?2plus3?4rom?$AA@ ;486.4
        push      ebp                                           ;486.4
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$CFs?$AA@        ;486.4
        push      edx                                           ;486.4
        call      _sprintf                                      ;486.4
                                ; LOE ebx
$B36$17:                        ; Preds $B36$16
$LN684:

;;; 			f = fopen(rompath, "rb");

        lea       eax, DWORD PTR [esp+16]                       ;487.14
$LN685:
        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;487.23
        push      eax                                           ;487.23
$LN686:
        call      _fopen                                        ;487.8
                                ; LOE eax ebx
$B36$91:                        ; Preds $B36$17
        add       esp, 24                                       ;487.8
        mov       edi, eax                                      ;487.8
                                ; LOE ebx edi
$B36$18:                        ; Preds $B36$91
$LN687:

;;; 			assert(f);

        test      edi, edi                                      ;488.4
        je        $B36$59       ; Prob 4%                       ;488.4
                                ; LOE ebx edi
$B36$19:                        ; Preds $B36$106 $B36$18
$LN688:

;;; 			for (x = 0; x < 4; x++)

        xor       esi, esi                                      ;489.9
        lea       ebp, DWORD PTR [ebx+136]                      ;489.9
        
                                ; LOE ebx ebp esi edi
$B36$20:                        ; Preds $B36$22 $B36$19
$LN689:

;;; 			{
;;; 				rombanks[x].memory = (unsigned char *)malloc(0x4000);

        push      16384                                         ;491.50
$LN690:
        call      _malloc                                       ;491.43
                                ; LOE eax ebx ebp esi edi
$B36$21:                        ; Preds $B36$20
$LN691:

;;; 				rombanks[x].flags = BF_READONLY;

        mov       DWORD PTR [ebp+4], 2                          ;492.5
$LN692:
        push      edi                                           ;487.8
$LN693:
        mov       DWORD PTR [ebp+8], eax                        ;491.5
$LN694:
        push      1                                             ;487.8
        push      16384                                         ;487.8
        push      eax                                           ;487.8
$LN695:

;;; 				fread(rombanks[x].memory, 0x4000, 1, f);

        call      _fread                                        ;493.5
                                ; LOE ebx ebp esi edi
$B36$93:                        ; Preds $B36$21
        add       esp, 20                                       ;493.5
                                ; LOE ebx ebp esi edi
$B36$22:                        ; Preds $B36$93
$LN696:

;;; 				rombanks[x].bank_no = x;

        mov       DWORD PTR [ebp], esi                          ;494.5
$LN697:
        add       ebp, 12                                       ;489.23
        add       esi, 1                                        ;489.23
$LN698:
        cmp       esi, 4                                        ;489.4
        jl        $B36$20       ; Prob 75%                      ;489.4
                                ; LOE ebx ebp esi edi
$B36$23:                        ; Preds $B36$22
$LN699:
        push      edi                                           ;487.8
$LN700:

;;; 			}
;;; 			fclose(f);

        call      _fclose                                       ;496.4
                                ; LOE ebx
$B36$94:                        ; Preds $B36$23
        pop       ecx                                           ;496.4
                                ; LOE ebx
$B36$24:                        ; Preds $B36$94
$LN701:

;;; 
;;; 			screen_start = 14364;//228*63 border lines

        mov       DWORD PTR [ebx+200], 14364                    ;498.4
        mov       ebp, 3546900                                  ;
$LN702:

;;; 			first_scanline = 63;

        mov       DWORD PTR [ebx+196], 63                       ;499.4
$LN703:

;;; 			line_length  = 228;                       

        mov       DWORD PTR [ebx+204], 228                      ;500.4
$LN704:

;;; 			frame_length = 70908;                     

        mov       DWORD PTR [ebx+208], 70908                    ;501.4
$LN705:

;;; 			scanlines    = 311;                       

        mov       DWORD PTR [ebx+212], 311                      ;502.4
$LN706:

;;; 			cpu_hz = 3546900;

        mov       DWORD PTR [ebx+20], 3546900                   ;503.4
        jmp       $B36$57       ; Prob 100%                     ;503.4
                                ; LOE ebx ebp
$B36$25:                        ; Preds $B36$9 $B36$8
$LN707:

;;; 			break;
;;; 
;;; 		default:
;;; 			assert(0);

        push      507                                           ;507.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;507.4
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;507.4
        call      __assert                                      ;507.4
                                ; LOE ebx
$B36$95:                        ; Preds $B36$25
        add       esp, 12                                       ;507.4
                                ; LOE ebx
$B36$26:                        ; Preds $B36$95
$LN708:

;;; 	}
;;; 
;;; 	ear_cycle = cpu_hz/SOUND_RATE;

        mov       ebp, DWORD PTR [ebx+20]                       ;510.14
        jmp       $B36$57       ; Prob 100%                     ;510.14
                                ; LOE ebx ebp
$B36$27:                        ; Preds $B36$7
$LN709:
        xor       edi, edi                                      ;448.9
        lea       esi, DWORD PTR [ebx+40]                       ;448.9
        
                                ; LOE ebx ebp esi edi
$B36$28:                        ; Preds $B36$32 $B36$27
$LN710:
        push      1                                             ;450.57
        push      16384                                         ;450.57
$LN711:
        call      _calloc                                       ;450.43
                                ; LOE eax ebx ebp esi edi
$B36$96:                        ; Preds $B36$28
        add       esp, 8                                        ;450.43
                                ; LOE eax ebx ebp esi edi
$B36$29:                        ; Preds $B36$96
$LN712:
        mov       DWORD PTR [esi+8], eax                        ;450.5
$LN713:
        test      edi, 1                                        ;451.28
        je        $B36$31       ; Prob 60%                      ;451.28
                                ; LOE ebx ebp esi edi
$B36$30:                        ; Preds $B36$29
        mov       edx, 1                                        ;451.28
        jmp       $B36$32       ; Prob 100%                     ;451.28
        ALIGN     4
                                ; LOE edx ebx ebp esi edi
$B36$31:                        ; Preds $B36$29
        xor       edx, edx                                      ;451.28
                                ; LOE edx ebx ebp esi edi
$B36$32:                        ; Preds $B36$30 $B36$31
$LN714:
        mov       DWORD PTR [esi+4], edx                        ;451.5
$LN715:
        mov       DWORD PTR [esi], edi                          ;452.5
$LN716:
        add       esi, 12                                       ;448.23
        add       edi, 1                                        ;448.23
$LN717:
        cmp       edi, 8                                        ;448.4
        jl        $B36$28       ; Prob 87%                      ;448.4
                                ; LOE ebx ebp esi edi
$B36$33:                        ; Preds $B36$32
$LN718:
        lea       edx, DWORD PTR [esp]                          ;455.12
$LN719:
        push      OFFSET FLAT: ??_C@_0P@A@roms?2plus2?4rom?$AA@ ;455.4
        push      ebp                                           ;455.4
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$CFs?$AA@        ;455.4
        push      edx                                           ;455.4
        call      _sprintf                                      ;455.4
                                ; LOE ebx
$B36$34:                        ; Preds $B36$33
$LN720:
        lea       eax, DWORD PTR [esp+16]                       ;456.14
$LN721:
        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;456.23
        push      eax                                           ;456.23
$LN722:
        call      _fopen                                        ;456.8
                                ; LOE eax ebx
$B36$97:                        ; Preds $B36$34
        add       esp, 24                                       ;456.8
        mov       edi, eax                                      ;456.8
                                ; LOE ebx edi
$B36$35:                        ; Preds $B36$97
$LN723:
        test      edi, edi                                      ;457.4
        je        $B36$60       ; Prob 4%                       ;457.4
                                ; LOE ebx edi
$B36$36:                        ; Preds $B36$107 $B36$35
$LN724:
        xor       esi, esi                                      ;458.9
        lea       ebp, DWORD PTR [ebx+136]                      ;458.9
        
                                ; LOE ebx ebp esi edi
$B36$37:                        ; Preds $B36$39 $B36$36
$LN725:
        push      16384                                         ;460.50
$LN726:
        call      _malloc                                       ;460.43
                                ; LOE eax ebx ebp esi edi
$B36$38:                        ; Preds $B36$37
$LN727:
        mov       DWORD PTR [ebp+4], 2                          ;461.5
$LN728:
        push      edi                                           ;456.8
$LN729:
        mov       DWORD PTR [ebp+8], eax                        ;460.5
$LN730:
        push      1                                             ;456.8
        push      16384                                         ;456.8
        push      eax                                           ;456.8
$LN731:
        call      _fread                                        ;462.5
                                ; LOE ebx ebp esi edi
$B36$99:                        ; Preds $B36$38
        add       esp, 20                                       ;462.5
                                ; LOE ebx ebp esi edi
$B36$39:                        ; Preds $B36$99
$LN732:
        mov       DWORD PTR [ebp], esi                          ;463.5
$LN733:
        add       ebp, 12                                       ;458.23
        add       esi, 1                                        ;458.23
$LN734:
        cmp       esi, 2                                        ;458.4
        jl        $B36$37       ; Prob 50%                      ;458.4
                                ; LOE ebx ebp esi edi
$B36$40:                        ; Preds $B36$39
$LN735:
        push      edi                                           ;456.8
$LN736:
        call      _fclose                                       ;465.4
                                ; LOE ebx
$B36$100:                       ; Preds $B36$40
        pop       ecx                                           ;465.4
                                ; LOE ebx
$B36$41:                        ; Preds $B36$100
$LN737:
        mov       DWORD PTR [ebx+200], 14364                    ;469.4
        mov       ebp, 3546900                                  ;
$LN738:
        xor       eax, eax                                      ;466.4
$LN739:
        mov       DWORD PTR [ebx+196], 63                       ;470.4
$LN740:
        mov       DWORD PTR [ebx+168], eax                      ;466.4
$LN741:
        mov       DWORD PTR [ebx+180], eax                      ;467.4
$LN742:
        mov       DWORD PTR [ebx+204], 228                      ;471.4
$LN743:
        mov       DWORD PTR [ebx+208], 70908                    ;472.4
$LN744:
        mov       DWORD PTR [ebx+212], 311                      ;473.4
$LN745:
        mov       DWORD PTR [ebx+20], 3546900                   ;474.4
        jmp       $B36$57       ; Prob 100%                     ;474.4
                                ; LOE ebx ebp
$B36$42:                        ; Preds $B36$6
$LN746:
        xor       edi, edi                                      ;418.9
        lea       esi, DWORD PTR [ebx+40]                       ;418.9
        
                                ; LOE ebx ebp esi edi
$B36$43:                        ; Preds $B36$47 $B36$42
$LN747:
        push      1                                             ;420.57
        push      16384                                         ;420.57
$LN748:
        call      _calloc                                       ;420.43
                                ; LOE eax ebx ebp esi edi
$B36$101:                       ; Preds $B36$43
        add       esp, 8                                        ;420.43
                                ; LOE eax ebx ebp esi edi
$B36$44:                        ; Preds $B36$101
$LN749:
        mov       DWORD PTR [esi+8], eax                        ;420.5
$LN750:
        test      edi, 1                                        ;421.28
        je        $B36$46       ; Prob 60%                      ;421.28
                                ; LOE ebx ebp esi edi
$B36$45:                        ; Preds $B36$44
        mov       edx, 1                                        ;421.28
        jmp       $B36$47       ; Prob 100%                     ;421.28
        ALIGN     4
                                ; LOE edx ebx ebp esi edi
$B36$46:                        ; Preds $B36$44
        xor       edx, edx                                      ;421.28
                                ; LOE edx ebx ebp esi edi
$B36$47:                        ; Preds $B36$45 $B36$46
$LN751:
        mov       DWORD PTR [esi+4], edx                        ;421.5
$LN752:
        mov       DWORD PTR [esi], edi                          ;422.5
$LN753:
        add       esi, 12                                       ;418.23
        add       edi, 1                                        ;418.23
$LN754:
        cmp       edi, 8                                        ;418.4
        jl        $B36$43       ; Prob 87%                      ;418.4
                                ; LOE ebx ebp esi edi
$B36$48:                        ; Preds $B36$47
$LN755:
        lea       edx, DWORD PTR [esp]                          ;425.12
$LN756:
        push      OFFSET FLAT: ??_C@_0N@A@roms?2128?4rom?$AA@   ;425.4
        push      ebp                                           ;425.4
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$CFs?$AA@        ;425.4
        push      edx                                           ;425.4
        call      _sprintf                                      ;425.4
                                ; LOE ebx
$B36$49:                        ; Preds $B36$48
$LN757:
        lea       eax, DWORD PTR [esp+16]                       ;426.14
$LN758:
        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;426.23
        push      eax                                           ;426.23
$LN759:
        call      _fopen                                        ;426.8
                                ; LOE eax ebx
$B36$102:                       ; Preds $B36$49
        add       esp, 24                                       ;426.8
        mov       edi, eax                                      ;426.8
                                ; LOE ebx edi
$B36$50:                        ; Preds $B36$102
$LN760:
        test      edi, edi                                      ;427.4
        je        $B36$61       ; Prob 4%                       ;427.4
                                ; LOE ebx edi
$B36$51:                        ; Preds $B36$108 $B36$50
$LN761:
        xor       esi, esi                                      ;428.9
        lea       ebp, DWORD PTR [ebx+136]                      ;428.9
        
                                ; LOE ebx ebp esi edi
$B36$52:                        ; Preds $B36$54 $B36$51
$LN762:
        push      16384                                         ;430.50
$LN763:
        call      _malloc                                       ;430.43
                                ; LOE eax ebx ebp esi edi
$B36$53:                        ; Preds $B36$52
$LN764:
        push      edi                                           ;426.8
        push      1                                             ;426.8
$LN765:
        mov       DWORD PTR [ebp+8], eax                        ;430.5
$LN766:
        push      16384                                         ;426.8
        push      eax                                           ;426.8
$LN767:
        call      _fread                                        ;431.5
                                ; LOE ebx ebp esi edi
$B36$104:                       ; Preds $B36$53
        add       esp, 20                                       ;431.5
                                ; LOE ebx ebp esi edi
$B36$54:                        ; Preds $B36$104
$LN768:
        mov       DWORD PTR [ebp+4], 2                          ;432.5
$LN769:
        mov       DWORD PTR [ebp], esi                          ;433.5
$LN770:
        add       ebp, 12                                       ;428.23
        add       esi, 1                                        ;428.23
$LN771:
        cmp       esi, 2                                        ;428.4
        jl        $B36$52       ; Prob 50%                      ;428.4
                                ; LOE ebx ebp esi edi
$B36$55:                        ; Preds $B36$54
$LN772:
        push      edi                                           ;426.8
$LN773:
        call      _fclose                                       ;435.4
                                ; LOE ebx
$B36$105:                       ; Preds $B36$55
        pop       ecx                                           ;435.4
                                ; LOE ebx
$B36$56:                        ; Preds $B36$105
$LN774:
        mov       DWORD PTR [ebx+200], 14364                    ;439.4
        mov       ebp, 3546900                                  ;
$LN775:
        xor       eax, eax                                      ;436.4
$LN776:
        mov       DWORD PTR [ebx+196], 63                       ;440.4
$LN777:
        mov       DWORD PTR [ebx+168], eax                      ;436.4
$LN778:
        mov       DWORD PTR [ebx+180], eax                      ;437.4
$LN779:
        mov       DWORD PTR [ebx+204], 228                      ;441.4
$LN780:
        mov       DWORD PTR [ebx+208], 70908                    ;442.4
$LN781:
        mov       DWORD PTR [ebx+212], 311                      ;443.4
$LN782:
        mov       DWORD PTR [ebx+20], 3546900                   ;444.4
                                ; LOE ebx ebp
$B36$57:                        ; Preds $B36$84 $B36$74 $B36$56 $B36$41 $B36$26
                                ;       $B36$24
$LN783:
        mov       eax, 797831567                                ;510.21
        imul      ebp                                           ;510.21
        sar       ebp, 31                                       ;510.21
$LN784:

;;; 	ear_timer = 0;

        xor       esi, esi                                      ;511.2
$LN785:
        sar       edx, 13                                       ;510.21
        sub       edx, ebp                                      ;510.21
$LN786:
        mov       DWORD PTR [ebx+216], edx                      ;510.2
$LN787:
        mov       DWORD PTR [ebx+224], esi                      ;511.2
$LN788:

;;; 
;;; 	ay_timer = ay_countdown = 1000;

        mov       ebp, 1000                                     ;513.13
        mov       DWORD PTR [ebx+240], ebp                      ;513.13
$LN789:
        mov       DWORD PTR [ebx+236], ebp                      ;513.2
$LN790:

;;; 
;;; 	frame_timer = 0;

        mov       DWORD PTR [ebx+232], esi                      ;515.2
$LN791:

;;; 	interrupt_timer = 0;

        mov       DWORD PTR [ebx+228], esi                      ;516.2
$LN792:

;;; 	cycle = 0;

        mov       DWORD PTR [ebx+12], esi                       ;517.2
$LN793:

;;; 
;;; 	reset_machine();

        mov       ecx, ebx                                      ;519.2
        call      ?reset_machine@MACHINE@@QAEXXZ                ;519.2
                                ; LOE
$B36$58:                        ; Preds $B36$57
$LN794:

;;; 
;;; }

        add       esp, 260                                      ;521.1
        pop       ebx                                           ;521.1
        pop       ebp                                           ;521.1
        pop       esi                                           ;521.1
        pop       edi                                           ;521.1
        ret                                                     ;521.1
                                ; LOE
$B36$59:                        ; Preds $B36$18                 ; Infreq
$LN795:
        push      488                                           ;488.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;488.4
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;488.4
        call      __assert                                      ;488.4
                                ; LOE ebx edi
$B36$106:                       ; Preds $B36$59                 ; Infreq
        add       esp, 12                                       ;488.4
        jmp       $B36$19       ; Prob 100%                     ;488.4
                                ; LOE ebx edi
$B36$60:                        ; Preds $B36$35                 ; Infreq
$LN796:
        push      457                                           ;457.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;457.4
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;457.4
        call      __assert                                      ;457.4
                                ; LOE ebx edi
$B36$107:                       ; Preds $B36$60                 ; Infreq
        add       esp, 12                                       ;457.4
        jmp       $B36$36       ; Prob 100%                     ;457.4
                                ; LOE ebx edi
$B36$61:                        ; Preds $B36$50                 ; Infreq
$LN797:
        push      427                                           ;427.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;427.4
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;427.4
        call      __assert                                      ;427.4
                                ; LOE ebx edi
$B36$108:                       ; Preds $B36$61                 ; Infreq
        add       esp, 12                                       ;427.4
        jmp       $B36$51       ; Prob 100%                     ;427.4
                                ; LOE ebx edi
$B36$62:                        ; Preds $B36$5                  ; Infreq
$LN798:
        xor       edi, edi                                      ;387.9
        lea       esi, DWORD PTR [ebx+40]                       ;387.9
        
                                ; LOE ebx ebp esi edi
$B36$63:                        ; Preds $B36$67 $B36$62         ; Infreq
$LN799:
        push      1                                             ;389.57
        push      16384                                         ;389.57
$LN800:
        call      _calloc                                       ;389.43
                                ; LOE eax ebx ebp esi edi
$B36$109:                       ; Preds $B36$63                 ; Infreq
        add       esp, 8                                        ;389.43
                                ; LOE eax ebx ebp esi edi
$B36$64:                        ; Preds $B36$109                ; Infreq
$LN801:
        mov       DWORD PTR [esi+8], eax                        ;389.5
$LN802:
        test      edi, edi                                      ;390.29
        jne       $B36$66       ; Prob 50%                      ;390.29
                                ; LOE ebx ebp esi edi
$B36$65:                        ; Preds $B36$64                 ; Infreq
        mov       edx, 1                                        ;390.29
        jmp       $B36$67       ; Prob 100%                     ;390.29
        ALIGN     4
                                ; LOE edx ebx ebp esi edi
$B36$66:                        ; Preds $B36$64                 ; Infreq
        xor       edx, edx                                      ;390.29
                                ; LOE edx ebx ebp esi edi
$B36$67:                        ; Preds $B36$65 $B36$66         ; Infreq
$LN803:
        mov       DWORD PTR [esi+4], edx                        ;390.5
$LN804:
        mov       DWORD PTR [esi], edi                          ;391.5
$LN805:
        add       esi, 12                                       ;387.23
        add       edi, 1                                        ;387.23
$LN806:
        cmp       edi, 3                                        ;387.4
        jl        $B36$63       ; Prob 66%                      ;387.4
                                ; LOE ebx ebp esi edi
$B36$68:                        ; Preds $B36$67                 ; Infreq
$LN807:
        push      16384                                         ;396.49
$LN808:
        xor       edx, edx                                      ;394.5
        mov       DWORD PTR [ebx+84], edx                       ;394.5
        mov       DWORD PTR [ebx+96], edx                       ;394.5
        mov       DWORD PTR [ebx+108], edx                      ;394.5
        mov       DWORD PTR [ebx+120], edx                      ;394.5
        mov       DWORD PTR [ebx+132], edx                      ;394.5
$LN809:
        call      _malloc                                       ;396.42
                                ; LOE eax ebx ebp
$B36$69:                        ; Preds $B36$68                 ; Infreq
$LN810:
        mov       DWORD PTR [ebx+140], 2                        ;397.4
$LN811:
        lea       edx, DWORD PTR [esp+4]                        ;398.12
$LN812:
        mov       DWORD PTR [ebx+144], eax                      ;396.4
$LN813:
        push      OFFSET FLAT: ??_C@_0M@A@roms?248?4rom?$AA@    ;398.4
        push      ebp                                           ;398.4
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$CFs?$AA@        ;398.4
        push      edx                                           ;398.4
        call      _sprintf                                      ;398.4
                                ; LOE ebx
$B36$70:                        ; Preds $B36$69                 ; Infreq
$LN814:
        lea       eax, DWORD PTR [esp+20]                       ;399.14
$LN815:
        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;399.23
        push      eax                                           ;399.23
$LN816:
        call      _fopen                                        ;399.8
                                ; LOE eax ebx
$B36$111:                       ; Preds $B36$70                 ; Infreq
        add       esp, 28                                       ;399.8
        mov       ebp, eax                                      ;399.8
                                ; LOE ebx ebp
$B36$71:                        ; Preds $B36$111                ; Infreq
$LN817:
        test      ebp, ebp                                      ;400.4
        je        $B36$75       ; Prob 4%                       ;400.4
                                ; LOE ebx ebp
$B36$72:                        ; Preds $B36$113 $B36$71        ; Infreq
$LN818:
        push      ebp                                           ;399.8
        push      1                                             ;399.8
        push      16384                                         ;399.8
        push      DWORD PTR [ebx+144]                           ;399.8
$LN819:
        call      _fread                                        ;401.4
                                ; LOE ebx ebp
$B36$73:                        ; Preds $B36$72                 ; Infreq
$LN820:
        push      ebp                                           ;399.8
$LN821:
        call      _fclose                                       ;402.4
                                ; LOE ebx
$B36$112:                       ; Preds $B36$73                 ; Infreq
        add       esp, 20                                       ;402.4
                                ; LOE ebx
$B36$74:                        ; Preds $B36$112                ; Infreq
$LN822:
        mov       DWORD PTR [ebx+200], 14336                    ;409.4
        mov       ebp, 3500000                                  ;
$LN823:
        xor       eax, eax                                      ;403.4
$LN824:
        mov       DWORD PTR [ebx+196], 64                       ;410.4
$LN825:
        mov       DWORD PTR [ebx+136], eax                      ;403.4
$LN826:
        mov       DWORD PTR [ebx+156], eax                      ;405.4
$LN827:
        mov       DWORD PTR [ebx+168], eax                      ;406.4
$LN828:
        mov       DWORD PTR [ebx+204], 224                      ;411.4
$LN829:
        mov       DWORD PTR [ebx+180], eax                      ;407.4
$LN830:
        mov       DWORD PTR [ebx+208], 69888                    ;412.4
$LN831:
        mov       DWORD PTR [ebx+212], 312                      ;413.4
$LN832:
        mov       DWORD PTR [ebx+20], 3500000                   ;414.4
        jmp       $B36$57       ; Prob 100%                     ;414.4
                                ; LOE ebx ebp
$B36$75:                        ; Preds $B36$71                 ; Infreq
$LN833:
        push      400                                           ;400.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;400.4
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;400.4
        call      __assert                                      ;400.4
                                ; LOE ebx ebp
$B36$113:                       ; Preds $B36$75                 ; Infreq
        add       esp, 12                                       ;400.4
        jmp       $B36$72       ; Prob 100%                     ;400.4
                                ; LOE ebx ebp
$B36$76:                        ; Preds $B36$4                  ; Infreq
$LN834:
        push      1                                             ;353.57
        push      16384                                         ;353.57
$LN835:
        call      _calloc                                       ;353.43
                                ; LOE eax ebx ebp
$B36$77:                        ; Preds $B36$76                 ; Infreq
$LN836:
        mov       DWORD PTR [ebx+44], 1                         ;354.5
$LN837:
        push      16384                                         ;360.49
$LN838:
        mov       DWORD PTR [ebx+48], eax                       ;353.5
$LN839:
        xor       edx, edx                                      ;355.5
        mov       DWORD PTR [ebx+40], edx                       ;355.5
$LN840:
        mov       DWORD PTR [ebx+60], edx                       ;358.5
        mov       DWORD PTR [ebx+72], edx                       ;358.5
        mov       DWORD PTR [ebx+84], edx                       ;358.5
        mov       DWORD PTR [ebx+96], edx                       ;358.5
        mov       DWORD PTR [ebx+108], edx                      ;358.5
        mov       DWORD PTR [ebx+120], edx                      ;358.5
        mov       DWORD PTR [ebx+132], edx                      ;358.5
$LN841:
        call      _malloc                                       ;360.42
                                ; LOE eax ebx ebp
$B36$78:                        ; Preds $B36$77                 ; Infreq
$LN842:
        mov       DWORD PTR [ebx+140], 2                        ;361.4
$LN843:
        lea       edx, DWORD PTR [esp+12]                       ;362.12
$LN844:
        mov       DWORD PTR [ebx+144], eax                      ;360.4
$LN845:
        push      OFFSET FLAT: ??_C@_0M@A@roms?248?4rom?$AA@    ;362.4
        push      ebp                                           ;362.4
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$CFs?$AA@        ;362.4
        push      edx                                           ;362.4
        call      _sprintf                                      ;362.4
                                ; LOE ebx
$B36$79:                        ; Preds $B36$78                 ; Infreq
$LN846:
        lea       eax, DWORD PTR [esp+28]                       ;363.14
$LN847:
        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;363.23
        push      eax                                           ;363.23
$LN848:
        call      _fopen                                        ;363.8
                                ; LOE eax ebx
$B36$116:                       ; Preds $B36$79                 ; Infreq
        add       esp, 36                                       ;363.8
        mov       ebp, eax                                      ;363.8
                                ; LOE ebx ebp
$B36$80:                        ; Preds $B36$116                ; Infreq
$LN849:
        test      ebp, ebp                                      ;364.4
        je        $B36$85       ; Prob 4%                       ;364.4
                                ; LOE ebx ebp
$B36$81:                        ; Preds $B36$118 $B36$80        ; Infreq
$LN850:
        push      ebp                                           ;363.8
        push      1                                             ;363.8
        push      16384                                         ;363.8
        push      DWORD PTR [ebx+144]                           ;363.8
$LN851:
        call      _fread                                        ;365.4
                                ; LOE ebx ebp
$B36$82:                        ; Preds $B36$81                 ; Infreq
$LN852:
        push      ebp                                           ;363.8
$LN853:
        call      _fclose                                       ;366.4
                                ; LOE ebx
$B36$83:                        ; Preds $B36$82                 ; Infreq
$LN854:
        mov       DWORD PTR [ebx+200], 14336                    ;373.4
$LN855:
        push      1                                             ;380.53
$LN856:
        xor       eax, eax                                      ;367.4
$LN857:
        mov       DWORD PTR [ebx+196], 64                       ;374.4
$LN858:
        push      16384                                         ;380.53
$LN859:
        mov       DWORD PTR [ebx+136], eax                      ;367.4
$LN860:
        mov       DWORD PTR [ebx+204], 224                      ;375.4
$LN861:
        mov       DWORD PTR [ebx+156], eax                      ;369.4
$LN862:
        mov       DWORD PTR [ebx+168], eax                      ;370.4
$LN863:
        mov       DWORD PTR [ebx+180], eax                      ;371.4
$LN864:
        mov       DWORD PTR [ebx+208], 69888                    ;376.4
$LN865:
        mov       DWORD PTR [ebx+212], 312                      ;377.4
$LN866:
        mov       DWORD PTR [ebx+20], 3500000                   ;378.4
$LN867:
        call      _calloc                                       ;380.39
                                ; LOE eax ebx
$B36$117:                       ; Preds $B36$83                 ; Infreq
        add       esp, 28                                       ;380.39
                                ; LOE eax ebx
$B36$84:                        ; Preds $B36$117                ; Infreq
$LN868:
        mov       ebp, DWORD PTR [ebx+20]                       ;510.14
$LN869:
        mov       DWORD PTR [ebx+184], -1                       ;381.4
$LN870:
        mov       DWORD PTR [ebx+192], eax                      ;380.4
$LN871:
        mov       DWORD PTR [ebx+188], 2                        ;382.4
        jmp       $B36$57       ; Prob 100%                     ;382.4
                                ; LOE ebx ebp
$B36$85:                        ; Preds $B36$80                 ; Infreq
$LN872:
        push      364                                           ;364.4
        push      OFFSET FLAT: ??_C@_0O@A@?4?2machine?4cpp?$AA@ ;364.4
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;364.4
        call      __assert                                      ;364.4
                                ; LOE ebx ebp
$B36$118:                       ; Preds $B36$85                 ; Infreq
        add       esp, 12                                       ;364.4
        jmp       $B36$81       ; Prob 100%                     ;364.4
        ALIGN     4
                                ; LOE ebx ebp
; mark_end;
?init_machine@MACHINE@@AAEXXZ ENDP
.LN?init_machine@MACHINE@@AAEXXZ:
;?init_machine@MACHINE@@AAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?init_machine@MACHINE@@AAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reinit_machine@MACHINE@@QAEXH@Z
; -- Begin  ?reinit_machine@MACHINE@@QAEXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?reinit_machine@MACHINE@@QAEXH@Z

?reinit_machine@MACHINE@@QAEXH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(type): 8 + esp
$B37$1:                         ; Preds $B37$0

;;; {

$LN873:
        push      edi                                           ;317.1
        mov       edi, ecx                                      ;317.1
$LN874:

;;; 	kill_machine();

        mov       ecx, edi                                      ;318.2
        call      ?kill_machine@MACHINE@@AAEXXZ                 ;318.2
                                ; LOE ebx ebp esi edi
$B37$2:                         ; Preds $B37$1
$LN875:

;;; 	machine_id = type;

        mov       eax, DWORD PTR [esp+8]                        ;319.2
        mov       DWORD PTR [edi+4], eax                        ;319.2
$LN876:

;;; 	init_machine();

        mov       ecx, edi                                      ;320.2
        call      ?init_machine@MACHINE@@AAEXXZ                 ;320.2
                                ; LOE ebx ebp esi
$B37$3:                         ; Preds $B37$2

;;; }

$LN877:
        pop       edi                                           ;321.1
        ret       4                                             ;321.1
        ALIGN     4
                                ; LOE
; mark_end;
?reinit_machine@MACHINE@@QAEXH@Z ENDP
.LN?reinit_machine@MACHINE@@QAEXH@Z:
;?reinit_machine@MACHINE@@QAEXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reinit_machine@MACHINE@@QAEXH@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?rom@@4EA	DB 1 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?emu_run@@4_NA	DB	1
_DATA	ENDS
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
;	COMDAT ??_C@_0O@A@?4?2machine?4cpp?$AA@
;??_C@_0O@A@?4?2machine?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?4?2machine?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2machine?4cpp?$AA@
??_C@_0O@A@?4?2machine?4cpp?$AA@	DB	46
	DB	92
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0O@A@?4?2machine?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@roms?248?4rom?$AA@
;??_C@_0M@A@roms?248?4rom?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@roms?248?4rom?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@roms?248?4rom?$AA@
??_C@_0M@A@roms?248?4rom?$AA@	DB	114
	DB	111
	DB	109
	DB	115
	DB	92
	DB	52
	DB	56
	DB	46
	DB	114
	DB	111
	DB	109
	DB	0
;??_C@_0M@A@roms?248?4rom?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@roms?2128?4rom?$AA@
;??_C@_0N@A@roms?2128?4rom?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@roms?2128?4rom?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@roms?2128?4rom?$AA@
??_C@_0N@A@roms?2128?4rom?$AA@	DB	114
	DB	111
	DB	109
	DB	115
	DB	92
	DB	49
	DB	50
	DB	56
	DB	46
	DB	114
	DB	111
	DB	109
	DB	0
;??_C@_0N@A@roms?2128?4rom?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@roms?2plus2?4rom?$AA@
;??_C@_0P@A@roms?2plus2?4rom?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@roms?2plus2?4rom?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@roms?2plus2?4rom?$AA@
??_C@_0P@A@roms?2plus2?4rom?$AA@	DB	114
	DB	111
	DB	109
	DB	115
	DB	92
	DB	112
	DB	108
	DB	117
	DB	115
	DB	50
	DB	46
	DB	114
	DB	111
	DB	109
	DB	0
;??_C@_0P@A@roms?2plus2?4rom?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@roms?2plus3?4rom?$AA@
;??_C@_0P@A@roms?2plus3?4rom?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@roms?2plus3?4rom?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@roms?2plus3?4rom?$AA@
??_C@_0P@A@roms?2plus3?4rom?$AA@	DB	114
	DB	111
	DB	109
	DB	115
	DB	92
	DB	112
	DB	108
	DB	117
	DB	115
	DB	51
	DB	46
	DB	114
	DB	111
	DB	109
	DB	0
;??_C@_0P@A@roms?2plus3?4rom?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?2?$AA@
;??_C@_01A@?2?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@?2?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?2?$AA@
??_C@_01A@?2?$AA@	DB	92
	DB	0
;??_C@_01A@?2?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?$CFs?$AA@
;??_C@_04A@?$CFs?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?$CFs?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?$CFs?$AA@
??_C@_04A@?$CFs?$CFs?$AA@	DB	37
	DB	115
	DB	37
	DB	115
	DB	0
;??_C@_04A@?$CFs?$CFs?$AA@	ENDS
_RDATA	ENDS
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
;	COMDAT ??_C@_0M@A@cycles_used?$AA@
;??_C@_0M@A@cycles_used?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@cycles_used?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@cycles_used?$AA@
??_C@_0M@A@cycles_used?$AA@	DB	99
	DB	121
	DB	99
	DB	108
	DB	101
	DB	115
	DB	95
	DB	117
	DB	115
	DB	101
	DB	100
	DB	0
;??_C@_0M@A@cycles_used?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__Sleep@4:BYTE
EXTRN	?cycles_used@@3IA:BYTE
EXTRN	?tape_cycles@@3IA:BYTE
EXTRN	?tape_cycles_adjust@@3IA:BYTE
EXTRN	?ay_cycles@@3IA:BYTE
EXTRN	?speckeys@@3PAEA:BYTE
EXTRN	?kempston_keys@@3EA:BYTE
_DATA	ENDS
EXTRN	?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z:PROC
EXTRN	?dirty_whole_screen@ZXSCREEN@@QAEXXZ:PROC
EXTRN	?repaint_screen@ZXSCREEN@@QAEXI@Z:PROC
EXTRN	?dirty_screen@ZXSCREEN@@QAEXIG@Z:PROC
EXTRN	?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z:PROC
EXTRN	?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z:PROC
EXTRN	??1ZXSCREEN@@QAE@XZ:PROC
EXTRN	??0ZXSCREEN@@QAE@XZ:PROC
EXTRN	?get_next_bit@TAPE@@QAEEI@Z:PROC
EXTRN	?stop_tape@TAPE@@QAEXXZ:PROC
EXTRN	?start_tape@TAPE@@QAEXXZ:PROC
EXTRN	??1TAPE@@QAE@XZ:PROC
; mark_proc_addr_taken ?emulation@@YGIPAX@Z;
EXTRN	?update_display@@YAXXZ:PROC
EXTRN	?check_breakpoints@@YAHXZ:PROC
EXTRN	?mark_type@@YAXGH@Z:PROC
EXTRN	?do_stats@@YAXHE@Z:PROC
EXTRN	?pc_trace@@YAXG@Z:PROC
EXTRN	?AY_update@@YAXH@Z:PROC
EXTRN	?AY_read_data@@YAEXZ:PROC
EXTRN	?AY_data@@YAXE@Z:PROC
EXTRN	?AY_reg@@YAXE@Z:PROC
EXTRN	?add_click@@YAXE@Z:PROC
EXTRN	?get_working_folder@@YAPADXZ:PROC
EXTRN	?set_rom_menu@@YAXH@Z:PROC
EXTRN	?disassemble_plain@@YAXXZ:PROC
EXTRN	?interrupt@@YAXXZ:PROC
EXTRN	?execute@@YAXE@Z:PROC
EXTRN	?incr@@YAXXZ:PROC
EXTRN	?setr@@YAXE@Z:PROC
EXTRN	?get_regs@@YAPAUREG_PACK@@XZ:PROC
EXTRN	__assert:PROC
EXTRN	__beginthreadex:PROC
EXTRN	_sprintf:PROC
EXTRN	_fread:PROC
EXTRN	_fopen:PROC
EXTRN	_fclose:PROC
EXTRN	_malloc:PROC
EXTRN	_free:PROC
EXTRN	_calloc:PROC
EXTRN	??3@YAXPAX@Z:PROC
EXTRN	??2@YAPAXI@Z:PROC
EXTRN	??_EZXSCREEN@@QAEPAXI@Z:PROC

EXTRN	??_ETAPE@@QAEPAXI@Z:PROC

	END
