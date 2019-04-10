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
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_shutdown@@YAXXZ
; -- Begin  ?AY_shutdown@@YAXXZ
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
	PUBLIC ?AY_shutdown@@YAXXZ

?AY_shutdown@@YAXXZ	PROC NEAR
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:

;;; }

$LN2:
        ret                                                     ;123.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_shutdown@@YAXXZ ENDP
.LN?AY_shutdown@@YAXXZ:
;?AY_shutdown@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_shutdown@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg@@YAXE@Z
; -- Begin  ?AY_reg@@YAXE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?AY_reg@@YAXE@Z

?AY_reg@@YAXE@Z	PROC NEAR
; parameter 1(reg): 4 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN3:
$LN4:
        movzx     eax, BYTE PTR [esp+4]                         ;128.6
$LN5:

;;; 	curr_reg = reg;
;;; 	curr_fn = AY_data_fn[curr_reg];

        mov       edx, DWORD PTR ?AY_data_fn@@4QBQ6AXXZB[0+eax*4] ;131.12
$LN6:
        mov       BYTE PTR ?curr_reg@@4EA, al                   ;130.2
$LN7:
        mov       DWORD PTR ?curr_fn@@4P6AXXZA, edx             ;131.2

;;; }

$LN8:
        ret                                                     ;132.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_reg@@YAXE@Z ENDP
.LN?AY_reg@@YAXE@Z:
;?AY_reg@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_data@@YAXE@Z
; -- Begin  ?AY_data@@YAXE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?AY_data@@YAXE@Z

?AY_data@@YAXE@Z	PROC NEAR
; parameter 1(data): 4 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN9:
$LN10:
        movzx     eax, BYTE PTR [esp+4]                         ;137.6
$LN11:

;;; 	ay_state.reg[curr_reg] = data;

        movzx     edx, BYTE PTR ?curr_reg@@4EA                  ;139.23
$LN12:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A[edx], al    ;139.2
$LN13:

;;; 	curr_fn();

        call      DWORD PTR ?curr_fn@@4P6AXXZA                  ;140.2
                                ; LOE ebx ebp esi edi
$B3$2:                          ; Preds $B3$1

;;; }

$LN14:
        ret                                                     ;141.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_data@@YAXE@Z ENDP
.LN?AY_data@@YAXE@Z:
;?AY_data@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_data@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_read_data@@YAEXZ
; -- Begin  ?AY_read_data@@YAEXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?AY_read_data@@YAEXZ

?AY_read_data@@YAEXZ	PROC NEAR
$B4$1:                          ; Preds $B4$0

;;; {

$LN15:
$LN16:

;;; 	return ay_state.reg[curr_reg];

        movzx     edx, BYTE PTR ?curr_reg@@4EA                  ;148.30
$LN17:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A[edx]   ;148.9
        ret                                                     ;148.9
        ALIGN     4
                                ; LOE
; mark_end;
?AY_read_data@@YAEXZ ENDP
.LN?AY_read_data@@YAEXZ:
;?AY_read_data@@YAEXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_read_data@@YAEXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg0@@YAXXZ
; -- Begin  ?AY_reg0@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg0@@YAXXZ	PROC NEAR PRIVATE
$B5$1:                          ; Preds $B5$0

;;; {

$LN18:
$LN19:

;;; 	update_pitch(CHANNEL_A);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A        ;198.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+1      ;198.2
        shl       eax, 8                                        ;198.2
        add       edx, eax                                      ;198.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;198.2
        je        $B5$4         ; Prob 38%                      ;198.2
                                ; LOE eax edx ebx ebp esi edi
$B5$3:                          ; Preds $B5$1
        imul      eax, edx                                      ;198.2
                                ; LOE eax ebx ebp esi edi
$B5$4:                          ; Preds $B5$1 $B5$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+36    ;198.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+16    ;198.2
        add       edx, eax                                      ;198.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+16, eax    ;198.2
        test      edx, edx                                      ;198.2
        jle       $B5$7         ; Prob 16%                      ;198.2
                                ; LOE edx ebx ebp esi edi
$B5$5:                          ; Preds $B5$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, edx    ;198.2
                                ; LOE ebx ebp esi edi
$B5$6:                          ; Preds $B5$5

;;; }

$LN20:
        ret                                                     ;199.1
                                ; LOE
$B5$7:                          ; Preds $B5$4                   ; Infreq
$LN21:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, 1      ;198.2
        ret                                                     ;198.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg0@@YAXXZ ENDP
.LN?AY_reg0@@YAXXZ:
;?AY_reg0@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg0@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg1@@YAXXZ
; -- Begin  ?AY_reg1@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg1@@YAXXZ	PROC NEAR PRIVATE
$B6$1:                          ; Preds $B6$0

;;; {

$LN22:
$LN23:

;;; 	ay_state.reg[CHANNEL_A] &= 0xf;

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A        ;204.2
$LN24:

;;; 	update_pitch(CHANNEL_A);

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+1      ;205.2
$LN25:
        and       edx, 15                                       ;204.2
$LN26:
        shl       eax, 8                                        ;205.2
$LN27:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A, dl         ;204.2
$LN28:
        add       edx, eax                                      ;205.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;205.2
        je        $B6$4         ; Prob 38%                      ;205.2
                                ; LOE eax edx ebx ebp esi edi
$B6$3:                          ; Preds $B6$1
        imul      eax, edx                                      ;205.2
                                ; LOE eax ebx ebp esi edi
$B6$4:                          ; Preds $B6$1 $B6$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+36    ;205.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+16    ;205.2
        add       edx, eax                                      ;205.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+16, eax    ;205.2
        test      edx, edx                                      ;205.2
        jle       $B6$7         ; Prob 16%                      ;205.2
                                ; LOE edx ebx ebp esi edi
$B6$5:                          ; Preds $B6$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, edx    ;205.2
                                ; LOE ebx ebp esi edi
$B6$6:                          ; Preds $B6$5

;;; }

$LN29:
        ret                                                     ;206.1
                                ; LOE
$B6$7:                          ; Preds $B6$4                   ; Infreq
$LN30:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, 1      ;205.2
        ret                                                     ;205.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg1@@YAXXZ ENDP
.LN?AY_reg1@@YAXXZ:
;?AY_reg1@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg1@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg2@@YAXXZ
; -- Begin  ?AY_reg2@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg2@@YAXXZ	PROC NEAR PRIVATE
$B7$1:                          ; Preds $B7$0

;;; {

$LN31:
$LN32:

;;; 	update_pitch(CHANNEL_B);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+2      ;211.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+3      ;211.2
        shl       eax, 8                                        ;211.2
        add       edx, eax                                      ;211.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;211.2
        je        $B7$4         ; Prob 38%                      ;211.2
                                ; LOE eax edx ebx ebp esi edi
$B7$3:                          ; Preds $B7$1
        imul      eax, edx                                      ;211.2
                                ; LOE eax ebx ebp esi edi
$B7$4:                          ; Preds $B7$1 $B7$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;211.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+20    ;211.2
        add       edx, eax                                      ;211.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+20, eax    ;211.2
        test      edx, edx                                      ;211.2
        jle       $B7$7         ; Prob 16%                      ;211.2
                                ; LOE edx ebx ebp esi edi
$B7$5:                          ; Preds $B7$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, edx    ;211.2
                                ; LOE ebx ebp esi edi
$B7$6:                          ; Preds $B7$5

;;; }

$LN33:
        ret                                                     ;212.1
                                ; LOE
$B7$7:                          ; Preds $B7$4                   ; Infreq
$LN34:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, 1      ;211.2
        ret                                                     ;211.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg2@@YAXXZ ENDP
.LN?AY_reg2@@YAXXZ:
;?AY_reg2@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg2@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg3@@YAXXZ
; -- Begin  ?AY_reg3@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg3@@YAXXZ	PROC NEAR PRIVATE
$B8$1:                          ; Preds $B8$0

;;; {

$LN35:
$LN36:

;;; 	ay_state.reg[CHANNEL_B] &= 0xf;

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+1      ;217.2
$LN37:

;;; 	update_pitch(CHANNEL_B);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+3      ;218.2
$LN38:
        and       eax, 15                                       ;217.2
$LN39:
        shl       edx, 8                                        ;218.2
$LN40:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+1, al       ;217.2
$LN41:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+2      ;218.2
        add       eax, edx                                      ;218.2
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;218.2
        je        $B8$4         ; Prob 38%                      ;218.2
                                ; LOE eax edx ebx ebp esi edi
$B8$3:                          ; Preds $B8$1
        imul      edx, eax                                      ;218.2
                                ; LOE edx ebx ebp esi edi
$B8$4:                          ; Preds $B8$1 $B8$3
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;218.2
        sub       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+20    ;218.2
        add       eax, edx                                      ;218.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+20, edx    ;218.2
        test      eax, eax                                      ;218.2
        jle       $B8$7         ; Prob 16%                      ;218.2
                                ; LOE eax ebx ebp esi edi
$B8$5:                          ; Preds $B8$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, eax    ;218.2
                                ; LOE ebx ebp esi edi
$B8$6:                          ; Preds $B8$5

;;; }

$LN42:
        ret                                                     ;219.1
                                ; LOE
$B8$7:                          ; Preds $B8$4                   ; Infreq
$LN43:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, 1      ;218.2
        ret                                                     ;218.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg3@@YAXXZ ENDP
.LN?AY_reg3@@YAXXZ:
;?AY_reg3@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg3@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg4@@YAXXZ
; -- Begin  ?AY_reg4@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg4@@YAXXZ	PROC NEAR PRIVATE
$B9$1:                          ; Preds $B9$0

;;; {

$LN44:
$LN45:

;;; 	update_pitch(CHANNEL_C);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+4      ;224.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+5      ;224.2
        shl       eax, 8                                        ;224.2
        add       edx, eax                                      ;224.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;224.2
        je        $B9$4         ; Prob 38%                      ;224.2
                                ; LOE eax edx ebx ebp esi edi
$B9$3:                          ; Preds $B9$1
        imul      eax, edx                                      ;224.2
                                ; LOE eax ebx ebp esi edi
$B9$4:                          ; Preds $B9$1 $B9$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;224.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+24    ;224.2
        add       edx, eax                                      ;224.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+24, eax    ;224.2
        test      edx, edx                                      ;224.2
        jle       $B9$7         ; Prob 16%                      ;224.2
                                ; LOE edx ebx ebp esi edi
$B9$5:                          ; Preds $B9$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, edx    ;224.2
                                ; LOE ebx ebp esi edi
$B9$6:                          ; Preds $B9$5

;;; }

$LN46:
        ret                                                     ;225.1
                                ; LOE
$B9$7:                          ; Preds $B9$4                   ; Infreq
$LN47:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, 1      ;224.2
        ret                                                     ;224.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg4@@YAXXZ ENDP
.LN?AY_reg4@@YAXXZ:
;?AY_reg4@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg4@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg5@@YAXXZ
; -- Begin  ?AY_reg5@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg5@@YAXXZ	PROC NEAR PRIVATE
$B10$1:                         ; Preds $B10$0

;;; {

$LN48:
$LN49:

;;; 	ay_state.reg[CHANNEL_C] &= 0xf;

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+2      ;230.2
$LN50:

;;; 	update_pitch(CHANNEL_C);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+5      ;231.2
$LN51:
        and       eax, 15                                       ;230.2
$LN52:
        shl       edx, 8                                        ;231.2
$LN53:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+2, al       ;230.2
$LN54:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+4      ;231.2
        add       eax, edx                                      ;231.2
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;231.2
        je        $B10$4        ; Prob 38%                      ;231.2
                                ; LOE eax edx ebx ebp esi edi
$B10$3:                         ; Preds $B10$1
        imul      edx, eax                                      ;231.2
                                ; LOE edx ebx ebp esi edi
$B10$4:                         ; Preds $B10$1 $B10$3
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;231.2
        sub       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+24    ;231.2
        add       eax, edx                                      ;231.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+24, edx    ;231.2
        test      eax, eax                                      ;231.2
        jle       $B10$7        ; Prob 16%                      ;231.2
                                ; LOE eax ebx ebp esi edi
$B10$5:                         ; Preds $B10$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, eax    ;231.2
                                ; LOE ebx ebp esi edi
$B10$6:                         ; Preds $B10$5

;;; }

$LN55:
        ret                                                     ;232.1
                                ; LOE
$B10$7:                         ; Preds $B10$4                  ; Infreq
$LN56:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, 1      ;231.2
        ret                                                     ;231.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg5@@YAXXZ ENDP
.LN?AY_reg5@@YAXXZ:
;?AY_reg5@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg5@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg6@@YAXXZ
; -- Begin  ?AY_reg6@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg6@@YAXXZ	PROC NEAR PRIVATE
$B11$1:                         ; Preds $B11$0

;;; {

$LN57:
$LN58:

;;; 	int periodn;
;;; 
;;; 	ay_state.reg[AY_NOISEPER] &= 0x1f;

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+6      ;239.2
        and       eax, 31                                       ;239.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+6, al       ;239.2
$LN59:

;;; 	periodn = ay_state.reg[AY_NOISEPER];
;;; 	if (periodn == 0)

        test      eax, eax                                      ;241.2
        jne       $B11$3        ; Prob 50%                      ;241.2
                                ; LOE eax ebx ebp esi edi
$B11$2:                         ; Preds $B11$1
$LN60:

;;; 		periodn = 1;

        mov       eax, 1                                        ;242.3
                                ; LOE eax ebx ebp esi edi
$B11$3:                         ; Preds $B11$2 $B11$1
$LN61:

;;; 
;;; 	periodn *= ay_state.update_step;

        imul      eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;244.2
$LN62:

;;; 	ay_state.count[CHANNEL_N] += periodn - ay_state.period[CHANNEL_N];

        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+48    ;245.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+28    ;245.2
$LN63:
        add       edx, eax                                      ;245.41
$LN64:

;;; 	ay_state.period[CHANNEL_N] = periodn;
;;; 	if (ay_state.count[CHANNEL_N] <= 0)

        test      edx, edx                                      ;247.2
$LN65:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+28, eax    ;246.2
$LN66:
        jle       $B11$6        ; Prob 16%                      ;247.2
                                ; LOE edx ebx ebp esi edi
$B11$4:                         ; Preds $B11$3
$LN67:

;;; 		ay_state.count[CHANNEL_N] = 1;

        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, edx    ;248.3
                                ; LOE ebx ebp esi edi
$B11$5:                         ; Preds $B11$4

;;; }

$LN68:
        ret                                                     ;249.1
                                ; LOE
$B11$6:                         ; Preds $B11$3                  ; Infreq
$LN69:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, 1      ;248.3
        ret                                                     ;248.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_reg6@@YAXXZ ENDP
.LN?AY_reg6@@YAXXZ:
;?AY_reg6@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg6@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg7@@YAXXZ
; -- Begin  ?AY_reg7@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg7@@YAXXZ	PROC NEAR PRIVATE
$B12$1:                         ; Preds $B12$0

;;; {

$LN70:

;;; }

$LN71:
        ret                                                     ;254.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_reg7@@YAXXZ ENDP
.LN?AY_reg7@@YAXXZ:
;?AY_reg7@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg7@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg8@@YAXXZ
; -- Begin  ?AY_reg8@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg8@@YAXXZ	PROC NEAR PRIVATE
$B13$1:                         ; Preds $B13$0

;;; {

$LN72:
$LN73:

;;; 	update_volume(CHANNEL_A);

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A        ;259.2
        and       eax, 31                                       ;259.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A, al         ;259.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+8      ;259.2
        mov       edx, eax                                      ;259.2
        and       edx, 16                                       ;259.2
        xor       ecx, ecx                                      ;259.2
        test      edx, edx                                      ;259.2
        setne     cl                                            ;259.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+76, cl      ;259.2
        test      ecx, ecx                                      ;259.2
        je        $B13$3        ; Prob 50%                      ;259.2
                                ; LOE eax ebx ebp esi edi
$B13$2:                         ; Preds $B13$1
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+72    ;259.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+56, eax    ;259.2
        ret                                                     ;259.2
                                ; LOE ebx ebp esi edi
$B13$3:                         ; Preds $B13$1
        test      eax, eax                                      ;259.2
        je        $B13$5        ; Prob 50%                      ;259.2
                                ; LOE eax ebx ebp esi edi
$B13$4:                         ; Preds $B13$3
        lea       eax, DWORD PTR [eax+eax+1]                    ;259.2
        jmp       $B13$6        ; Prob 100%                     ;259.2
                                ; LOE eax ebx ebp esi edi
$B13$5:                         ; Preds $B13$3
        xor       eax, eax                                      ;259.2
                                ; LOE eax ebx ebp esi edi
$B13$6:                         ; Preds $B13$4 $B13$5
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+eax*4+100] ;259.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+56, eax    ;259.2
                                ; LOE ebx ebp esi edi
$B13$7:                         ; Preds $B13$6

;;; }

