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
;	COMDAT ?do_stats@@YAXHE@Z
; -- Begin  ?do_stats@@YAXHE@Z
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
	PUBLIC ?do_stats@@YAXHE@Z

?do_stats@@YAXHE@Z	PROC NEAR
; parameter 1(type): 4 + esp
; parameter 2(i): 8 + esp
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
$LN2:
        mov       eax, DWORD PTR [esp+4]                        ;19.6
        movzx     edx, BYTE PTR [esp+8]                         ;19.6
        shl       eax, 10                                       ;
$LN3:

;;; 	code_stats[type][i]++;

        add       DWORD PTR ?code_stats@@3PAY0BAA@HA[eax+edx*4], 1 ;21.2

;;; }

$LN4:
        ret                                                     ;22.1
        ALIGN     4
                                ; LOE
; mark_end;
?do_stats@@YAXHE@Z ENDP
.LN?do_stats@@YAXHE@Z:
;?do_stats@@YAXHE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?do_stats@@YAXHE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reset_coverage@@YAXXZ
; -- Begin  ?reset_coverage@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?reset_coverage@@YAXXZ

?reset_coverage@@YAXXZ	PROC NEAR
$B2$1:                          ; Preds $B2$0

;;; {

$LN5:
$LN6:

;;; 	memset(code_stats, 0, sizeof code_stats);

        push      7168                                          ;26.2
        push      0                                             ;26.2
        push      OFFSET FLAT: ?code_stats@@3PAY0BAA@HA         ;26.2
        call      __intel_fast_memset                           ;26.2
                                ; LOE ebx ebp esi edi
$B2$2:                          ; Preds $B2$1
$LN7:

;;; 	memset(coverage, 0, sizeof coverage);

        push      262144                                        ;27.22
        push      0                                             ;27.22
        push      OFFSET FLAT: ?coverage@@3PAHA                 ;27.22
$LN8:
        call      ___intel_VEC_memzero                          ;27.2
                                ; LOE ebx ebp esi edi
$B2$6:                          ; Preds $B2$2
        add       esp, 24                                       ;27.2
                                ; LOE ebx ebp esi edi
$B2$3:                          ; Preds $B2$6
$LN9:

;;; 	pc_track_pos = 0;

        mov       DWORD PTR ?pc_track_pos@@3HA, 0               ;28.2

;;; }

$LN10:
        ret                                                     ;29.1
        ALIGN     4
                                ; LOE
; mark_end;
?reset_coverage@@YAXXZ ENDP
.LN?reset_coverage@@YAXXZ:
;?reset_coverage@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reset_coverage@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?mark_type@@YAXGH@Z
; -- Begin  ?mark_type@@YAXGH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?mark_type@@YAXGH@Z

?mark_type@@YAXGH@Z	PROC NEAR
; parameter 1(address): 4 + esp
; parameter 2(type): 8 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN11:
$LN12:
        movzx     edx, WORD PTR [esp+4]                         ;31.6
        mov       eax, DWORD PTR [esp+8]                        ;31.6
$LN13:

;;; 	coverage[address] |= type;

        or        DWORD PTR ?coverage@@3PAHA[0+edx*4], eax      ;33.2

;;; }

$LN14:
        ret                                                     ;34.1
        ALIGN     4
                                ; LOE
; mark_end;
?mark_type@@YAXGH@Z ENDP
.LN?mark_type@@YAXGH@Z:
;?mark_type@@YAXGH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?mark_type@@YAXGH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pc_trace@@YAXG@Z
; -- Begin  ?pc_trace@@YAXG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?pc_trace@@YAXG@Z

?pc_trace@@YAXG@Z	PROC NEAR
; parameter 1(address): 4 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN15:
$LN16:
        movzx     eax, WORD PTR [esp+4]                         ;36.6
$LN17:

;;; 	pc_track[pc_track_pos++] = address;

        mov       edx, DWORD PTR ?pc_track_pos@@3HA             ;38.11
        lea       ecx, DWORD PTR [edx+1]                        ;38.11
$LN18:

;;; 	pc_track_pos&=511;

        and       ecx, 511                                      ;39.2
$LN19:
        mov       WORD PTR ?pc_track@@3PAGA[0+edx*2], ax        ;38.2
$LN20:
        mov       DWORD PTR ?pc_track_pos@@3HA, ecx             ;39.2

;;; }

$LN21:
        ret                                                     ;40.1
        ALIGN     4
                                ; LOE
; mark_end;
?pc_trace@@YAXG@Z ENDP
.LN?pc_trace@@YAXG@Z:
;?pc_trace@@YAXG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pc_trace@@YAXG@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
	ALIGN 004H
	PUBLIC ?code_stats@@3PAY0BAA@HA
?code_stats@@3PAY0BAA@HA	DB ?	; pad
	ORG $+7166	; pad
	DB ?	; pad
	PUBLIC ?coverage@@3PAHA
?coverage@@3PAHA	DB ?	; pad
	ORG $+262142	; pad
	DB ?	; pad
	DB ?	; pad
	ORG $+510	; pad
	DB ?	; pad
	PUBLIC ?pc_track@@3PAGA
?pc_track@@3PAGA	DB ?	; pad
	ORG $+1022	; pad
	DB ?	; pad
	PUBLIC ?pc_track_pos@@3HA
?pc_track_pos@@3HA	DD 1 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
EXTRN	___intel_VEC_memzero:PROC
EXTRN	__intel_fast_memset:PROC
	END