$LN74:
        ret                                                     ;260.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_reg8@@YAXXZ ENDP
.LN?AY_reg8@@YAXXZ:
;?AY_reg8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_reg9@@YAXXZ
; -- Begin  ?AY_reg9@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_reg9@@YAXXZ	PROC NEAR PRIVATE
$B14$1:                         ; Preds $B14$0

;;; {

$LN75:
$LN76:

;;; 	update_volume(CHANNEL_B);

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+1      ;265.2
        and       eax, 31                                       ;265.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+1, al       ;265.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+9      ;265.2
        mov       edx, eax                                      ;265.2
        and       edx, 16                                       ;265.2
        xor       ecx, ecx                                      ;265.2
        test      edx, edx                                      ;265.2
        setne     cl                                            ;265.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+77, cl      ;265.2
        test      ecx, ecx                                      ;265.2
        je        $B14$3        ; Prob 50%                      ;265.2
                                ; LOE eax ebx ebp esi edi
$B14$2:                         ; Preds $B14$1
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+72    ;265.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+60, eax    ;265.2
        ret                                                     ;265.2
                                ; LOE ebx ebp esi edi
$B14$3:                         ; Preds $B14$1
        test      eax, eax                                      ;265.2
        je        $B14$5        ; Prob 50%                      ;265.2
                                ; LOE eax ebx ebp esi edi
$B14$4:                         ; Preds $B14$3
        lea       eax, DWORD PTR [eax+eax+1]                    ;265.2
        jmp       $B14$6        ; Prob 100%                     ;265.2
                                ; LOE eax ebx ebp esi edi
$B14$5:                         ; Preds $B14$3
        xor       eax, eax                                      ;265.2
                                ; LOE eax ebx ebp esi edi
$B14$6:                         ; Preds $B14$4 $B14$5
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+eax*4+100] ;265.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+60, eax    ;265.2
                                ; LOE ebx ebp esi edi
$B14$7:                         ; Preds $B14$6

;;; }

$LN77:
        ret                                                     ;266.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_reg9@@YAXXZ ENDP
.LN?AY_reg9@@YAXXZ:
;?AY_reg9@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_reg9@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regA@@YAXXZ
; -- Begin  ?AY_regA@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regA@@YAXXZ	PROC NEAR PRIVATE
$B15$1:                         ; Preds $B15$0

;;; {

$LN78:
$LN79:

;;; 	update_volume(CHANNEL_C);

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+2      ;271.2
        and       eax, 31                                       ;271.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+2, al       ;271.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+10     ;271.2
        mov       edx, eax                                      ;271.2
        and       edx, 16                                       ;271.2
        xor       ecx, ecx                                      ;271.2
        test      edx, edx                                      ;271.2
        setne     cl                                            ;271.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+78, cl      ;271.2
        test      ecx, ecx                                      ;271.2
        je        $B15$3        ; Prob 50%                      ;271.2
                                ; LOE eax ebx ebp esi edi
$B15$2:                         ; Preds $B15$1
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+72    ;271.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+64, eax    ;271.2
        ret                                                     ;271.2
                                ; LOE ebx ebp esi edi
$B15$3:                         ; Preds $B15$1
        test      eax, eax                                      ;271.2
        je        $B15$5        ; Prob 50%                      ;271.2
                                ; LOE eax ebx ebp esi edi
$B15$4:                         ; Preds $B15$3
        lea       eax, DWORD PTR [eax+eax+1]                    ;271.2
        jmp       $B15$6        ; Prob 100%                     ;271.2
                                ; LOE eax ebx ebp esi edi
$B15$5:                         ; Preds $B15$3
        xor       eax, eax                                      ;271.2
                                ; LOE eax ebx ebp esi edi
$B15$6:                         ; Preds $B15$4 $B15$5
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+eax*4+100] ;271.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+64, eax    ;271.2
                                ; LOE ebx ebp esi edi
$B15$7:                         ; Preds $B15$6

;;; }

$LN80:
        ret                                                     ;272.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_regA@@YAXXZ ENDP
.LN?AY_regA@@YAXXZ:
;?AY_regA@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regA@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regB@@YAXXZ
; -- Begin  ?AY_regB@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regB@@YAXXZ	PROC NEAR PRIVATE
$B16$1:                         ; Preds $B16$0

;;; {

$LN81:
$LN82:

;;; 	update_pitch(CHANNEL_E);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+4      ;277.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+5      ;277.2
        shl       eax, 8                                        ;277.2
        add       edx, eax                                      ;277.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;277.2
        jne       $B16$3        ; Prob 62%                      ;277.2
                                ; LOE eax edx ebx ebp esi edi
$B16$2:                         ; Preds $B16$1
        shr       eax, 1                                        ;277.2
        jmp       $B16$4        ; Prob 100%                     ;277.2
                                ; LOE eax ebx ebp esi edi
$B16$3:                         ; Preds $B16$1
        imul      eax, edx                                      ;277.2
                                ; LOE eax ebx ebp esi edi
$B16$4:                         ; Preds $B16$2 $B16$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+52    ;277.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+32    ;277.2
        add       edx, eax                                      ;277.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+32, eax    ;277.2
        test      edx, edx                                      ;277.2
        jle       $B16$7        ; Prob 16%                      ;277.2
                                ; LOE edx ebx ebp esi edi
$B16$5:                         ; Preds $B16$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, edx    ;277.2
                                ; LOE ebx ebp esi edi
$B16$6:                         ; Preds $B16$5

;;; }

$LN83:
        ret                                                     ;278.1
                                ; LOE
$B16$7:                         ; Preds $B16$4                  ; Infreq
$LN84:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, 1      ;277.2
        ret                                                     ;277.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_regB@@YAXXZ ENDP
.LN?AY_regB@@YAXXZ:
;?AY_regB@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regB@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regC@@YAXXZ
; -- Begin  ?AY_regC@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regC@@YAXXZ	PROC NEAR PRIVATE
$B17$1:                         ; Preds $B17$0

;;; {

$LN85:
$LN86:

;;; 	update_pitch(CHANNEL_E);

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+4      ;283.2
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+5      ;283.2
        shl       eax, 8                                        ;283.2
        add       edx, eax                                      ;283.2
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;283.2
        jne       $B17$3        ; Prob 62%                      ;283.2
                                ; LOE eax edx ebx ebp esi edi
$B17$2:                         ; Preds $B17$1
        shr       eax, 1                                        ;283.2
        jmp       $B17$4        ; Prob 100%                     ;283.2
                                ; LOE eax ebx ebp esi edi
$B17$3:                         ; Preds $B17$1
        imul      eax, edx                                      ;283.2
                                ; LOE eax ebx ebp esi edi
$B17$4:                         ; Preds $B17$2 $B17$3
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+52    ;283.2
        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+32    ;283.2
        add       edx, eax                                      ;283.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+32, eax    ;283.2
        test      edx, edx                                      ;283.2
        jle       $B17$7        ; Prob 16%                      ;283.2
                                ; LOE edx ebx ebp esi edi
$B17$5:                         ; Preds $B17$4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, edx    ;283.2
                                ; LOE ebx ebp esi edi
$B17$6:                         ; Preds $B17$5

;;; }

$LN87:
        ret                                                     ;284.1
                                ; LOE
$B17$7:                         ; Preds $B17$4                  ; Infreq
$LN88:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, 1      ;283.2
        ret                                                     ;283.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?AY_regC@@YAXXZ ENDP
.LN?AY_regC@@YAXXZ:
;?AY_regC@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regC@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regD@@YAXXZ
; -- Begin  ?AY_regD@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regD@@YAXXZ	PROC NEAR PRIVATE
$B18$1:                         ; Preds $B18$0

;;; {

$LN89:
$LN90:

;;; 	if (ay_state.reg[AY_ESHAPE] == 0xff)

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+13     ;289.6
$LN91:
        cmp       eax, 255                                      ;289.2
        je        $B18$14       ; Prob 6%                       ;289.2
                                ; LOE eax ebx ebp esi edi
$B18$2:                         ; Preds $B18$1
$LN92:

;;; 		return;
;;; 
;;; 	ay_state.reg[AY_ESHAPE] &= 0x0f;

        and       eax, 15                                       ;292.2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+13, al      ;292.2
$LN93:

;;; 	ay_state.attack = (ay_state.reg[AY_ESHAPE]&0x04)?0x1f:0x00;

        test      al, 4                                         ;293.45
        je        $B18$4        ; Prob 60%                      ;293.45
                                ; LOE ebx ebp esi edi
$B18$3:                         ; Preds $B18$2
        mov       edx, 31                                       ;293.45
        jmp       $B18$5        ; Prob 100%                     ;293.45
                                ; LOE edx ebx ebp esi edi
$B18$4:                         ; Preds $B18$2
        xor       edx, edx                                      ;293.45
                                ; LOE edx ebx ebp esi edi
$B18$5:                         ; Preds $B18$3 $B18$4
$LN94:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+89, dl      ;293.2
$LN95:

;;; 
;;; 	if (ay_state.reg[AY_ESHAPE] & 0x08)

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+13     ;295.6
$LN96:
        test      al, 8                                         ;295.32
$LN97:
        je        $B18$7        ; Prob 60%                      ;295.2
                                ; LOE eax edx ebx ebp esi edi
$B18$6:                         ; Preds $B18$5
$LN98:

;;; 	{
;;; 		ay_state.hold = ay_state.reg[AY_ESHAPE]&0x01;

        and       eax, 1                                        ;297.43
$LN99:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+91, al      ;297.3
$LN100:

;;; 		ay_state.alternate = ay_state.reg[AY_ESHAPE]&0x02;

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+13     ;298.24
$LN101:
        and       eax, 2                                        ;298.48
$LN102:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+90, al      ;298.3
        jmp       $B18$8        ; Prob 100%                     ;298.3
                                ; LOE ebx ebp esi edi
$B18$7:                         ; Preds $B18$5
$LN103:

;;; 	}
;;; 	else
;;; 	{
;;; 		ay_state.hold = true;

        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+91, 1       ;302.3
$LN104:

;;; 		ay_state.alternate = ay_state.attack;

        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+90, dl      ;303.3
                                ; LOE ebx ebp esi edi
$B18$8:                         ; Preds $B18$6 $B18$7
$LN105:

;;; 	}
;;; 	ay_state.count[CHANNEL_E] = ay_state.period[CHANNEL_E];

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+32    ;305.30
$LN106:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, eax    ;305.2
$LN107:

;;; 	ay_state.countEnv = 0x1f;
;;; 	ay_state.holding = false;
;;; 	ay_state.vol[CHANNEL_E] = ay_state.volTable[ay_state.countEnv^ay_state.attack];

        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;308.64
$LN108:
        mov       edx, 31                                       ;308.46
$LN109:
        xor       ecx, edx                                      ;308.64
$LN110:

;;; 
;;; 	if (ay_state.envelope[CHANNEL_A]) ay_state.vol[CHANNEL_A] = ay_state.vol[CHANNEL_E];

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+76     ;310.6
$LN111:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+88, 31      ;306.2
$LN112:
        test      edx, edx                                      ;310.2
$LN113:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+92, 0       ;307.2
$LN114:
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+100] ;308.28
$LN115:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+72, eax    ;308.2
$LN116:
        je        $B18$10       ; Prob 50%                      ;310.2
                                ; LOE eax ebx ebp esi edi
$B18$9:                         ; Preds $B18$8
$LN117:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+56, eax    ;310.36
                                ; LOE eax ebx ebp esi edi
$B18$10:                        ; Preds $B18$9 $B18$8
$LN118:

;;; 	if (ay_state.envelope[CHANNEL_B]) ay_state.vol[CHANNEL_B] = ay_state.vol[CHANNEL_E];

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+77     ;311.6
$LN119:
        test      edx, edx                                      ;311.2
        je        $B18$12       ; Prob 50%                      ;311.2
                                ; LOE eax ebx ebp esi edi
$B18$11:                        ; Preds $B18$10
$LN120:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+60, eax    ;311.36
                                ; LOE eax ebx ebp esi edi
$B18$12:                        ; Preds $B18$11 $B18$10
$LN121:

;;; 	if (ay_state.envelope[CHANNEL_C]) ay_state.vol[CHANNEL_C] = ay_state.vol[CHANNEL_E];

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+78     ;312.6
$LN122:
        test      edx, edx                                      ;312.2
        je        $B18$14       ; Prob 50%                      ;312.2
                                ; LOE eax ebx ebp esi edi
$B18$13:                        ; Preds $B18$12
$LN123:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+64, eax    ;312.36
                                ; LOE ebx ebp esi edi
$B18$14:                        ; Preds $B18$1 $B18$13 $B18$12

;;; }

$LN124:
        ret                                                     ;313.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_regD@@YAXXZ ENDP
.LN?AY_regD@@YAXXZ:
;?AY_regD@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regD@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regE@@YAXXZ
; -- Begin  ?AY_regE@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regE@@YAXXZ	PROC NEAR PRIVATE
$B19$1:                         ; Preds $B19$0

;;; {

$LN125:

;;; }

$LN126:
        ret                                                     ;318.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_regE@@YAXXZ ENDP
.LN?AY_regE@@YAXXZ:
;?AY_regE@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regE@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_regF@@YAXXZ
; -- Begin  ?AY_regF@@YAXXZ
; mark_begin;
       ALIGN     4

?AY_regF@@YAXXZ	PROC NEAR PRIVATE
$B20$1:                         ; Preds $B20$0

;;; {

$LN127:

;;; }

$LN128:
        ret                                                     ;323.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_regF@@YAXXZ ENDP
.LN?AY_regF@@YAXXZ:
;?AY_regF@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_regF@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_channel@@YAHHIHE@Z
; -- Begin  ?process_channel@@YAHHIHE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_channel@@YAHHIHE@Z

?process_channel@@YAHHIHE@Z	PROC NEAR
; parameter 1(channel): 8 + esp
; parameter 2(doit): 12 + esp
; parameter 3(nextevent): 16 + esp
; parameter 4(mask): 20 + esp
$B21$1:                         ; Preds $B21$0

;;; {

$LN129:
        push      ebx                                           ;345.1
$LN130:
        mov       ecx, DWORD PTR [esp+8]                        ;344.5
        mov       edx, DWORD PTR [esp+12]                       ;344.5
        mov       eax, DWORD PTR [esp+16]                       ;344.5
$LN131:

;;; 	int vol;
;;; 	vol = 0;
;;; 
;;; 	if (doit)

        test      edx, edx                                      ;349.2
        je        $B21$11       ; Prob 50%                      ;349.2
                                ; LOE eax ecx ebp esi edi
$B21$2:                         ; Preds $B21$1
$LN132:

;;; 	{
;;; 		if (ay_state.output[channel] == true)

        movzx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;351.7
$LN133:
        cmp       edx, 1                                        ;351.3
        je        $B21$23       ; Prob 16%                      ;351.3
                                ; LOE eax ecx ebp esi edi
$B21$3:                         ; Preds $B21$2
$LN134:

;;; 			vol += ay_state.count[channel];
;;; 		ay_state.count[channel] -= nextevent;

        mov       ebx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36] ;353.3
        xor       edx, edx                                      ;
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$4:                         ; Preds $B21$23 $B21$3
        sub       ebx, eax                                      ;353.3
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], ebx ;353.3
$LN135:

;;; 
;;; 		while (ay_state.count[channel] <= 0)

        test      ebx, ebx                                      ;355.3
        jg        $B21$22       ; Prob 2%                       ;355.3
                                ; LOE edx ecx ebx ebp esi edi
$B21$5:                         ; Preds $B21$4
$LN136:

;;; 		{
;;; 			ay_state.count[channel] += ay_state.period[channel];

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;357.31
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$6:                         ; Preds $B21$7 $B21$5
$LN137:
        add       eax, ebx                                      ;357.4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], eax ;357.4
$LN138:

;;; 			if (ay_state.count[channel] > 0)

        test      eax, eax                                      ;358.4
        jg        $B21$17       ; Prob 10%                      ;358.4
                                ; LOE eax edx ecx ebp esi edi
$B21$7:                         ; Preds $B21$6
$LN139:

;;; 			{
;;; 				if (!(ay_state.reg[AY_ENABLE] & mask))
;;; 					ay_state.output[channel] ^= true;
;;; 				if (ay_state.output[channel] == true)
;;; 					vol += ay_state.period[channel];
;;; 				break;
;;; 			}
;;; 			ay_state.count[channel] += ay_state.period[channel];

        mov       ebx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;366.31
$LN140:
        add       ebx, eax                                      ;366.4
$LN141:

;;; 			vol += ay_state.period[channel];

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;367.11
$LN142:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], ebx ;366.4
$LN143:
        add       edx, eax                                      ;367.4
$LN144:
        test      ebx, ebx                                      ;355.3
        jle       $B21$6        ; Prob 90%                      ;355.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$8:                         ; Preds $B21$7
$LN145:

;;; 		}
;;; 
;;; 		if (ay_state.output[channel] == true)

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;370.7
                                ; LOE eax edx ecx ebp esi edi
$B21$9:                         ; Preds $B21$21 $B21$20 $B21$8 $B21$22
$LN146:
        cmp       eax, 1                                        ;370.3
        jne       $B21$16       ; Prob 84%                      ;370.3
                                ; LOE edx ecx ebp esi edi
$B21$10:                        ; Preds $B21$9
$LN147:

;;; 			vol -= ay_state.count[channel];

        sub       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36] ;371.4
        jmp       $B21$16       ; Prob 100%                     ;371.4
                                ; LOE edx ebp esi edi
$B21$11:                        ; Preds $B21$1
$LN148:

;;; 	}
;;; 	else
;;; 	{
;;; 		ay_state.count[channel] -= nextevent;

        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36] ;375.3
        sub       edx, eax                                      ;375.3
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], edx ;375.3
$LN149:

;;; 		while (ay_state.count[channel] <= 0)

        test      edx, edx                                      ;376.3
        jg        $B21$25       ; Prob 2%                       ;376.3
        
                                ; LOE edx ecx ebp esi edi
$B21$13:                        ; Preds $B21$11 $B21$14
$LN150:

;;; 		{
;;; 			ay_state.count[channel] += ay_state.period[channel];

        add       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;378.4
$LN151:

;;; 			if (ay_state.count[channel] > 0)

        test      edx, edx                                      ;379.4
$LN152:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], edx ;378.4
$LN153:
        jg        $B21$24       ; Prob 10%                      ;379.4
                                ; LOE edx ecx ebp esi edi
$B21$14:                        ; Preds $B21$13
$LN154:

;;; 			{
;;; 				ay_state.output[channel] ^= true;
;;; 				break;
;;; 			}
;;; 			ay_state.count[channel] += ay_state.period[channel];

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;384.31
$LN155:
        add       edx, eax                                      ;384.4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36], edx ;384.4
$LN156:
        test      edx, edx                                      ;376.3
        jle       $B21$13       ; Prob 90%                      ;376.3
                                ; LOE edx ecx ebp esi edi
$B21$15:                        ; Preds $B21$14
        xor       edx, edx                                      ;
                                ; LOE edx ebp esi edi
$B21$16:                        ; Preds $B21$9 $B21$25 $B21$10 $B21$24 $B21$15
                                ;      
$LN157:

;;; 		}
;;; 	}
;;; return vol;

        mov       eax, edx                                      ;387.8
        pop       ebx                                           ;387.8
        ret                                                     ;387.8
                                ; LOE
$B21$17:                        ; Preds $B21$6                  ; Infreq
$LN158:
        movzx     ebx, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;360.11
$LN159:
        movzx     eax, BYTE PTR [esp+20]                        ;360.37
        test      ebx, eax                                      ;360.37
$LN160:
        jne       $B21$19       ; Prob 50%                      ;360.5
                                ; LOE edx ecx ebp esi edi
$B21$18:                        ; Preds $B21$17                 ; Infreq
$LN161:
        movzx     ebx, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;361.6
        xor       eax, eax                                      ;361.6
        cmp       ebx, 1                                        ;361.6
        setne     al                                            ;361.6
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79], al ;361.6
        jmp       $B21$20       ; Prob 100%                     ;361.6
                                ; LOE eax edx ecx ebp esi edi
$B21$19:                        ; Preds $B21$17                 ; Infreq
$LN162:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;362.9
                                ; LOE eax edx ecx ebp esi edi
$B21$20:                        ; Preds $B21$18 $B21$19         ; Infreq
$LN163:
        cmp       eax, 1                                        ;362.5
        jne       $B21$9        ; Prob 84%                      ;362.5
                                ; LOE eax edx ecx ebp esi edi
$B21$21:                        ; Preds $B21$20                 ; Infreq
$LN164:
        add       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+16] ;363.6
        jmp       $B21$9        ; Prob 100%                     ;363.6
                                ; LOE eax edx ecx ebp esi edi
$B21$22:                        ; Preds $B21$4                  ; Infreq
$LN165:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;370.7
        jmp       $B21$9        ; Prob 100%                     ;370.7
                                ; LOE eax edx ecx ebp esi edi
$B21$23:                        ; Preds $B21$2                  ; Infreq
$LN166:
        mov       ebx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+ecx*4+36] ;352.11
$LN167:
        mov       edx, ebx                                      ;352.4
        jmp       $B21$4        ; Prob 100%                     ;352.4
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$24:                        ; Preds $B21$13                 ; Infreq
$LN168:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79] ;381.5
        xor       edx, edx                                      ;381.5
        cmp       eax, 1                                        ;381.5
        setne     dl                                            ;381.5
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A[ecx+79], dl ;381.5
        xor       edx, edx                                      ;
        jmp       $B21$16       ; Prob 100%                     ;
                                ; LOE edx ebp esi edi
$B21$25:                        ; Preds $B21$11                 ; Infreq
        xor       edx, edx                                      ;
        jmp       $B21$16       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE edx ebp esi edi
; mark_end;
?process_channel@@YAHHIHE@Z ENDP
.LN?process_channel@@YAHHIHE@Z:
;?process_channel@@YAHHIHE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_channel@@YAHHIHE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_update@@YAXH@Z
; -- Begin  ?AY_update@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?AY_update@@YAXH@Z

?AY_update@@YAXH@Z	PROC NEAR
; parameter 1(cycles): 52 + esp
$B22$1:                         ; Preds $B22$0

;;; {

$LN169:
        push      ebp                                           ;393.1
        sub       esp, 44                                       ;393.1
$LN170:
        mov       edx, DWORD PTR [esp+52]                       ;392.6
$LN171:

;;; 
;;; 	unsigned char outn;
;;; 	int length,left,nextevent;
;;; 	int vol[3];
;;; 
;;; 	length = cycles;
;;; 
;;; 	process_output(CHANNEL_A, length, 0x01);

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;401.2
        test      al, 1                                         ;401.2
        je        $B22$5        ; Prob 50%                      ;401.2
                                ; LOE eax edx ebx esi edi
$B22$2:                         ; Preds $B22$1
        mov       ebp, DWORD PTR ?ay_state@@4UAY_STATE@@A+36    ;401.2
        mov       ecx, edx                                      ;401.2
        shl       ecx, 15                                       ;401.2
        cmp       ebp, ecx                                      ;401.2
        jg        $B22$4        ; Prob 50%                      ;401.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$3:                         ; Preds $B22$2
        add       ebp, ecx                                      ;401.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, ebp    ;401.2
                                ; LOE eax edx ebx esi edi
$B22$4:                         ; Preds $B22$3 $B22$2
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+79, 1       ;401.2
        jmp       $B22$8        ; Prob 100%                     ;401.2
                                ; LOE eax edx ebx esi edi
$B22$5:                         ; Preds $B22$1
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+8      ;401.2
        test      ecx, ecx                                      ;401.2
        jne       $B22$8        ; Prob 50%                      ;401.2
                                ; LOE eax edx ebx esi edi
$B22$6:                         ; Preds $B22$5
        mov       ebp, DWORD PTR ?ay_state@@4UAY_STATE@@A+36    ;401.2
        mov       ecx, edx                                      ;401.2
        shl       ecx, 15                                       ;401.2
        cmp       ebp, ecx                                      ;401.2
        jg        $B22$8        ; Prob 50%                      ;401.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$7:                         ; Preds $B22$6
        add       ebp, ecx                                      ;401.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, ebp    ;401.2
                                ; LOE eax edx ebx esi edi
$B22$8:                         ; Preds $B22$4 $B22$7 $B22$6 $B22$5
$LN172:

;;; 	process_output(CHANNEL_B, length, 0x02);

        test      al, 2                                         ;402.2
        je        $B22$12       ; Prob 50%                      ;402.2
                                ; LOE eax edx ebx esi edi
$B22$9:                         ; Preds $B22$8
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;402.2
        mov       ebp, edx                                      ;402.2
        shl       ebp, 15                                       ;402.2
        cmp       ecx, ebp                                      ;402.2
        jg        $B22$11       ; Prob 50%                      ;402.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$10:                        ; Preds $B22$9
        add       ebp, ecx                                      ;402.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, ebp    ;402.2
                                ; LOE eax edx ebx esi edi
$B22$11:                        ; Preds $B22$10 $B22$9
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+80, 1       ;402.2
        jmp       $B22$15       ; Prob 100%                     ;402.2
                                ; LOE eax edx ebx esi edi
$B22$12:                        ; Preds $B22$8
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+9      ;402.2
        test      ecx, ecx                                      ;402.2
        jne       $B22$15       ; Prob 50%                      ;402.2
                                ; LOE eax edx ebx esi edi
$B22$13:                        ; Preds $B22$12
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;402.2
        mov       ebp, edx                                      ;402.2
        shl       ebp, 15                                       ;402.2
        cmp       ecx, ebp                                      ;402.2
        jg        $B22$15       ; Prob 50%                      ;402.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$14:                        ; Preds $B22$13
        add       ebp, ecx                                      ;402.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, ebp    ;402.2
                                ; LOE eax edx ebx esi edi
$B22$15:                        ; Preds $B22$11 $B22$14 $B22$13 $B22$12
$LN173:

;;; 	process_output(CHANNEL_C, length, 0x04);

        test      al, 4                                         ;403.2
        je        $B22$19       ; Prob 50%                      ;403.2
                                ; LOE eax edx ebx esi edi
$B22$16:                        ; Preds $B22$15
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;403.2
        mov       ebp, edx                                      ;403.2
        shl       ebp, 15                                       ;403.2
        cmp       ecx, ebp                                      ;403.2
        jg        $B22$18       ; Prob 50%                      ;403.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$17:                        ; Preds $B22$16
        add       ebp, ecx                                      ;403.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, ebp    ;403.2
                                ; LOE eax edx ebx esi edi
$B22$18:                        ; Preds $B22$17 $B22$16
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+81, 1       ;403.2
        jmp       $B22$22       ; Prob 100%                     ;403.2
                                ; LOE eax edx ebx esi edi
$B22$19:                        ; Preds $B22$15
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+10     ;403.2
        test      ecx, ecx                                      ;403.2
        jne       $B22$22       ; Prob 50%                      ;403.2
                                ; LOE eax edx ebx esi edi
$B22$20:                        ; Preds $B22$19
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;403.2
        mov       ebp, edx                                      ;403.2
        shl       ebp, 15                                       ;403.2
        cmp       ecx, ebp                                      ;403.2
        jg        $B22$22       ; Prob 50%                      ;403.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$21:                        ; Preds $B22$20
        add       ebp, ecx                                      ;403.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, ebp    ;403.2
                                ; LOE eax edx ebx esi edi
$B22$22:                        ; Preds $B22$18 $B22$21 $B22$20 $B22$19
$LN174:

;;; 
;;; 	if ((ay_state.reg[AY_ENABLE]&0x38)==0x38)

        mov       ecx, eax                                      ;405.31
        and       ecx, 56                                       ;405.31
$LN175:
        cmp       ecx, 56                                       ;405.2
        je        $B22$137      ; Prob 16%                      ;405.2
                                ; LOE eax edx ebx esi edi
$B22$23:                        ; Preds $B22$138 $B22$137 $B22$22
$LN176:

;;; 	{
;;; 		if (ay_state.count[CHANNEL_N] <= length*AY_STEP)
;;; 		{
;;; 			ay_state.count[CHANNEL_N] += length*AY_STEP;
;;; 		}
;;; 	}
;;; 
;;; 	outn = ay_state.noise|ay_state.reg[AY_ENABLE];

        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+82     ;413.9
$LN177:
        or        ecx, eax                                      ;413.24
        movzx     ecx, cl                                       ;413.24
$LN178:

;;; 	while (length-- != 0)

        lea       eax, DWORD PTR [edx-1]                        ;414.9
$LN179:
        test      edx, edx                                      ;414.2
        je        $B22$84       ; Prob 2%                       ;414.2
                                ; LOE eax ecx ebx esi edi
$B22$24:                        ; Preds $B22$23
        mov       DWORD PTR [esp+12], eax                       ;
        mov       DWORD PTR [esp+24], ecx                       ;
        mov       DWORD PTR [esp], ebx                          ;
        mov       DWORD PTR [esp+4], esi                        ;
        mov       DWORD PTR [esp+8], edi                        ;
                                ; LOE
$B22$25:                        ; Preds $B22$82 $B22$24
$LN180:

;;; 	{
;;; 		left=AY_STEP;
;;; 		vol[CHANNEL_A] = 0;
;;; 		vol[CHANNEL_B] = 0;
;;; 		vol[CHANNEL_C] = 0;
;;; 
;;; 		do
;;; 		{
;;; 			nextevent=ay_state.count[CHANNEL_N]<left?ay_state.count[CHANNEL_N]:left;
;;; 			
;;; 			vol[CHANNEL_A] += process_channel(CHANNEL_A, 0x08 & outn, nextevent, 0x01);

        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+36    ;425.22
$LN181:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+48    ;423.14
$LN182:
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+16    ;425.22
        mov       eax, 32768                                    ;
        xor       esi, esi                                      ;
        mov       DWORD PTR [esp+36], ecx                       ;425.22
        mov       DWORD PTR [esp+40], edi                       ;425.22
        mov       DWORD PTR [esp+20], esi                       ;425.22
        xor       ebp, ebp                                      ;
        mov       DWORD PTR [esp+32], ebp                       ;425.22
        xor       ebx, ebx                                      ;
        mov       DWORD PTR [esp+28], ebx                       ;425.22
                                ; LOE eax edx
$B22$26:                        ; Preds $B22$74 $B22$25
$LN183:
        cmp       edx, eax                                      ;423.4
        jge       $B22$136      ; Prob 10%                      ;423.4
                                ; LOE eax edx
$B22$27:                        ; Preds $B22$26
        mov       ebx, edx                                      ;423.4
                                ; LOE eax edx ebx
$B22$28:                        ; Preds $B22$27 $B22$136
$LN184:
        mov       ecx, DWORD PTR [esp+24]                       ;425.56
        test      cl, 8                                         ;425.56
$LN185:
        je        $B22$38       ; Prob 50%                      ;425.22
                                ; LOE eax edx ebx
$B22$29:                        ; Preds $B22$28
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+79     ;425.22
        cmp       ecx, 1                                        ;425.22
        je        $B22$89       ; Prob 16%                      ;425.22
                                ; LOE eax edx ecx ebx
$B22$30:                        ; Preds $B22$29
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ecx ebx ebp
$B22$31:                        ; Preds $B22$89 $B22$30
        mov       esi, DWORD PTR [esp+40]                       ;425.22
        sub       esi, ebx                                      ;425.22
        mov       DWORD PTR [esp+40], esi                       ;425.22
        test      esi, esi                                      ;425.22
        jg        $B22$36       ; Prob 2%                       ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$32:                        ; Preds $B22$31
        mov       esi, DWORD PTR [esp+36]                       ;
        mov       edi, DWORD PTR [esp+40]                       ;
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$33:                        ; Preds $B22$34 $B22$32
        add       edi, esi                                      ;425.22
        test      edi, edi                                      ;425.22
        jg        $B22$85       ; Prob 10%                      ;425.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$34:                        ; Preds $B22$33
        add       edi, esi                                      ;425.22
        add       ebp, esi                                      ;425.22
        test      edi, edi                                      ;425.22
        jle       $B22$33       ; Prob 90%                      ;425.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$35:                        ; Preds $B22$34
        mov       DWORD PTR [esp+40], edi                       ;
                                ; LOE eax edx ecx ebx ebp
$B22$36:                        ; Preds $B22$88 $B22$87 $B22$35 $B22$31
        cmp       ecx, 1                                        ;425.22
        jne       $B22$43       ; Prob 84%                      ;425.22
                                ; LOE eax edx ebx ebp
$B22$37:                        ; Preds $B22$36
        sub       ebp, DWORD PTR [esp+40]                       ;425.22
        jmp       $B22$43       ; Prob 100%                     ;425.22
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$38:                        ; Preds $B22$28
        mov       ecx, DWORD PTR [esp+40]                       ;425.22
        sub       ecx, ebx                                      ;425.22
        mov       DWORD PTR [esp+40], ecx                       ;425.22
        test      ecx, ecx                                      ;425.22
        jg        $B22$135      ; Prob 2%                       ;425.22
                                ; LOE eax edx ebx
$B22$39:                        ; Preds $B22$38
        mov       ecx, DWORD PTR [esp+36]                       ;
        mov       ebp, DWORD PTR [esp+40]                       ;
        
                                ; LOE eax edx ecx ebx ebp
$B22$40:                        ; Preds $B22$41 $B22$39
        add       ebp, ecx                                      ;425.22
        test      ebp, ebp                                      ;425.22
        jg        $B22$134      ; Prob 10%                      ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$41:                        ; Preds $B22$40
        add       ebp, ecx                                      ;425.22
        test      ebp, ebp                                      ;425.22
        jle       $B22$40       ; Prob 90%                      ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$42:                        ; Preds $B22$41
        mov       DWORD PTR [esp+40], ebp                       ;
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ebx ebp
$B22$43:                        ; Preds $B22$135 $B22$37 $B22$36 $B22$134 $B22$42
                                ;      
$LN186:

;;; 			vol[CHANNEL_B] += process_channel(CHANNEL_B, 0x10 & outn, nextevent, 0x02);

        mov       ecx, DWORD PTR [esp+24]                       ;426.56
$LN187:
        add       DWORD PTR [esp+20], ebp                       ;425.4
$LN188:
        test      cl, 16                                        ;426.56
$LN189:
        je        $B22$53       ; Prob 50%                      ;426.22
                                ; LOE eax edx ebx
$B22$44:                        ; Preds $B22$43
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+80     ;426.22
        mov       esi, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;426.22
        cmp       ecx, 1                                        ;426.22
        je        $B22$95       ; Prob 16%                      ;426.22
                                ; LOE eax edx ecx ebx esi
$B22$45:                        ; Preds $B22$44
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ecx ebx ebp esi
$B22$46:                        ; Preds $B22$95 $B22$45
        sub       esi, ebx                                      ;426.22
        test      esi, esi                                      ;426.22
        jg        $B22$94       ; Prob 2%                       ;426.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$47:                        ; Preds $B22$46
        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+20    ;426.22
        mov       DWORD PTR [esp+16], edi                       ;426.22
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$48:                        ; Preds $B22$49 $B22$47
        add       esi, edi                                      ;426.22
        test      esi, esi                                      ;426.22
        jg        $B22$90       ; Prob 10%                      ;426.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$49:                        ; Preds $B22$48
        add       esi, edi                                      ;426.22
        add       ebp, edi                                      ;426.22
        test      esi, esi                                      ;426.22
        jle       $B22$48       ; Prob 90%                      ;426.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$50:                        ; Preds $B22$49
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, esi    ;426.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$51:                        ; Preds $B22$93 $B22$92 $B22$50 $B22$94
        cmp       ecx, 1                                        ;426.22
        jne       $B22$58       ; Prob 84%                      ;426.22
                                ; LOE eax edx ebx ebp esi
$B22$52:                        ; Preds $B22$51
        sub       ebp, esi                                      ;426.22
        jmp       $B22$58       ; Prob 100%                     ;426.22
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$53:                        ; Preds $B22$43
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+40    ;426.22
        sub       ecx, ebx                                      ;426.22
        test      ecx, ecx                                      ;426.22
        jg        $B22$133      ; Prob 2%                       ;426.22
                                ; LOE eax edx ecx ebx
$B22$54:                        ; Preds $B22$53
        mov       ebp, DWORD PTR ?ay_state@@4UAY_STATE@@A+20    ;426.22
        
                                ; LOE eax edx ecx ebx ebp
$B22$55:                        ; Preds $B22$56 $B22$54
        add       ecx, ebp                                      ;426.22
        test      ecx, ecx                                      ;426.22
        jg        $B22$132      ; Prob 10%                      ;426.22
                                ; LOE eax edx ecx ebx ebp
$B22$56:                        ; Preds $B22$55
        add       ecx, ebp                                      ;426.22
        test      ecx, ecx                                      ;426.22
        jle       $B22$55       ; Prob 90%                      ;426.22
                                ; LOE eax edx ecx ebx ebp
$B22$57:                        ; Preds $B22$56
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, ecx    ;426.22
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ebx ebp
$B22$58:                        ; Preds $B22$133 $B22$52 $B22$51 $B22$132 $B22$57
                                ;      
$LN190:

;;; 			vol[CHANNEL_C] += process_channel(CHANNEL_C, 0x20 & outn, nextevent, 0x04);

        mov       ecx, DWORD PTR [esp+24]                       ;427.56
$LN191:
        add       DWORD PTR [esp+32], ebp                       ;426.4
$LN192:
        test      cl, 32                                        ;427.56
$LN193:
        je        $B22$68       ; Prob 50%                      ;427.22
                                ; LOE eax edx ebx
$B22$59:                        ; Preds $B22$58
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+81     ;427.22
        mov       esi, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;427.22
        cmp       ecx, 1                                        ;427.22
        je        $B22$101      ; Prob 16%                      ;427.22
                                ; LOE eax edx ecx ebx esi
$B22$60:                        ; Preds $B22$59
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ecx ebx ebp esi
$B22$61:                        ; Preds $B22$101 $B22$60
        sub       esi, ebx                                      ;427.22
        test      esi, esi                                      ;427.22
        jg        $B22$100      ; Prob 2%                       ;427.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$62:                        ; Preds $B22$61
        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+24    ;427.22
        mov       DWORD PTR [esp+16], edi                       ;427.22
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$63:                        ; Preds $B22$64 $B22$62
        add       esi, edi                                      ;427.22
        test      esi, esi                                      ;427.22
        jg        $B22$96       ; Prob 10%                      ;427.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$64:                        ; Preds $B22$63
        add       esi, edi                                      ;427.22
        add       ebp, edi                                      ;427.22
        test      esi, esi                                      ;427.22
        jle       $B22$63       ; Prob 90%                      ;427.22
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$65:                        ; Preds $B22$64
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, esi    ;427.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$66:                        ; Preds $B22$99 $B22$98 $B22$65 $B22$100
        cmp       ecx, 1                                        ;427.22
        jne       $B22$73       ; Prob 84%                      ;427.22
                                ; LOE eax edx ebx ebp esi
$B22$67:                        ; Preds $B22$66
        sub       ebp, esi                                      ;427.22
        jmp       $B22$73       ; Prob 100%                     ;427.22
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$68:                        ; Preds $B22$58
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+44    ;427.22
        sub       ecx, ebx                                      ;427.22
        test      ecx, ecx                                      ;427.22
        jg        $B22$131      ; Prob 2%                       ;427.22
                                ; LOE eax edx ecx ebx
$B22$69:                        ; Preds $B22$68
        mov       ebp, DWORD PTR ?ay_state@@4UAY_STATE@@A+24    ;427.22
        
                                ; LOE eax edx ecx ebx ebp
$B22$70:                        ; Preds $B22$71 $B22$69
        add       ecx, ebp                                      ;427.22
        test      ecx, ecx                                      ;427.22
        jg        $B22$130      ; Prob 10%                      ;427.22
                                ; LOE eax edx ecx ebx ebp
$B22$71:                        ; Preds $B22$70
        add       ecx, ebp                                      ;427.22
        test      ecx, ecx                                      ;427.22
        jle       $B22$70       ; Prob 90%                      ;427.22
                                ; LOE eax edx ecx ebx ebp
$B22$72:                        ; Preds $B22$71
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, ecx    ;427.22
        xor       ebp, ebp                                      ;
                                ; LOE eax edx ebx ebp
$B22$73:                        ; Preds $B22$131 $B22$67 $B22$66 $B22$130 $B22$72
                                ;      
$LN194:
        add       DWORD PTR [esp+28], ebp                       ;427.4
$LN195:

;;; 
;;; 			ay_state.count[CHANNEL_N] -= nextevent;

        sub       edx, ebx                                      ;429.4
$LN196:

;;; 
;;; 			if (ay_state.count[CHANNEL_N]<=0)

        test      edx, edx                                      ;431.4
        jle       $B22$125      ; Prob 16%                      ;431.4
                                ; LOE eax edx ebx
$B22$74:                        ; Preds $B22$129 $B22$73
$LN197:

;;; 			{
;;; 				if(((ay_state.rng+1)&2)!=0)
;;; 				{
;;; 					ay_state.noise = ~ay_state.noise;
;;; 					outn=ay_state.noise|ay_state.reg[AY_ENABLE];
;;; 				}
;;; 				if(ay_state.rng&1)
;;; 					ay_state.rng^=0x28000;
;;; 				
;;; 				ay_state.rng>>=1;
;;; 				ay_state.count[CHANNEL_N] += ay_state.period[CHANNEL_N];
;;; 			}
;;; 			
;;; 			left -= nextevent;

        sub       eax, ebx                                      ;445.4
$LN198:

;;; 
;;; 		} while (left>0);

        test      eax, eax                                      ;447.17
        jg        $B22$26       ; Prob 90%                      ;447.17
                                ; LOE eax edx
$B22$75:                        ; Preds $B22$74
        mov       ebx, DWORD PTR [esp+28]                       ;
        mov       ebp, DWORD PTR [esp+32]                       ;
        mov       edi, DWORD PTR [esp+40]                       ;
        mov       esi, DWORD PTR [esp+20]                       ;
$LN199:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, edx    ;442.5
$LN200:

;;; 
;;; 		if (!ay_state.holding)

        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+92     ;449.8
$LN201:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, edi    ;425.22
$LN202:
        test      eax, eax                                      ;449.3
        jne       $B22$78       ; Prob 50%                      ;449.3
                                ; LOE ebx ebp esi bl bh
$B22$76:                        ; Preds $B22$75
$LN203:

;;; 		{
;;; 			ay_state.count[CHANNEL_E] -= AY_STEP;

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+52    ;451.4
        add       eax, -32768                                   ;451.4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, eax    ;451.4
$LN204:

;;; 
;;; 			if (ay_state.count[CHANNEL_E] <= 0)

        test      eax, eax                                      ;453.4
        jle       $B22$102      ; Prob 5%                       ;453.4
                                ; LOE eax ebx ebp esi bl bh
$B22$77:                        ; Preds $B22$76
$LN205:

;;; 			{
;;; 				/*				
;;; 				int c, e;
;;; 				int cc, ee;
;;; 				c = ay_state.count[CHANNEL_E];
;;; 				e = ay_state.countEnv;
;;; 
;;; 				do
;;; 				{
;;; 					ay_state.countEnv--;
;;; 					ay_state.count[CHANNEL_E] += ay_state.period[CHANNEL_E];
;;; 				} while (ay_state.count[CHANNEL_E] <= 0);
;;; 
;;; 				cc = ay_state.count[CHANNEL_E];
;;; 				ee = ay_state.countEnv;
;;; 
;;; 				ay_state.count[CHANNEL_E] = c;
;;; 				ay_state.countEnv = e;
;;; 				*/
;;; 				
;;; 				/*
;;; 				ldiv_t res;
;;; 				res = ldiv(ay_state.count[CHANNEL_E], ay_state.period[CHANNEL_E]);
;;; 				ay_state.countEnv -= -res.quot+1;
;;; 				ay_state.count[CHANNEL_E] = res.rem+ay_state.period[CHANNEL_E];
;;; 				*/
;;; 
;;; 				div_t res;
;;; 				res = div(ay_state.count[CHANNEL_E], ay_state.period[CHANNEL_E]);
;;; 				ay_state.countEnv -= -res.quot+1;
;;; 				ay_state.count[CHANNEL_E] = res.rem+ay_state.period[CHANNEL_E];
;;; 
;;; 				/*
;;; 				ay_state.countEnv -= -(ay_state.count[CHANNEL_E]/ay_state.period[CHANNEL_E])+1;
;;; 				ay_state.count[CHANNEL_E] = (ay_state.count[CHANNEL_E]%ay_state.period[CHANNEL_E])+ay_state.period[CHANNEL_E];
;;; 				*/
;;; 				
;;; 				/*
;;; 				//cc = count
;;; 				//ee = countenv
;;; 
;;; 				assert(cc==ay_state.count[CHANNEL_E]);
;;; 				assert(ee==ay_state.countEnv);
;;; 				*/				
;;; 
;;; 				if (ay_state.countEnv < 0)
;;; 				{
;;; 					if (ay_state.hold)
;;; 					{
;;; 						if (ay_state.alternate)
;;; 						{
;;; 							ay_state.attack ^= 0x1f;
;;; 						}
;;; 						ay_state.holding = true;
;;; 						ay_state.countEnv = 0;
;;; 					}
;;; 					else
;;; 					{
;;; 						if (ay_state.alternate && (ay_state.countEnv&0x20))
;;; 						{
;;; 							ay_state.attack ^= 0x1f;
;;; 						}
;;; 						ay_state.countEnv &= 0x1f;
;;; 					}
;;; 				}
;;; 				
;;; 				ay_state.vol[CHANNEL_E] = ay_state.volTable[ay_state.countEnv^ay_state.attack];
;;; 
;;; 				if (ay_state.envelope[CHANNEL_A]) ay_state.vol[CHANNEL_A] = ay_state.vol[CHANNEL_E];
;;; 				if (ay_state.envelope[CHANNEL_B]) ay_state.vol[CHANNEL_B] = ay_state.vol[CHANNEL_E];
;;; 				if (ay_state.envelope[CHANNEL_C]) ay_state.vol[CHANNEL_C] = ay_state.vol[CHANNEL_E];
;;; 			}
;;; 		}
;;; 
;;; 		vol[CHANNEL_A]*=ay_state.vol[CHANNEL_A];

        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+56    ;528.19
$LN206:

;;; 		vol[CHANNEL_B]*=ay_state.vol[CHANNEL_B];

        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+60    ;529.19
$LN207:

;;; 		vol[CHANNEL_C]*=ay_state.vol[CHANNEL_C];

        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+64    ;530.19
        jmp       $B22$79       ; Prob 100%                     ;530.19
        ALIGN     4
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$78:                        ; Preds $B22$75
$LN208:
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+56    ;528.19
$LN209:
        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+60    ;529.19
$LN210:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+64    ;530.19
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$79:                        ; Preds $B22$112 $B22$113 $B22$77 $B22$78
$LN211:
        imul      esi, eax                                      ;528.3
$LN212:
        imul      ebp, edi                                      ;529.3
$LN213:
        imul      ebx, edx                                      ;530.3
$LN214:

;;; 
;;; 		send_byte(-128+(vol[CHANNEL_A]>>24),1);

        sar       esi, 24                                       ;532.35
        add       esi, -128                                     ;532.35
$LN215:
        push      1                                             ;532.39
        push      esi                                           ;532.39
$LN216:
        call      ?send_byte@@YAXHH@Z                           ;532.3
                                ; LOE ebx ebp
$B22$80:                        ; Preds $B22$79
$LN217:

;;; 		send_byte(-128+(vol[CHANNEL_B]>>24),2);

        push      2                                             ;533.39
$LN218:
        sar       ebp, 24                                       ;533.35
        add       ebp, -128                                     ;533.35
$LN219:
        push      ebp                                           ;533.39
$LN220:
        call      ?send_byte@@YAXHH@Z                           ;533.3
                                ; LOE ebx
$B22$81:                        ; Preds $B22$80
$LN221:

;;; 		send_byte(-128+(vol[CHANNEL_C]>>24),3);

        push      3                                             ;534.39
$LN222:
        sar       ebx, 24                                       ;534.35
        add       ebx, -128                                     ;534.35
$LN223:
        push      ebx                                           ;534.39
$LN224:
        call      ?send_byte@@YAXHH@Z                           ;534.3
                                ; LOE
$B22$141:                       ; Preds $B22$81
        add       esp, 24                                       ;534.3
                                ; LOE
$B22$82:                        ; Preds $B22$141
$LN225:
        mov       eax, DWORD PTR [esp+12]                       ;414.9
        add       eax, -1                                       ;414.9
        mov       DWORD PTR [esp+12], eax                       ;414.9
$LN226:
        cmp       eax, -1                                       ;414.2
        jne       $B22$25       ; Prob 90%                      ;414.2
                                ; LOE
$B22$83:                        ; Preds $B22$82
        mov       ebx, DWORD PTR [esp]                          ;
        mov       esi, DWORD PTR [esp+4]                        ;
        mov       edi, DWORD PTR [esp+8]                        ;
                                ; LOE ebx esi edi
$B22$84:                        ; Preds $B22$83 $B22$23

;;; 	}
;;; }

$LN227:
        add       esp, 44                                       ;536.1
        pop       ebp                                           ;536.1
        ret                                                     ;536.1
                                ; LOE
$B22$85:                        ; Preds $B22$33                 ; Infreq
$LN228:
        movzx     esi, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;425.22
        mov       DWORD PTR [esp+40], edi                       ;
        test      esi, 1                                        ;425.22
        jne       $B22$87       ; Prob 50%                      ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$86:                        ; Preds $B22$85                 ; Infreq
        xor       esi, esi                                      ;425.22
        cmp       ecx, 1                                        ;425.22
        mov       ecx, esi                                      ;425.22
        setne     cl                                            ;425.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+79, cl      ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$87:                        ; Preds $B22$86 $B22$85         ; Infreq
        cmp       ecx, 1                                        ;425.22
        jne       $B22$36       ; Prob 84%                      ;425.22
                                ; LOE eax edx ecx ebx ebp
$B22$88:                        ; Preds $B22$87                 ; Infreq
        add       ebp, DWORD PTR [esp+36]                       ;425.22
        jmp       $B22$36       ; Prob 100%                     ;425.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp
$B22$89:                        ; Preds $B22$29                 ; Infreq
        mov       ebp, DWORD PTR [esp+40]                       ;425.22
        jmp       $B22$31       ; Prob 100%                     ;425.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp
$B22$90:                        ; Preds $B22$48                 ; Infreq
$LN229:
        movzx     edi, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;426.22
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, esi    ;426.22
        test      edi, 2                                        ;426.22
        jne       $B22$92       ; Prob 50%                      ;426.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$91:                        ; Preds $B22$90                 ; Infreq
        xor       edi, edi                                      ;426.22
        cmp       ecx, 1                                        ;426.22
        mov       ecx, edi                                      ;426.22
        setne     cl                                            ;426.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+80, cl      ;426.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$92:                        ; Preds $B22$91 $B22$90         ; Infreq
        cmp       ecx, 1                                        ;426.22
        jne       $B22$51       ; Prob 84%                      ;426.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$93:                        ; Preds $B22$92                 ; Infreq
        add       ebp, DWORD PTR [esp+16]                       ;426.22
        jmp       $B22$51       ; Prob 100%                     ;426.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$94:                        ; Preds $B22$46                 ; Infreq
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, esi    ;426.22
        jmp       $B22$51       ; Prob 100%                     ;426.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$95:                        ; Preds $B22$44                 ; Infreq
        mov       ebp, esi                                      ;426.22
        jmp       $B22$46       ; Prob 100%                     ;426.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$96:                        ; Preds $B22$63                 ; Infreq
$LN230:
        movzx     edi, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;427.22
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, esi    ;427.22
        test      edi, 4                                        ;427.22
        jne       $B22$98       ; Prob 50%                      ;427.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$97:                        ; Preds $B22$96                 ; Infreq
        xor       edi, edi                                      ;427.22
        cmp       ecx, 1                                        ;427.22
        mov       ecx, edi                                      ;427.22
        setne     cl                                            ;427.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+81, cl      ;427.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$98:                        ; Preds $B22$97 $B22$96         ; Infreq
        cmp       ecx, 1                                        ;427.22
        jne       $B22$66       ; Prob 84%                      ;427.22
                                ; LOE eax edx ecx ebx ebp esi
$B22$99:                        ; Preds $B22$98                 ; Infreq
        add       ebp, DWORD PTR [esp+16]                       ;427.22
        jmp       $B22$66       ; Prob 100%                     ;427.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$100:                       ; Preds $B22$61                 ; Infreq
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, esi    ;427.22
        jmp       $B22$66       ; Prob 100%                     ;427.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$101:                       ; Preds $B22$59                 ; Infreq
        mov       ebp, esi                                      ;427.22
        jmp       $B22$61       ; Prob 100%                     ;427.22
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp esi
$B22$102:                       ; Preds $B22$76                 ; Infreq
$LN231:
        push      DWORD PTR ?ay_state@@4UAY_STATE@@A+32         ;482.42
        push      eax                                           ;482.42
        call      _div                                          ;482.42
                                ; LOE eax edx ebx ebp esi bl bh
$B22$142:                       ; Preds $B22$102                ; Infreq
        add       esp, 8                                        ;482.42
                                ; LOE eax edx ebx ebp esi bl bh
$B22$103:                       ; Preds $B22$142                ; Infreq
$LN232:
        movzx     edi, BYTE PTR ?ay_state@@4UAY_STATE@@A+88     ;483.5
$LN233:
        lea       eax, DWORD PTR [edi+eax-1]                    ;483.36
$LN234:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+88, al      ;483.5
$LN235:
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+32    ;484.41
        add       ecx, edx                                      ;484.41
$LN236:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, ecx    ;484.5
$LN237:
        movsx     edx, BYTE PTR ?ay_state@@4UAY_STATE@@A+88     ;499.9
        mov       DWORD PTR [esp+16], edx                       ;499.9
$LN238:
        test      edx, edx                                      ;499.5
        jl        $B22$114      ; Prob 16%                      ;499.5
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$104:                       ; Preds $B22$103                ; Infreq
$LN239:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;520.67
        mov       DWORD PTR [esp+40], eax                       ;520.67
                                ; LOE ebx ebp esi bl bh
$B22$105:                       ; Preds $B22$118 $B22$124 $B22$104 ; Infreq
        mov       edx, DWORD PTR [esp+16]                       ;520.67
        xor       edx, DWORD PTR [esp+40]                       ;520.67
$LN240:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A[0+edx*4+100] ;520.31
$LN241:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+76     ;522.9
$LN242:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+72, edx    ;520.5
$LN243:
        test      eax, eax                                      ;522.5
        je        $B22$107      ; Prob 50%                      ;522.5
                                ; LOE edx ebx ebp esi bl bh
$B22$106:                       ; Preds $B22$105                ; Infreq
$LN244:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+56, edx    ;522.39
$LN245:
        mov       eax, edx                                      ;520.5
        jmp       $B22$108      ; Prob 100%                     ;520.5
        ALIGN     4
                                ; LOE eax edx ebx ebp esi bl bh
$B22$107:                       ; Preds $B22$105                ; Infreq
$LN246:
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+56    ;528.19
                                ; LOE eax edx ebx ebp esi bl bh
$B22$108:                       ; Preds $B22$106 $B22$107       ; Infreq
$LN247:
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+77     ;523.9
$LN248:
        test      ecx, ecx                                      ;523.5
        je        $B22$110      ; Prob 50%                      ;523.5
                                ; LOE eax edx ebx ebp esi bl bh
$B22$109:                       ; Preds $B22$108                ; Infreq
$LN249:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+60, edx    ;523.39
$LN250:
        mov       edi, edx                                      ;520.5
        jmp       $B22$111      ; Prob 100%                     ;520.5
        ALIGN     4
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$110:                       ; Preds $B22$108                ; Infreq
$LN251:
        mov       edi, DWORD PTR ?ay_state@@4UAY_STATE@@A+60    ;529.19
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$111:                       ; Preds $B22$109 $B22$110       ; Infreq
$LN252:
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+78     ;524.9
$LN253:
        test      ecx, ecx                                      ;524.5
        je        $B22$113      ; Prob 50%                      ;524.5
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$112:                       ; Preds $B22$111                ; Infreq
$LN254:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+64, edx    ;524.39
        jmp       $B22$79       ; Prob 100%                     ;524.39
        ALIGN     4
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$113:                       ; Preds $B22$111                ; Infreq
$LN255:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+64    ;530.19
        jmp       $B22$79       ; Prob 100%                     ;530.19
        ALIGN     4
                                ; LOE eax edx ebx ebp esi edi bl bh
$B22$114:                       ; Preds $B22$103                ; Infreq
$LN256:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+91     ;501.10
$LN257:
        test      eax, eax                                      ;501.6
        je        $B22$119      ; Prob 50%                      ;501.6
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$115:                       ; Preds $B22$114                ; Infreq
$LN258:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+90     ;503.11
$LN259:
        test      eax, eax                                      ;503.7
        je        $B22$117      ; Prob 50%                      ;503.7
                                ; LOE ebx ebp esi bl bh
$B22$116:                       ; Preds $B22$115                ; Infreq
$LN260:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;505.8
        xor       eax, 31                                       ;505.8
        movzx     eax, al                                       ;505.8
        mov       DWORD PTR [esp+40], eax                       ;505.8
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+89, al      ;505.8
        jmp       $B22$118      ; Prob 100%                     ;505.8
        ALIGN     4
                                ; LOE ebx ebp esi bl bh
$B22$117:                       ; Preds $B22$115                ; Infreq
$LN261:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;520.67
        mov       DWORD PTR [esp+40], eax                       ;520.67
                                ; LOE ebx ebp esi bl bh
$B22$118:                       ; Preds $B22$116 $B22$117       ; Infreq
$LN262:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+92, 1       ;507.7
        xor       eax, eax                                      ;
        mov       DWORD PTR [esp+16], eax                       ;
$LN263:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+88, 0       ;508.7
        jmp       $B22$105      ; Prob 100%                     ;508.7
        ALIGN     4
                                ; LOE ebx ebp esi bl bh
$B22$119:                       ; Preds $B22$114                ; Infreq
$LN264:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+90     ;512.11
$LN265:
        test      eax, eax                                      ;512.7
        je        $B22$123      ; Prob 50%                      ;512.7
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$120:                       ; Preds $B22$119                ; Infreq
$LN266:
        mov       eax, edx                                      ;512.52
        test      al, 32                                        ;512.52
$LN267:
        je        $B22$122      ; Prob 60%                      ;512.7
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$121:                       ; Preds $B22$120                ; Infreq
$LN268:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;514.8
        xor       eax, 31                                       ;514.8
        movzx     eax, al                                       ;514.8
        mov       DWORD PTR [esp+40], eax                       ;514.8
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+89, al      ;514.8
        jmp       $B22$124      ; Prob 100%                     ;514.8
        ALIGN     4
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$122:                       ; Preds $B22$120                ; Infreq
$LN269:
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;520.67
        mov       DWORD PTR [esp+40], eax                       ;520.67
        jmp       $B22$124      ; Prob 100%                     ;520.67
        ALIGN     4
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$123:                       ; Preds $B22$119                ; Infreq
        movzx     eax, BYTE PTR ?ay_state@@4UAY_STATE@@A+89     ;520.67
        mov       DWORD PTR [esp+40], eax                       ;520.67
                                ; LOE edx ebx ebp esi dl bl dh bh
$B22$124:                       ; Preds $B22$121 $B22$122 $B22$123 ; Infreq
$LN270:
        mov       eax, edx                                      ;516.7
        and       eax, 31                                       ;516.7
        mov       DWORD PTR [esp+16], eax                       ;516.7
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+88, al      ;516.7
        jmp       $B22$105      ; Prob 100%                     ;516.7
        ALIGN     4
                                ; LOE ebx ebp esi bl bh
$B22$125:                       ; Preds $B22$73                 ; Infreq
$LN271:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, edx    ;442.5
$LN272:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+96    ;433.10
$LN273:
        lea       ecx, DWORD PTR [edx+1]                        ;433.23
$LN274:
        test      cl, 2                                         ;433.26
$LN275:
        je        $B22$127      ; Prob 60%                      ;433.5
                                ; LOE eax edx ebx
$B22$126:                       ; Preds $B22$125                ; Infreq
$LN276:
        movzx     ecx, BYTE PTR ?ay_state@@4UAY_STATE@@A+82     ;435.24
        not       ecx                                           ;435.24
        movzx     ecx, cl                                       ;435.24
$LN277:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+82, cl      ;435.6
$LN278:
        movzx     ebp, BYTE PTR ?ay_state@@4UAY_STATE@@A+7      ;436.26
        or        ecx, ebp                                      ;436.26
        movzx     ecx, cl                                       ;436.26
        mov       DWORD PTR [esp+24], ecx                       ;436.26
                                ; LOE eax edx ebx
$B22$127:                       ; Preds $B22$126 $B22$125       ; Infreq
$LN279:
        test      dl, 1                                         ;438.21
$LN280:
        je        $B22$129      ; Prob 60%                      ;438.5
                                ; LOE eax edx ebx
$B22$128:                       ; Preds $B22$127                ; Infreq
$LN281:
        xor       edx, 163840                                   ;439.6
                                ; LOE eax edx ebx
$B22$129:                       ; Preds $B22$128 $B22$127       ; Infreq
$LN282:
        sar       edx, 1                                        ;441.5
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+96, edx    ;441.5
$LN283:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+48    ;442.5
        add       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+28    ;442.5
        jmp       $B22$74       ; Prob 100%                     ;442.5
        ALIGN     4
                                ; LOE eax edx ebx
$B22$130:                       ; Preds $B22$70                 ; Infreq
$LN284:
        movzx     ebp, BYTE PTR ?ay_state@@4UAY_STATE@@A+81     ;427.22
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, ecx    ;427.22
        xor       ecx, ecx                                      ;427.22
        cmp       ebp, 1                                        ;427.22
        setne     cl                                            ;427.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+81, cl      ;427.22
        xor       ebp, ebp                                      ;
        jmp       $B22$73       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$131:                       ; Preds $B22$68                 ; Infreq
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, ecx    ;427.22
        xor       ebp, ebp                                      ;
        jmp       $B22$73       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$132:                       ; Preds $B22$55                 ; Infreq
$LN285:
        movzx     ebp, BYTE PTR ?ay_state@@4UAY_STATE@@A+80     ;426.22
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, ecx    ;426.22
        xor       ecx, ecx                                      ;426.22
        cmp       ebp, 1                                        ;426.22
        setne     cl                                            ;426.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+80, cl      ;426.22
        xor       ebp, ebp                                      ;
        jmp       $B22$58       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$133:                       ; Preds $B22$53                 ; Infreq
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, ecx    ;426.22
        xor       ebp, ebp                                      ;
        jmp       $B22$58       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$134:                       ; Preds $B22$40                 ; Infreq
        mov       DWORD PTR [esp+40], ebp                       ;
$LN286:
        movzx     ebp, BYTE PTR ?ay_state@@4UAY_STATE@@A+79     ;425.22
        xor       ecx, ecx                                      ;425.22
        cmp       ebp, 1                                        ;425.22
        setne     cl                                            ;425.22
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+79, cl      ;425.22
        xor       ebp, ebp                                      ;
        jmp       $B22$43       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$135:                       ; Preds $B22$38                 ; Infreq
        xor       ebp, ebp                                      ;
        jmp       $B22$43       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax edx ebx ebp
$B22$136:                       ; Preds $B22$26                 ; Infreq
$LN287:
        mov       ebx, eax                                      ;423.4
        jmp       $B22$28       ; Prob 100%                     ;423.4
        ALIGN     4
                                ; LOE eax edx ebx
$B22$137:                       ; Preds $B22$22                 ; Infreq
$LN288:
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+48    ;407.7
$LN289:
        mov       ebp, edx                                      ;407.43
        shl       ebp, 15                                       ;407.43
$LN290:
        cmp       ecx, ebp                                      ;407.3
        jg        $B22$23       ; Prob 50%                      ;407.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B22$138:                       ; Preds $B22$137                ; Infreq
$LN291:
        add       ebp, ecx                                      ;409.4
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, ebp    ;409.4
        jmp       $B22$23       ; Prob 100%                     ;409.4
        ALIGN     4
                                ; LOE eax edx ebx esi edi
; mark_end;
?AY_update@@YAXH@Z ENDP
.LN?AY_update@@YAXH@Z:
;?AY_update@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_update@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?AY_init@@YAXXZ
; -- Begin  ?AY_init@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?AY_init@@YAXXZ

?AY_init@@YAXXZ	PROC NEAR
$B23$1:                         ; Preds $B23$0

;;; {

$LN292:
        sub       esp, 20                                       ;89.1
$LN293:

;;; 	int i;
;;; 	float out = 21845.0f;

        fld       DWORD PTR _2il0floatpacket$1                  ;91.8
        fld       DWORD PTR _2il0floatpacket$1                  ;91.8
$LN294:

;;; 
;;; 	//ay_state.update_step=(int)((AY_STEP*(float)SOUND_RATE*8.0f + AY_CLOCK/2)/AY_CLOCK);
;;; 	ay_state.update_step=(int)((AY_STEP*(float)SOUND_RATE*8.0f)/AY_CLOCK);
;;; 	//ay_state.update_step=(int)((AY_STEP*(float)SOUND_RATE)/AY_CLOCK);
;;; 
;;; 	ay_state.period[CHANNEL_A] =
;;; 	ay_state.period[CHANNEL_B] =
;;; 	ay_state.period[CHANNEL_C] = ay_state.update_step;
;;; 	ay_state.period[CHANNEL_N] = ay_state.update_step;
;;; 	ay_state.period[CHANNEL_E] = ay_state.update_step>>1;
;;; 	ay_state.count[CHANNEL_A] =
;;;  	ay_state.count[CHANNEL_B] =
;;; 	ay_state.count[CHANNEL_C] = ay_state.update_step;
;;; 	ay_state.count[CHANNEL_N] = 1;
;;; 	ay_state.count[CHANNEL_E] = 1;
;;; 	ay_state.rng = 1;
;;; 	ay_state.noise = 0xff;
;;; 
;;; 	for(i=31;i>0;i--)
;;; 	{
;;; 		ay_state.volTable[i]=out > 21845.0f ? 21845U:(unsigned int)out;
;;; 		out/=1.188502227f;

        fld       DWORD PTR _2il0floatpacket$2                  ;113.8
$LN295:
        mov       eax, 6518                                     ;94.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+84, eax    ;94.2
$LN296:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+24, eax    ;99.2
$LN297:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+20, eax    ;98.2
$LN298:
        mov       edx, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;100.31
$LN299:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+16, eax    ;97.2
$LN300:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+28, edx    ;100.2
$LN301:
        mov       ecx, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;101.31
$LN302:
        shr       ecx, 1                                        ;101.53
$LN303:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+32, ecx    ;101.2
$LN304:
        mov       edx, 31                                       ;110.6
$LN305:
        mov       eax, DWORD PTR ?ay_state@@4UAY_STATE@@A+84    ;104.30
$LN306:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+44, eax    ;104.2
$LN307:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+40, eax    ;103.3
$LN308:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+36, eax    ;102.2
$LN309:
        mov       eax, 1                                        ;105.2
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+48, eax    ;105.2
$LN310:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+52, eax    ;106.2
$LN311:
        mov       BYTE PTR ?ay_state@@4UAY_STATE@@A+82, 255     ;108.2
$LN312:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+96, eax    ;107.2
        jmp       $B23$2        ; Prob 100%                     ;107.2
                                ; LOE edx ebx ebp esi edi f2 f3 f4
$B23$6:                         ; Preds $B23$4
        fxch      st(1)                                         ;
                                ; LOE edx ebx ebp esi edi f2 f3 f4
$B23$2:                         ; Preds $B23$1 $B23$6
$LN313:
        fld       st(1)                                         ;112.62
        fnstcw    [esp]                                         ;112.62
        movzx     eax, WORD PTR [esp]                           ;112.62
        or        eax, 3072                                     ;112.62
        mov       DWORD PTR [esp+8], eax                        ;112.62
        fldcw     [esp+8]                                       ;112.62
        fistp     QWORD PTR [esp+12]                            ;112.62
        fldcw     [esp]                                         ;112.62
        mov       eax, DWORD PTR [esp+12]                       ;112.62
        jmp       $B23$3        ; Prob 100%                     ;112.62
        ALIGN     4
        ALIGN     4
                                ; LOE eax edx ebx ebp esi edi f2 f3 f4
$B23$5:                         ; Preds $B23$4
$LN314:
        mov       eax, 21845                                    ;112.3
        fxch      st(1)                                         ;112.3
                                ; LOE eax edx ebx ebp esi edi f2 f3 f4
$B23$3:                         ; Preds $B23$5 $B23$2
$LN315:
        fdiv      st(1), st                                     ;113.3
$LN316:
        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A[0+edx*4+100], eax ;112.3
$LN317:
        add       edx, -1                                       ;110.15
$LN318:
        test      edx, edx                                      ;110.2
        jle       $B23$7        ; Prob 4%                       ;110.2
                                ; LOE edx ebx ebp esi edi f2 f3 f4
$B23$4:                         ; Preds $B23$3
$LN319:
        fxch      st(1)                                         ;112.3
        fcom      st(2)                                         ;112.3
        fnstsw    ax                                            ;112.3
        sahf                                                    ;112.3
        ja        $B23$5        ; Prob 50%                      ;112.3
        jmp       $B23$6        ; Prob 100%                     ;112.3
        ALIGN     4
                                ; LOE edx ebx ebp esi edi f2 f3 f4
$B23$7:                         ; Preds $B23$3                  ; Infreq
        fstp      st(1)                                         ;
        fstp      st(0)                                         ;
        fstp      st(0)                                         ;
$LN320:

;;; 	}
;;; 	ay_state.volTable[0]=0;

        mov       DWORD PTR ?ay_state@@4UAY_STATE@@A+100, 0     ;115.2
$LN321:

;;; }

        add       esp, 20                                       ;116.1
        ret                                                     ;116.1
        ALIGN     4
                                ; LOE
; mark_end;
?AY_init@@YAXXZ ENDP
.LN?AY_init@@YAXXZ:
;?AY_init@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?AY_init@@YAXXZ
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?ay_state@@4UAY_STATE@@A	DB ?	; pad
	ORG $+226	; pad
	DB ?	; pad
?curr_reg@@4EA	DB 1 DUP (?)	; pad
	DB 3 DUP (?)	; pad
?curr_fn@@4P6AXXZA	DD 1 DUP (?)	; pad
_BSS	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?AY_data_fn@@4QBQ6AXXZB	DD	OFFSET FLAT: ?AY_reg0@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg1@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg2@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg3@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg4@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg5@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg6@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg7@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg8@@YAXXZ
	DD	OFFSET FLAT: ?AY_reg9@@YAXXZ
	DD	OFFSET FLAT: ?AY_regA@@YAXXZ
	DD	OFFSET FLAT: ?AY_regB@@YAXXZ
	DD	OFFSET FLAT: ?AY_regC@@YAXXZ
	DD	OFFSET FLAT: ?AY_regD@@YAXXZ
	DD	OFFSET FLAT: ?AY_regE@@YAXXZ
	DD	OFFSET FLAT: ?AY_regF@@YAXXZ
_2il0floatpacket$1	DD	046aaaa00H
_2il0floatpacket$2	DD	03f9820d7H
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__fltused:BYTE
_DATA	ENDS
; mark_proc_addr_taken ?AY_regF@@YAXXZ;
; mark_proc_addr_taken ?AY_regE@@YAXXZ;
; mark_proc_addr_taken ?AY_regD@@YAXXZ;
; mark_proc_addr_taken ?AY_regC@@YAXXZ;
; mark_proc_addr_taken ?AY_regB@@YAXXZ;
; mark_proc_addr_taken ?AY_regA@@YAXXZ;
; mark_proc_addr_taken ?AY_reg9@@YAXXZ;
; mark_proc_addr_taken ?AY_reg8@@YAXXZ;
; mark_proc_addr_taken ?AY_reg7@@YAXXZ;
; mark_proc_addr_taken ?AY_reg6@@YAXXZ;
; mark_proc_addr_taken ?AY_reg5@@YAXXZ;
; mark_proc_addr_taken ?AY_reg4@@YAXXZ;
; mark_proc_addr_taken ?AY_reg3@@YAXXZ;
; mark_proc_addr_taken ?AY_reg2@@YAXXZ;
; mark_proc_addr_taken ?AY_reg1@@YAXXZ;
; mark_proc_addr_taken ?AY_reg0@@YAXXZ;
EXTRN	?send_byte@@YAXHH@Z:PROC
EXTRN	_div:PROC
	END
