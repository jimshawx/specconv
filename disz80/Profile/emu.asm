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
;	COMDAT ?incr@@YAXXZ
; -- Begin  ?incr@@YAXXZ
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
	PUBLIC ?incr@@YAXXZ

?incr@@YAXXZ	PROC NEAR
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
$LN2:

;;; 	unsigned char c;
;;; 	c = regs.r&0x80;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;776.6
$LN3:
        mov       eax, edx                                      ;776.13
        and       eax, -128                                     ;776.13
$LN4:

;;; 	regs.r++;

        add       edx, 1                                        ;777.2
$LN5:

;;; 	regs.r&=0x7f;

        and       edx, 127                                      ;778.2
$LN6:

;;; 	regs.r |= c;

        or        edx, eax                                      ;779.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, dl          ;779.2

;;; }

$LN7:
        ret                                                     ;780.1
        ALIGN     4
                                ; LOE
; mark_end;
?incr@@YAXXZ ENDP
.LN?incr@@YAXXZ:
;?incr@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?incr@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_regs@@YAPAUREG_PACK@@XZ
; -- Begin  ?get_regs@@YAPAUREG_PACK@@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ?get_regs@@YAPAUREG_PACK@@XZ

?get_regs@@YAPAUREG_PACK@@XZ	PROC NEAR
$B2$1:                          ; Preds $B2$0

;;; {

$LN8:
$LN9:

;;; return &regs;

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A        ;66.8
        ret                                                     ;66.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_regs@@YAPAUREG_PACK@@XZ ENDP
.LN?get_regs@@YAPAUREG_PACK@@XZ:
;?get_regs@@YAPAUREG_PACK@@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_regs@@YAPAUREG_PACK@@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?getr@@YAEXZ
; -- Begin  ?getr@@YAEXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?getr@@YAEXZ

?getr@@YAEXZ	PROC NEAR
$B3$1:                          ; Preds $B3$0

;;; {

$LN10:
$LN11:

;;; return (regs.r&0x7f)|regs.r7;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;764.9
$LN12:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+14         ;764.22
$LN13:
        and       eax, 127                                      ;764.16
$LN14:
        or        eax, edx                                      ;764.22
        movzx     eax, al                                       ;764.22
        ret                                                     ;764.22
        ALIGN     4
                                ; LOE
; mark_end;
?getr@@YAEXZ ENDP
.LN?getr@@YAEXZ:
;?getr@@YAEXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?getr@@YAEXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bci16@@YAXXZ
; -- Begin  ?ld_bci16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bci16@@YAXXZ	PROC NEAR PRIVATE
$B4$1:                          ; Preds $B4$0

;;; {

$LN15:
$LN16:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;792.2
        add       eax, 10                                       ;792.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;792.2
$LN17:

;;; 	regs.w.bc = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;793.14
                                ; LOE eax ebx ebp esi edi
$B4$2:                          ; Preds $B4$1
$LN18:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, ax           ;793.2

;;; }

$LN19:
        ret                                                     ;794.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bci16@@YAXXZ ENDP
.LN?ld_bci16@@YAXXZ:
;?ld_bci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bca@@YAXXZ
; -- Begin  ?ld_bca@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bca@@YAXXZ	PROC NEAR PRIVATE
$B5$1:                          ; Preds $B5$0

;;; {

$LN20:
$LN21:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;798.2
$LN22:

;;; 	machine->poke(regs.w.bc, regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;799.16
$LN23:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;799.27
$LN24:
        add       eax, 7                                        ;798.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;798.2
$LN25:
        push      edx                                           ;799.27
        push      ecx                                           ;799.27
$LN26:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;799.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;799.11
                                ; LOE ebx ebp esi edi
$B5$2:                          ; Preds $B5$1

;;; }

$LN27:
        ret                                                     ;800.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bca@@YAXXZ ENDP
.LN?ld_bca@@YAXXZ:
;?ld_bca@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bca@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_bc@@YAXXZ
; -- Begin  ?inc_bc@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_bc@@YAXXZ	PROC NEAR PRIVATE
$B6$1:                          ; Preds $B6$0

;;; {

$LN28:
$LN29:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;804.2
$LN30:

;;; 	regs.w.bc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;805.2
$LN31:
        add       eax, 6                                        ;804.2
$LN32:
        add       edx, 1                                        ;805.2
$LN33:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;804.2
$LN34:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, dx           ;805.2

;;; }

$LN35:
        ret                                                     ;806.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_bc@@YAXXZ ENDP
.LN?inc_bc@@YAXXZ:
;?inc_bc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_bc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_b@@YAXXZ
; -- Begin  ?inc_b@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_b@@YAXXZ	PROC NEAR PRIVATE
$B7$1:                          ; Preds $B7$0

;;; {

$LN36:
        push      esi                                           ;809.1
$LN37:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;810.2
        add       edx, 4                                        ;810.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;810.2
$LN38:

;;; 	inc8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;811.2
        call      ?inc8@@YAXPAE@Z                               ;811.2
                                ; LOE ebx ebp esi edi
$B7$2:                          ; Preds $B7$1
$LN39:

;;; }

        pop       ecx                                           ;812.1
        ret                                                     ;812.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_b@@YAXXZ ENDP
.LN?inc_b@@YAXXZ:
;?inc_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc8@@YAXPAE@Z
; -- Begin  ?inc8@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?inc8@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(r): eax
$B8$1:                          ; Preds $B8$0

;;; {

$LN40:
$LN41:

;;; 	regs.b.f &= FLAGS_CF;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;654.2
        and       ecx, 1                                        ;654.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;654.2
$LN42:

;;; 	if (*r==0x7f)

        movzx     edx, BYTE PTR [eax]                           ;655.7
$LN43:
        cmp       edx, 127                                      ;655.2
        jne       $B8$3         ; Prob 84%                      ;655.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B8$2:                          ; Preds $B8$1
$LN44:

;;; 		regs.b.f |= FLAGS_PF;

        or        ecx, 4                                        ;656.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;656.3
$LN45:

;;; 	regs.b.f |= ((*r&0xf)+1)&FLAGS_HF;

        movzx     edx, BYTE PTR [eax]                           ;657.17
                                ; LOE eax edx ecx ebx ebp esi edi
$B8$3:                          ; Preds $B8$2 $B8$1
$LN46:
        and       edx, 15                                       ;657.19
$LN47:
        add       edx, 1                                        ;657.24
$LN48:
        and       edx, 16                                       ;657.27
$LN49:
        or        ecx, edx                                      ;657.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;657.2
$LN50:

;;; 	(*r)++;

        movzx     edx, BYTE PTR [eax]                           ;658.2
        add       edx, 1                                        ;658.2
        mov       BYTE PTR [eax], dl                            ;658.2
$LN51:

;;; 	regs.b.f |= *r&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, -88                                      ;659.17
$LN52:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;659.2
        or        ecx, edx                                      ;659.2
        movzx     ecx, cl                                       ;659.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;659.2
$LN53:

;;; 	if (!*r)

        movzx     eax, BYTE PTR [eax]                           ;660.8
$LN54:
        test      eax, eax                                      ;660.2
        jne       $B8$5         ; Prob 50%                      ;660.2
                                ; LOE ecx ebx ebp esi edi
$B8$4:                          ; Preds $B8$3
$LN55:

;;; 		regs.b.f |= FLAGS_ZF;

        or        ecx, -192                                     ;661.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;661.3
                                ; LOE ebx ebp esi edi
$B8$5:                          ; Preds $B8$4 $B8$3

;;; }

$LN56:
        ret                                                     ;662.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc8@@YAXPAE@Z ENDP
.LN?inc8@@YAXPAE@Z:
;?inc8@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc8@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_b@@YAXXZ
; -- Begin  ?dec_b@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_b@@YAXXZ	PROC NEAR PRIVATE
$B9$1:                          ; Preds $B9$0

;;; {

$LN57:
        push      esi                                           ;815.1
$LN58:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;816.2
        add       edx, 4                                        ;816.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;816.2
$LN59:

;;; 	dec8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;817.2
        call      ?dec8@@YAXPAE@Z                               ;817.2
                                ; LOE ebx ebp esi edi
$B9$2:                          ; Preds $B9$1
$LN60:

;;; }

        pop       ecx                                           ;818.1
        ret                                                     ;818.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_b@@YAXXZ ENDP
.LN?dec_b@@YAXXZ:
;?dec_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec8@@YAXPAE@Z
; -- Begin  ?dec8@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?dec8@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(r): eax
$B10$1:                         ; Preds $B10$0

;;; {

$LN61:
$LN62:

;;; 	regs.b.f &= FLAGS_CF;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;666.2
        and       ecx, 1                                        ;666.2
$LN63:

;;; 	regs.b.f |= FLAGS_NF;

        or        ecx, 2                                        ;667.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;667.2
$LN64:

;;; 	if (*r==0x80)

        movzx     edx, BYTE PTR [eax]                           ;668.7
$LN65:
        cmp       edx, 128                                      ;668.2
        jne       $B10$3        ; Prob 84%                      ;668.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B10$2:                         ; Preds $B10$1
$LN66:

;;; 		regs.b.f |= FLAGS_PF;

        or        ecx, 4                                        ;669.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;669.3
$LN67:

;;; 	regs.b.f |= ((*r&0xf)-1)&FLAGS_HF;

        movzx     edx, BYTE PTR [eax]                           ;670.17
                                ; LOE eax edx ecx ebx ebp esi edi
$B10$3:                         ; Preds $B10$2 $B10$1
$LN68:
        and       edx, 15                                       ;670.19
$LN69:
        add       edx, -1                                       ;670.24
$LN70:
        and       edx, 16                                       ;670.27
$LN71:
        or        ecx, edx                                      ;670.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;670.2
$LN72:

;;; 	(*r)--;

        movzx     edx, BYTE PTR [eax]                           ;671.2
        add       edx, -1                                       ;671.2
        mov       BYTE PTR [eax], dl                            ;671.2
$LN73:

;;; 	regs.b.f |= *r&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, -88                                      ;672.17
$LN74:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;672.2
        or        ecx, edx                                      ;672.2
        movzx     ecx, cl                                       ;672.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;672.2
$LN75:

;;; 	if (!*r)

        movzx     eax, BYTE PTR [eax]                           ;673.8
$LN76:
        test      eax, eax                                      ;673.2
        jne       $B10$5        ; Prob 50%                      ;673.2
                                ; LOE ecx ebx ebp esi edi
$B10$4:                         ; Preds $B10$3
$LN77:

;;; 		regs.b.f |= FLAGS_ZF;

        or        ecx, -192                                     ;674.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;674.3
                                ; LOE ebx ebp esi edi
$B10$5:                         ; Preds $B10$4 $B10$3

;;; }

$LN78:
        ret                                                     ;675.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec8@@YAXPAE@Z ENDP
.LN?dec8@@YAXPAE@Z:
;?dec8@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec8@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bi8@@YAXXZ
; -- Begin  ?ld_bi8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bi8@@YAXXZ	PROC NEAR PRIVATE
$B11$1:                         ; Preds $B11$0

;;; {

$LN79:
$LN80:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;822.2
$LN81:

;;; 	regs.b.b = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;823.13
        push      ecx                                           ;823.13
$LN82:
        add       eax, 7                                        ;822.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;822.2
$LN83:
        lea       edx, DWORD PTR [ecx+1]                        ;823.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;823.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;823.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;823.13
                                ; LOE eax ebx ebp esi edi
$B11$2:                         ; Preds $B11$1
$LN84:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, al           ;823.2

;;; }

$LN85:
        ret                                                     ;824.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bi8@@YAXXZ ENDP
.LN?ld_bi8@@YAXXZ:
;?ld_bi8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bi8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rlca@@YAXXZ
; -- Begin  ?rlca@@YAXXZ
; mark_begin;
       ALIGN     4

?rlca@@YAXXZ	PROC NEAR PRIVATE
$B12$1:                         ; Preds $B12$0

;;; {

$LN86:
        push      ebx                                           ;828.1
$LN87:

;;; 	unsigned char b;
;;;  
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;831.2
        add       eax, 4                                        ;831.2
$LN88:

;;; 
;;; 	b = regs.b.a&0x80;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;833.6
$LN89:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;831.2
$LN90:

;;; 
;;; 	regs.b.f &= FLAGS_PF|FLAGS_SF|FLAGS_ZF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;835.2
$LN91:
        mov       edx, ebx                                      ;833.15
        and       edx, 128                                      ;833.15
$LN92:
        and       eax, 196                                      ;835.2
$LN93:

;;; 	if (b)

        test      edx, edx                                      ;836.2
        je        $B12$3        ; Prob 50%                      ;836.2
                                ; LOE eax edx ebx ebp esi edi
$B12$2:                         ; Preds $B12$1
$LN94:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, 1                                        ;837.3
                                ; LOE eax edx ebx ebp esi edi
$B12$3:                         ; Preds $B12$2 $B12$1
$LN95:

;;; 
;;; 	regs.b.a<<=1;

        add       ebx, ebx                                      ;839.2

;;; 	regs.b.a |= !!b;

$LN96:
        xor       ecx, ecx                                      ;840.2
        test      edx, edx                                      ;840.2
        setne     cl                                            ;840.2
        or        ebx, ecx                                      ;840.2
        movzx     ebx, bl                                       ;840.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, bl           ;840.2
$LN97:

;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        and       ebx, 40                                       ;841.23
$LN98:
        or        eax, ebx                                      ;841.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;841.2

;;; }

$LN99:
        pop       ebx                                           ;842.1
        ret                                                     ;842.1
        ALIGN     4
                                ; LOE
; mark_end;
?rlca@@YAXXZ ENDP
.LN?rlca@@YAXXZ:
;?rlca@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rlca@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?exafaf@@YAXXZ
; -- Begin  ?exafaf@@YAXXZ
; mark_begin;
       ALIGN     4

?exafaf@@YAXXZ	PROC NEAR PRIVATE
$B13$1:                         ; Preds $B13$0

;;; {

$LN100:
$LN101:

;;; 	unsigned short t;
;;; 
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;848.2
$LN102:

;;; 
;;; 	t = regs.w.af;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A            ;850.6
$LN103:

;;; 	regs.w.af = regs.exregs.af;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+24         ;851.14
$LN104:
        add       eax, 4                                        ;848.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;848.2
$LN105:
        mov       WORD PTR ?regs@@4UREG_PACK@@A, dx             ;851.2
$LN106:

;;; 	regs.exregs.af = t;

        mov       WORD PTR ?regs@@4UREG_PACK@@A+24, cx          ;852.2

;;; }

$LN107:
        ret                                                     ;853.1
        ALIGN     4
                                ; LOE
; mark_end;
?exafaf@@YAXXZ ENDP
.LN?exafaf@@YAXXZ:
;?exafaf@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?exafaf@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_hlbc@@YAXXZ
; -- Begin  ?add_hlbc@@YAXXZ
; mark_begin;
       ALIGN     4

?add_hlbc@@YAXXZ	PROC NEAR PRIVATE
$B14$1:                         ; Preds $B14$0

;;; {

$LN108:
        sub       esp, 8                                        ;856.1
$LN109:

;;; 	cycles_used += 11;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;857.2
$LN110:

;;; 	regs.secret = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;858.16
$LN111:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, dl          ;858.2
$LN112:
        add       ecx, 11                                       ;857.2
$LN113:

;;; 	add16(&regs.w.hl, regs.w.bc);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;859.20
$LN114:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;857.2
$LN115:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;859.2
        call      ?add16@@YAXPAGG@Z                             ;859.2
                                ; LOE ebx ebp esi edi
$B14$2:                         ; Preds $B14$1
$LN116:

;;; }

        add       esp, 8                                        ;860.1
        ret                                                     ;860.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_hlbc@@YAXXZ ENDP
.LN?add_hlbc@@YAXXZ:
;?add_hlbc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_hlbc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add16@@YAXPAGG@Z
; -- Begin  ?add16@@YAXPAGG@Z
; mark_begin;
       ALIGN     4

?add16@@YAXPAGG@Z	PROC NEAR PRIVATE
; parameter 1(d): eax
; parameter 2(r): edx
$B15$1:                         ; Preds $B15$0

;;; {

$LN117:
        push      ebx                                           ;682.1
        mov       ecx, edx                                      ;682.1
$LN118:

;;; 	unsigned int v;
;;; 
;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_PF;
;;; 	v = (unsigned int)*d+r;

        movzx     ebx, cx                                       ;686.23
$LN119:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;685.2
        and       edx, 196                                      ;685.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;685.2
$LN120:
        movzx     ecx, WORD PTR [eax]                           ;686.21
$LN121:
        add       ebx, ecx                                      ;686.23
$LN122:

;;; 	if (v&0x10000)

        test      ebx, 65536                                    ;687.8
$LN123:
        je        $B15$3        ; Prob 50%                      ;687.2
                                ; LOE eax edx ebx ebp esi edi
$B15$2:                         ; Preds $B15$1
$LN124:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;688.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;688.3
                                ; LOE eax ebx ebp esi edi
$B15$3:                         ; Preds $B15$2 $B15$1
$LN125:

;;; 
;;; 	*d = (unsigned short)v;

        movzx     edx, bx                                       ;690.23
$LN126:
        mov       WORD PTR [eax], dx                            ;690.2
$LN127:

;;; 	regs.b.f |= (*d>>8)&(FLAGS_XF|FLAGS_YF|FLAGS_HF);

        sar       edx, 8                                        ;691.19
$LN128:
        and       edx, 56                                       ;691.22
$LN129:
        or        BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;691.2

;;; }

$LN130:
        pop       ebx                                           ;692.1
        ret                                                     ;692.1
        ALIGN     4
                                ; LOE
; mark_end;
?add16@@YAXPAGG@Z ENDP
.LN?add16@@YAXPAGG@Z:
;?add16@@YAXPAGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add16@@YAXPAGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_abc@@YAXXZ
; -- Begin  ?ld_abc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_abc@@YAXXZ	PROC NEAR PRIVATE
$B16$1:                         ; Preds $B16$0

;;; {

$LN131:
$LN132:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;864.2
$LN133:

;;; 	regs.b.a = machine->peek(regs.w.bc);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;865.27
$LN134:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;865.22
$LN135:
        add       eax, 7                                        ;864.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;864.2
$LN136:
        push      edx                                           ;865.27
$LN137:
        call      ?peek@MACHINE@@QAEEG@Z                        ;865.22
                                ; LOE eax ebx ebp esi edi
$B16$2:                         ; Preds $B16$1
$LN138:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;865.2

;;; }

$LN139:
        ret                                                     ;866.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_abc@@YAXXZ ENDP
.LN?ld_abc@@YAXXZ:
;?ld_abc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_abc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_bc@@YAXXZ
; -- Begin  ?dec_bc@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_bc@@YAXXZ	PROC NEAR PRIVATE
$B17$1:                         ; Preds $B17$0

;;; {

$LN140:
$LN141:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;870.2
$LN142:

;;; 	regs.w.bc--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;871.2
$LN143:
        add       eax, 6                                        ;870.2
$LN144:
        add       edx, -1                                       ;871.2
$LN145:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;870.2
$LN146:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, dx           ;871.2

;;; }

$LN147:
        ret                                                     ;872.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_bc@@YAXXZ ENDP
.LN?dec_bc@@YAXXZ:
;?dec_bc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_bc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_c@@YAXXZ
; -- Begin  ?inc_c@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_c@@YAXXZ	PROC NEAR PRIVATE
$B18$1:                         ; Preds $B18$0

;;; {

$LN148:
        push      esi                                           ;875.1
$LN149:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;876.2
        add       edx, 4                                        ;876.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;876.2
$LN150:

;;; 	inc8(&regs.b.c);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;877.2
        call      ?inc8@@YAXPAE@Z                               ;877.2
                                ; LOE ebx ebp esi edi
$B18$2:                         ; Preds $B18$1
$LN151:

;;; }

        pop       ecx                                           ;878.1
        ret                                                     ;878.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_c@@YAXXZ ENDP
.LN?inc_c@@YAXXZ:
;?inc_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_c@@YAXXZ
; -- Begin  ?dec_c@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_c@@YAXXZ	PROC NEAR PRIVATE
$B19$1:                         ; Preds $B19$0

;;; {

$LN152:
        push      esi                                           ;881.1
$LN153:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;882.2
        add       edx, 4                                        ;882.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;882.2
$LN154:

;;; 	dec8(&regs.b.c);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;883.2
        call      ?dec8@@YAXPAE@Z                               ;883.2
                                ; LOE ebx ebp esi edi
$B19$2:                         ; Preds $B19$1
$LN155:

;;; }

        pop       ecx                                           ;884.1
        ret                                                     ;884.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_c@@YAXXZ ENDP
.LN?dec_c@@YAXXZ:
;?dec_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ci8@@YAXXZ
; -- Begin  ?ld_ci8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ci8@@YAXXZ	PROC NEAR PRIVATE
$B20$1:                         ; Preds $B20$0

;;; {

$LN156:
$LN157:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;888.2
$LN158:

;;; 	regs.b.c = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;889.13
        push      ecx                                           ;889.13
$LN159:
        add       eax, 7                                        ;888.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;888.2
$LN160:
        lea       edx, DWORD PTR [ecx+1]                        ;889.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;889.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;889.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;889.13
                                ; LOE eax ebx ebp esi edi
$B20$2:                         ; Preds $B20$1
$LN161:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, al           ;889.2

;;; }

$LN162:
        ret                                                     ;890.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ci8@@YAXXZ ENDP
.LN?ld_ci8@@YAXXZ:
;?ld_ci8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ci8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rrca@@YAXXZ
; -- Begin  ?rrca@@YAXXZ
; mark_begin;
       ALIGN     4

?rrca@@YAXXZ	PROC NEAR PRIVATE
$B21$1:                         ; Preds $B21$0

;;; {

$LN163:
$LN164:

;;; 	unsigned char b;
;;; 	
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;896.2
$LN165:

;;; 	b = regs.b.a&0x1;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;897.6
$LN166:
        add       eax, 4                                        ;896.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;896.2
$LN167:

;;; 	regs.b.f &= FLAGS_PF|FLAGS_SF|FLAGS_ZF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;898.2
$LN168:
        mov       edx, ecx                                      ;897.15
        and       edx, 1                                        ;897.15
$LN169:
        and       eax, 196                                      ;898.2
$LN170:

;;; 	if (b)

        test      edx, edx                                      ;899.2
        je        $B21$3        ; Prob 50%                      ;899.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$2:                         ; Preds $B21$1
$LN171:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, 1                                        ;900.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B21$3:                         ; Preds $B21$2 $B21$1
$LN172:

;;; 
;;; 	regs.b.a>>=1;

        shr       ecx, 1                                        ;902.2
$LN173:

;;; 	regs.b.a |= b<<7;

        shl       edx, 7                                        ;903.17
$LN174:
        or        ecx, edx                                      ;903.2
        movzx     ecx, cl                                       ;903.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, cl           ;903.2
$LN175:

;;; 
;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        and       ecx, 40                                       ;905.23
$LN176:
        or        eax, ecx                                      ;905.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;905.2

;;; }

$LN177:
        ret                                                     ;906.1
        ALIGN     4
                                ; LOE
; mark_end;
?rrca@@YAXXZ ENDP
.LN?rrca@@YAXXZ:
;?rrca@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rrca@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?djnz@@YAXXZ
; -- Begin  ?djnz@@YAXXZ
; mark_begin;
       ALIGN     4

?djnz@@YAXXZ	PROC NEAR PRIVATE
$B22$1:                         ; Preds $B22$0

;;; {

$LN178:
$LN179:

;;; 	regs.b.b--;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;910.2
        add       eax, -1                                       ;910.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, al           ;910.2
$LN180:

;;; 	if (regs.b.b)

        movzx     eax, al                                       ;911.6
$LN181:
        test      eax, eax                                      ;911.2
        jne       $B22$3        ; Prob 22%                      ;911.2
                                ; LOE ebx ebp esi edi
$B22$2:                         ; Preds $B22$1
$LN182:

;;; 	{
;;; 		cycles_used += 13;
;;; 		regs.pc += (signed char)get_imm8();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;918.3
$LN183:

;;; 		regs.pc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;919.3
$LN184:
        add       eax, 8                                        ;918.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;918.3
$LN185:
        add       edx, 1                                        ;919.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;919.3
        ret                                                     ;919.3
                                ; LOE ebx ebp esi edi
$B22$3:                         ; Preds $B22$1
$LN186:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;913.3
$LN187:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;914.27
        push      ecx                                           ;914.27
$LN188:
        add       eax, 13                                       ;913.3
$LN189:
        lea       edx, DWORD PTR [ecx+1]                        ;914.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;914.27
$LN190:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;913.3
$LN191:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;914.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;914.27
                                ; LOE eax ebx ebp esi edi
$B22$4:                         ; Preds $B22$3
        movsx     eax, al                                       ;914.27
$LN192:
        add       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;914.3
                                ; LOE ebx ebp esi edi
$B22$5:                         ; Preds $B22$4

;;; 	}
;;; }

$LN193:
        ret                                                     ;921.1
        ALIGN     4
                                ; LOE
; mark_end;
?djnz@@YAXXZ ENDP
.LN?djnz@@YAXXZ:
;?djnz@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?djnz@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dei16@@YAXXZ
; -- Begin  ?ld_dei16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dei16@@YAXXZ	PROC NEAR PRIVATE
$B23$1:                         ; Preds $B23$0

;;; {

$LN194:
$LN195:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;925.2
        add       eax, 10                                       ;925.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;925.2
$LN196:

;;; 	regs.w.de = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;926.14
                                ; LOE eax ebx ebp esi edi
$B23$2:                         ; Preds $B23$1
$LN197:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, ax           ;926.2

;;; }

$LN198:
        ret                                                     ;927.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dei16@@YAXXZ ENDP
.LN?ld_dei16@@YAXXZ:
;?ld_dei16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dei16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dea@@YAXXZ
; -- Begin  ?ld_dea@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dea@@YAXXZ	PROC NEAR PRIVATE
$B24$1:                         ; Preds $B24$0

;;; {

$LN199:
$LN200:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;931.2
$LN201:

;;; 	machine->poke(regs.w.de, regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;932.16
$LN202:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;932.27
$LN203:
        add       eax, 7                                        ;931.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;931.2
$LN204:
        push      edx                                           ;932.27
        push      ecx                                           ;932.27
$LN205:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;932.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;932.11
                                ; LOE ebx ebp esi edi
$B24$2:                         ; Preds $B24$1

;;; }

$LN206:
        ret                                                     ;933.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dea@@YAXXZ ENDP
.LN?ld_dea@@YAXXZ:
;?ld_dea@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dea@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_de@@YAXXZ
; -- Begin  ?inc_de@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_de@@YAXXZ	PROC NEAR PRIVATE
$B25$1:                         ; Preds $B25$0

;;; {

$LN207:
$LN208:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;937.2
$LN209:

;;; 	regs.w.de++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;938.2
$LN210:
        add       eax, 6                                        ;937.2
$LN211:
        add       edx, 1                                        ;938.2
$LN212:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;937.2
$LN213:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, dx           ;938.2

;;; }

$LN214:
        ret                                                     ;939.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_de@@YAXXZ ENDP
.LN?inc_de@@YAXXZ:
;?inc_de@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_de@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_d@@YAXXZ
; -- Begin  ?inc_d@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_d@@YAXXZ	PROC NEAR PRIVATE
$B26$1:                         ; Preds $B26$0

;;; {

$LN215:
        push      esi                                           ;942.1
$LN216:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;943.2
        add       edx, 4                                        ;943.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;943.2
$LN217:

;;; 	inc8(&regs.b.d);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;944.2
        call      ?inc8@@YAXPAE@Z                               ;944.2
                                ; LOE ebx ebp esi edi
$B26$2:                         ; Preds $B26$1
$LN218:

;;; }

        pop       ecx                                           ;945.1
        ret                                                     ;945.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_d@@YAXXZ ENDP
.LN?inc_d@@YAXXZ:
;?inc_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_d@@YAXXZ
; -- Begin  ?dec_d@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_d@@YAXXZ	PROC NEAR PRIVATE
$B27$1:                         ; Preds $B27$0

;;; {

$LN219:
        push      esi                                           ;948.1
$LN220:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;949.2
        add       edx, 4                                        ;949.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;949.2
$LN221:

;;; 	dec8(&regs.b.d);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;950.2
        call      ?dec8@@YAXPAE@Z                               ;950.2
                                ; LOE ebx ebp esi edi
$B27$2:                         ; Preds $B27$1
$LN222:

;;; }

        pop       ecx                                           ;951.1
        ret                                                     ;951.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_d@@YAXXZ ENDP
.LN?dec_d@@YAXXZ:
;?dec_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_di8@@YAXXZ
; -- Begin  ?ld_di8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_di8@@YAXXZ	PROC NEAR PRIVATE
$B28$1:                         ; Preds $B28$0

;;; {

$LN223:
$LN224:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;955.2
$LN225:

;;; 	regs.b.d = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;956.13
        push      ecx                                           ;956.13
$LN226:
        add       eax, 7                                        ;955.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;955.2
$LN227:
        lea       edx, DWORD PTR [ecx+1]                        ;956.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;956.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;956.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;956.13
                                ; LOE eax ebx ebp esi edi
$B28$2:                         ; Preds $B28$1
$LN228:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, al           ;956.2

;;; }

$LN229:
        ret                                                     ;957.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_di8@@YAXXZ ENDP
.LN?ld_di8@@YAXXZ:
;?ld_di8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_di8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rla@@YAXXZ
; -- Begin  ?rla@@YAXXZ
; mark_begin;
       ALIGN     4

?rla@@YAXXZ	PROC NEAR PRIVATE
$B29$1:                         ; Preds $B29$0

;;; {

$LN230:
        push      ebx                                           ;960.1
$LN231:

;;; 	unsigned char b;
;;; 	unsigned char c;
;;; 
;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;964.2
        add       edx, 4                                        ;964.2
$LN232:

;;; 	
;;; 	c = (unsigned char)!!(regs.b.f&FLAGS_CF);
;;; 
;;; 	regs.b.f &= FLAGS_PF|FLAGS_SF|FLAGS_ZF;
;;; 
;;; 	b = regs.b.a&0x80;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;970.6
$LN233:
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;964.2
$LN234:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;966.24
$LN235:
        mov       ecx, edx                                      ;966.33
        and       ecx, 1                                        ;966.33
$LN236:
        and       edx, 196                                      ;968.2
$LN237:
        mov       eax, ebx                                      ;970.15
        and       eax, 128                                      ;970.15
$LN238:

;;; 	regs.b.a<<=1;

        add       ebx, ebx                                      ;971.2
$LN239:

;;; 	regs.b.a |= c;

        or        ebx, ecx                                      ;972.2
        movzx     ebx, bl                                       ;972.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, bl           ;972.2
$LN240:

;;; 
;;; 	if (b)

        test      eax, eax                                      ;974.2
        je        $B29$3        ; Prob 50%                      ;974.2
                                ; LOE edx ebx ebp esi edi
$B29$2:                         ; Preds $B29$1
$LN241:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, 1                                        ;975.3
                                ; LOE edx ebx ebp esi edi
$B29$3:                         ; Preds $B29$2 $B29$1
$LN242:

;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        and       ebx, 40                                       ;976.23
$LN243:
        or        edx, ebx                                      ;976.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;976.2

;;; }

$LN244:
        pop       ebx                                           ;977.1
        ret                                                     ;977.1
        ALIGN     4
                                ; LOE
; mark_end;
?rla@@YAXXZ ENDP
.LN?rla@@YAXXZ:
;?rla@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rla@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jr@@YAXXZ
; -- Begin  ?jr@@YAXXZ
; mark_begin;
       ALIGN     4

?jr@@YAXXZ	PROC NEAR PRIVATE
$B30$1:                         ; Preds $B30$0

;;; {

$LN245:
$LN246:

;;; 	cycles_used += 12;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;981.2
$LN247:

;;; 	regs.pc += (signed char)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;982.26
        push      ecx                                           ;982.26
$LN248:
        add       eax, 12                                       ;981.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;981.2
$LN249:
        lea       edx, DWORD PTR [ecx+1]                        ;982.26
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;982.26
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;982.26
        call      ?peekc@MACHINE@@QAEEG@Z                       ;982.26
                                ; LOE eax ebx ebp esi edi
$B30$2:                         ; Preds $B30$1
$LN250:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;982.2
$LN251:
        movsx     eax, al                                       ;982.26
$LN252:
        add       edx, eax                                      ;982.2
        movzx     ecx, dx                                       ;982.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, cx          ;982.2
$LN253:

;;; 	regs.secret = (unsigned char)(regs.pc>>8);

        sar       ecx, 8                                        ;983.41
$LN254:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, cl          ;983.2

;;; }

$LN255:
        ret                                                     ;984.1
        ALIGN     4
                                ; LOE
; mark_end;
?jr@@YAXXZ ENDP
.LN?jr@@YAXXZ:
;?jr@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jr@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_hlde@@YAXXZ
; -- Begin  ?add_hlde@@YAXXZ
; mark_begin;
       ALIGN     4

?add_hlde@@YAXXZ	PROC NEAR PRIVATE
$B31$1:                         ; Preds $B31$0

;;; {

$LN256:
        sub       esp, 8                                        ;987.1
$LN257:

;;; 	cycles_used += 11;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;988.2
$LN258:

;;; 	regs.secret = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;989.16
$LN259:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, dl          ;989.2
$LN260:
        add       ecx, 11                                       ;988.2
$LN261:

;;; 	add16(&regs.w.hl, regs.w.de);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;990.20
$LN262:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;988.2
$LN263:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;990.2
        call      ?add16@@YAXPAGG@Z                             ;990.2
                                ; LOE ebx ebp esi edi
$B31$2:                         ; Preds $B31$1
$LN264:

;;; }

        add       esp, 8                                        ;991.1
        ret                                                     ;991.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_hlde@@YAXXZ ENDP
.LN?add_hlde@@YAXXZ:
;?add_hlde@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_hlde@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ade@@YAXXZ
; -- Begin  ?ld_ade@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ade@@YAXXZ	PROC NEAR PRIVATE
$B32$1:                         ; Preds $B32$0

;;; {

$LN265:
$LN266:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;995.2
$LN267:

;;; 	regs.b.a = machine->peek(regs.w.de);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;996.27
$LN268:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;996.22
$LN269:
        add       eax, 7                                        ;995.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;995.2
$LN270:
        push      edx                                           ;996.27
$LN271:
        call      ?peek@MACHINE@@QAEEG@Z                        ;996.22
                                ; LOE eax ebx ebp esi edi
$B32$2:                         ; Preds $B32$1
$LN272:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;996.2

;;; }

$LN273:
        ret                                                     ;997.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ade@@YAXXZ ENDP
.LN?ld_ade@@YAXXZ:
;?ld_ade@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ade@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_de@@YAXXZ
; -- Begin  ?dec_de@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_de@@YAXXZ	PROC NEAR PRIVATE
$B33$1:                         ; Preds $B33$0

;;; {

$LN274:
$LN275:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1001.2
$LN276:

;;; 	regs.w.de--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;1002.2
$LN277:
        add       eax, 6                                        ;1001.2
$LN278:
        add       edx, -1                                       ;1002.2
$LN279:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1001.2
$LN280:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, dx           ;1002.2

;;; }

$LN281:
        ret                                                     ;1003.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_de@@YAXXZ ENDP
.LN?dec_de@@YAXXZ:
;?dec_de@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_de@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_e@@YAXXZ
; -- Begin  ?inc_e@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_e@@YAXXZ	PROC NEAR PRIVATE
$B34$1:                         ; Preds $B34$0

;;; {

$LN282:
        push      esi                                           ;1006.1
$LN283:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1007.2
        add       edx, 4                                        ;1007.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1007.2
$LN284:

;;; 	inc8(&regs.b.e);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;1008.2
        call      ?inc8@@YAXPAE@Z                               ;1008.2
                                ; LOE ebx ebp esi edi
$B34$2:                         ; Preds $B34$1
$LN285:

;;; }

        pop       ecx                                           ;1009.1
        ret                                                     ;1009.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_e@@YAXXZ ENDP
.LN?inc_e@@YAXXZ:
;?inc_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_e@@YAXXZ
; -- Begin  ?dec_e@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_e@@YAXXZ	PROC NEAR PRIVATE
$B35$1:                         ; Preds $B35$0

;;; {

$LN286:
        push      esi                                           ;1012.1
$LN287:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1013.2
        add       edx, 4                                        ;1013.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1013.2
$LN288:

;;; 	dec8(&regs.b.e);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;1014.2
        call      ?dec8@@YAXPAE@Z                               ;1014.2
                                ; LOE ebx ebp esi edi
$B35$2:                         ; Preds $B35$1
$LN289:

;;; }

        pop       ecx                                           ;1015.1
        ret                                                     ;1015.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_e@@YAXXZ ENDP
.LN?dec_e@@YAXXZ:
;?dec_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ei8@@YAXXZ
; -- Begin  ?ld_ei8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ei8@@YAXXZ	PROC NEAR PRIVATE
$B36$1:                         ; Preds $B36$0

;;; {

$LN290:
$LN291:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1019.2
$LN292:

;;; 	regs.b.e = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1020.13
        push      ecx                                           ;1020.13
$LN293:
        add       eax, 7                                        ;1019.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1019.2
$LN294:
        lea       edx, DWORD PTR [ecx+1]                        ;1020.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1020.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1020.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1020.13
                                ; LOE eax ebx ebp esi edi
$B36$2:                         ; Preds $B36$1
$LN295:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, al           ;1020.2

;;; }

$LN296:
        ret                                                     ;1021.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ei8@@YAXXZ ENDP
.LN?ld_ei8@@YAXXZ:
;?ld_ei8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ei8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rra@@YAXXZ
; -- Begin  ?rra@@YAXXZ
; mark_begin;
       ALIGN     4

?rra@@YAXXZ	PROC NEAR PRIVATE
$B37$1:                         ; Preds $B37$0

;;; {

$LN297:
        push      ebx                                           ;1024.1
$LN298:

;;; 	unsigned char b;
;;; 	unsigned char c;
;;; 
;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1028.2
        add       edx, 4                                        ;1028.2
$LN299:

;;; 
;;; 	c = (unsigned char)!!(regs.b.f & FLAGS_CF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1030.24
$LN300:

;;; 
;;; 	regs.b.f &= FLAGS_PF|FLAGS_SF|FLAGS_ZF;
;;; 	b = regs.b.a&1;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1033.6
$LN301:
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1028.2
$LN302:
        mov       edx, ecx                                      ;1032.2
        and       edx, 196                                      ;1032.2
$LN303:
        mov       eax, ebx                                      ;1033.15
        and       eax, 1                                        ;1033.15
$LN304:

;;; 
;;; 	regs.b.a>>=1;

        shr       ebx, 1                                        ;1035.2
$LN305:

;;; 	regs.b.a |= c<<7;

        shl       ecx, 7                                        ;1036.17
$LN306:
        or        ebx, ecx                                      ;1036.2
        movzx     ebx, bl                                       ;1036.2
$LN307:

;;; 
;;; 	if (b)

        test      eax, eax                                      ;1038.2
$LN308:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, bl           ;1036.2
$LN309:
        je        $B37$3        ; Prob 50%                      ;1038.2
                                ; LOE edx ebx ebp esi edi
$B37$2:                         ; Preds $B37$1
$LN310:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, 1                                        ;1039.3
                                ; LOE edx ebx ebp esi edi
$B37$3:                         ; Preds $B37$2 $B37$1
$LN311:

;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        and       ebx, 40                                       ;1040.23
$LN312:
        or        edx, ebx                                      ;1040.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;1040.2

;;; }

$LN313:
        pop       ebx                                           ;1041.1
        ret                                                     ;1041.1
        ALIGN     4
                                ; LOE
; mark_end;
?rra@@YAXXZ ENDP
.LN?rra@@YAXXZ:
;?rra@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rra@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jr_nz@@YAXXZ
; -- Begin  ?jr_nz@@YAXXZ
; mark_begin;
       ALIGN     4

?jr_nz@@YAXXZ	PROC NEAR PRIVATE
$B38$1:                         ; Preds $B38$0

;;; {

$LN314:
$LN315:

;;; 	if (!(regs.b.f & FLAGS_ZF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;1045.8
$LN316:
        test      al, 64                                        ;1045.19
$LN317:
        je        $B38$3        ; Prob 29%                      ;1045.2
                                ; LOE ebx ebp esi edi
$B38$2:                         ; Preds $B38$1
$LN318:

;;; 	{
;;; 		cycles_used += 12;
;;; 		regs.pc += (signed char)get_imm8();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1052.3
$LN319:

;;; 		regs.pc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1053.3
$LN320:
        add       eax, 7                                        ;1052.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1052.3
$LN321:
        add       edx, 1                                        ;1053.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1053.3
        ret                                                     ;1053.3
                                ; LOE ebx ebp esi edi
$B38$3:                         ; Preds $B38$1
$LN322:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1047.3
$LN323:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1048.27
        push      ecx                                           ;1048.27
$LN324:
        add       eax, 12                                       ;1047.3
$LN325:
        lea       edx, DWORD PTR [ecx+1]                        ;1048.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1048.27
$LN326:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1047.3
$LN327:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1048.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1048.27
                                ; LOE eax ebx ebp esi edi
$B38$4:                         ; Preds $B38$3
        movsx     eax, al                                       ;1048.27
$LN328:
        add       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;1048.3
                                ; LOE ebx ebp esi edi
$B38$5:                         ; Preds $B38$4

;;; 	}
;;; }

$LN329:
        ret                                                     ;1055.1
        ALIGN     4
                                ; LOE
; mark_end;
?jr_nz@@YAXXZ ENDP
.LN?jr_nz@@YAXXZ:
;?jr_nz@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jr_nz@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hli16@@YAXXZ
; -- Begin  ?ld_hli16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hli16@@YAXXZ	PROC NEAR PRIVATE
$B39$1:                         ; Preds $B39$0

;;; {

$LN330:
$LN331:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1059.2
        add       eax, 10                                       ;1059.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1059.2
$LN332:

;;; 	regs.w.hl = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;1060.14
                                ; LOE eax ebx ebp esi edi
$B39$2:                         ; Preds $B39$1
$LN333:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;1060.2

;;; }

$LN334:
        ret                                                     ;1061.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hli16@@YAXXZ ENDP
.LN?ld_hli16@@YAXXZ:
;?ld_hli16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hli16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_i16hl@@YAXXZ
; -- Begin  ?ld_i16hl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_i16hl@@YAXXZ	PROC NEAR PRIVATE
$B40$1:                         ; Preds $B40$0

;;; {

$LN335:
        sub       esp, 8                                        ;1064.1
$LN336:

;;; 	cycles_used += 16;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1065.2
        add       eax, 16                                       ;1065.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1065.2
$LN337:

;;; 	pokew(get_imm16(), regs.w.hl);

        call      ?get_imm16@@YAGXZ                             ;1066.8
                                ; LOE eax ebx ebp esi edi
$B40$2:                         ; Preds $B40$1
$LN338:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1066.21
$LN339:
        call      ?pokew@@YAXGG@Z                               ;1066.2
                                ; LOE ebx ebp esi edi
$B40$3:                         ; Preds $B40$2
$LN340:

;;; }

        add       esp, 8                                        ;1067.1
        ret                                                     ;1067.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_i16hl@@YAXXZ ENDP
.LN?ld_i16hl@@YAXXZ:
;?ld_i16hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_i16hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pokew@@YAXGG@Z
; -- Begin  ?pokew@@YAXGG@Z
; mark_begin;
       ALIGN     4

?pokew@@YAXGG@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
; parameter 2(b): edx
$B41$1:                         ; Preds $B41$0

;;; {

$LN341:
        push      esi                                           ;70.1
        push      ebp                                           ;70.1
        mov       esi, edx                                      ;70.1
        mov       ebp, eax                                      ;70.1
$LN342:

;;; 	machine->poke(a, (unsigned char)b);

        mov       ecx, esi                                      ;71.34
        and       ecx, 255                                      ;71.34
        push      ecx                                           ;71.34
$LN343:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;71.11
$LN344:
        push      ebp                                           ;71.34
$LN345:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;71.11
                                ; LOE ebx ebp esi edi
$B41$2:                         ; Preds $B41$1
$LN346:

;;; 	machine->poke(a+1, (unsigned char)(b>>8));

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;72.11
$LN347:
        add       ebp, 1                                        ;72.18
        movzx     eax, bp                                       ;72.18
$LN348:
        movzx     esi, si                                       ;72.37
$LN349:
        sar       esi, 8                                        ;72.40
        push      esi                                           ;72.40
        push      eax                                           ;72.40
$LN350:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;72.11
                                ; LOE ebx edi
$B41$3:                         ; Preds $B41$2

;;; }

$LN351:
        pop       ebp                                           ;73.1
        pop       esi                                           ;73.1
        ret                                                     ;73.1
        ALIGN     4
                                ; LOE
; mark_end;
?pokew@@YAXGG@Z ENDP
.LN?pokew@@YAXGG@Z:
;?pokew@@YAXGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pokew@@YAXGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_hl@@YAXXZ
; -- Begin  ?inc_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_hl@@YAXXZ	PROC NEAR PRIVATE
$B42$1:                         ; Preds $B42$0

;;; {

$LN352:
$LN353:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1071.2
$LN354:

;;; 	regs.w.hl++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1072.2
$LN355:
        add       eax, 6                                        ;1071.2
$LN356:
        add       edx, 1                                        ;1072.2
$LN357:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1071.2
$LN358:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, dx           ;1072.2

;;; }

$LN359:
        ret                                                     ;1073.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_hl@@YAXXZ ENDP
.LN?inc_hl@@YAXXZ:
;?inc_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_h@@YAXXZ
; -- Begin  ?inc_h@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_h@@YAXXZ	PROC NEAR PRIVATE
$B43$1:                         ; Preds $B43$0

;;; {

$LN360:
        push      esi                                           ;1076.1
$LN361:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1077.2
        add       edx, 4                                        ;1077.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1077.2
$LN362:

;;; 	inc8(&regs.b.h);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;1078.2
        call      ?inc8@@YAXPAE@Z                               ;1078.2
                                ; LOE ebx ebp esi edi
$B43$2:                         ; Preds $B43$1
$LN363:

;;; }

        pop       ecx                                           ;1079.1
        ret                                                     ;1079.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_h@@YAXXZ ENDP
.LN?inc_h@@YAXXZ:
;?inc_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_h@@YAXXZ
; -- Begin  ?dec_h@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_h@@YAXXZ	PROC NEAR PRIVATE
$B44$1:                         ; Preds $B44$0

;;; {

$LN364:
        push      esi                                           ;1082.1
$LN365:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1083.2
        add       edx, 4                                        ;1083.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1083.2
$LN366:

;;; 	dec8(&regs.b.h);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;1084.2
        call      ?dec8@@YAXPAE@Z                               ;1084.2
                                ; LOE ebx ebp esi edi
$B44$2:                         ; Preds $B44$1
$LN367:

;;; }

        pop       ecx                                           ;1085.1
        ret                                                     ;1085.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_h@@YAXXZ ENDP
.LN?dec_h@@YAXXZ:
;?dec_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hi8@@YAXXZ
; -- Begin  ?ld_hi8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hi8@@YAXXZ	PROC NEAR PRIVATE
$B45$1:                         ; Preds $B45$0

;;; {

$LN368:
$LN369:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1089.2
$LN370:

;;; 	regs.b.h = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1090.13
        push      ecx                                           ;1090.13
$LN371:
        add       eax, 7                                        ;1089.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1089.2
$LN372:
        lea       edx, DWORD PTR [ecx+1]                        ;1090.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1090.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1090.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1090.13
                                ; LOE eax ebx ebp esi edi
$B45$2:                         ; Preds $B45$1
$LN373:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, al           ;1090.2

;;; }

$LN374:
        ret                                                     ;1091.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hi8@@YAXXZ ENDP
.LN?ld_hi8@@YAXXZ:
;?ld_hi8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hi8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?daa@@YAXXZ
; -- Begin  ?daa@@YAXXZ
; mark_begin;
       ALIGN     4

?daa@@YAXXZ	PROC NEAR PRIVATE
$B46$1:                         ; Preds $B46$0

;;; {

$LN375:
        push      ebp                                           ;1095.1
        push      ebx                                           ;1095.1
        push      esi                                           ;1095.1
$LN376:

;;; 
;;; #if (1)
;;; 
;;; 	unsigned char i;
;;; 	unsigned char c;
;;; 	unsigned char a;
;;; 
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1103.2
$LN377:

;;; 
;;; 	if (regs.b.a > 0x9F || (regs.b.f & FLAGS_CF))

        movzx     ebp, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1105.6
$LN378:
        add       eax, 4                                        ;1103.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1103.2
$LN379:
        cmp       ebp, 159                                      ;1105.2
        jle       $B46$3        ; Prob 50%                      ;1105.2
                                ; LOE ebp esi edi
$B46$2:                         ; Preds $B46$1
$LN380:

;;; 	{
;;; 		i = 0x60; c = FLAGS_CF;
;;; 	}
;;; 	else
;;; 	{
;;; 		i = 0; c = 0;
;;; 	}
;;; 
;;; 	if ((regs.b.a & 0xf) > 0x9 || (regs.b.f & FLAGS_HF))
;;; 		i |= 0x6;
;;; 
;;; 	a = regs.b.a;
;;; 
;;; 	if (regs.b.f & FLAGS_NF)

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1119.6
        jmp       $B46$4        ; Prob 100%                     ;1119.6
                                ; LOE ecx ebp esi edi
$B46$3:                         ; Preds $B46$1
$LN381:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1105.26
$LN382:
        test      cl, 1                                         ;1105.37
$LN383:
        je        $B46$5        ; Prob 60%                      ;1105.2
                                ; LOE ecx ebp esi edi
$B46$4:                         ; Preds $B46$2 $B46$3
        mov       eax, 96                                       ;
        mov       ebx, 1                                        ;
        jmp       $B46$6        ; Prob 100%                     ;
                                ; LOE eax ecx ebx ebp esi edi
$B46$5:                         ; Preds $B46$3
        xor       eax, eax                                      ;
        xor       ebx, ebx                                      ;
                                ; LOE eax ecx ebx ebp esi edi
$B46$6:                         ; Preds $B46$4 $B46$5
$LN384:
        mov       edx, ebp                                      ;1114.18
        and       edx, 15                                       ;1114.18
$LN385:
        cmp       edx, 9                                        ;1114.2
        jg        $B46$8        ; Prob 50%                      ;1114.2
                                ; LOE eax ecx ebx ebp esi edi
$B46$7:                         ; Preds $B46$6
$LN386:
        test      cl, 16                                        ;1114.44
$LN387:
        je        $B46$9        ; Prob 60%                      ;1114.2
                                ; LOE eax ecx ebx ebp esi edi
$B46$8:                         ; Preds $B46$6 $B46$7
$LN388:
        or        eax, 6                                        ;1115.3
                                ; LOE eax ecx ebx ebp esi edi
$B46$9:                         ; Preds $B46$8 $B46$7
$LN389:
        test      cl, 2                                         ;1119.17
$LN390:
        je        $B46$11       ; Prob 60%                      ;1119.2
                                ; LOE eax ebx ebp esi edi
$B46$10:                        ; Preds $B46$9
$LN391:

;;; 		sub(i);

        call      ?sub@@YAXE@Z                                  ;1120.3
        jmp       $B46$12       ; Prob 100%                     ;1120.3
                                ; LOE ebx ebp esi edi
$B46$11:                        ; Preds $B46$9
$LN392:

;;; 	else
;;; 		add(i);

        call      ?add@@YAXE@Z                                  ;1122.3
                                ; LOE ebx ebp esi edi
$B46$12:                        ; Preds $B46$11 $B46$10
$LN393:

;;; 
;;; 	regs.b.f &= ~(FLAGS_CF|FLAGS_HF);

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1124.2
$LN394:

;;; 	regs.b.f |= (a ^ regs.b.a)&FLAGS_HF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1125.19
$LN395:
        and       edx, -18                                      ;1124.2
$LN396:
        xor       ebp, eax                                      ;1125.19
$LN397:
        and       ebp, 16                                       ;1125.29
$LN398:
        or        edx, ebp                                      ;1125.2
$LN399:

;;; 	regs.b.f |= c;

        or        edx, ebx                                      ;1126.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;1126.2
$LN400:

;;; 
;;; #elif (0)
;;; 	
;;; 	cycles_used += 4;
;;; 	if (regs.b.f&FLAGS_NF)	// previous instruction was SUB
;;; 	{
;;; 		if (regs.b.f&FLAGS_HF) 		regs.b.a -= 0x06;
;;; 		if (regs.b.f&FLAGS_CF) 		regs.b.a -= 0x60;
;;; 	}
;;; 	else		// previous instruction was ADD
;;; 	{
;;; 		if ((regs.b.a&0x0F)>0x09)	regs.b.f |= FLAGS_HF;
;;; 		if (regs.b.f&FLAGS_HF) 		regs.b.a += 0x06;
;;; 		if (regs.b.a>0x99) 			regs.b.f |= FLAGS_CF;
;;; 		if (regs.b.f&FLAGS_CF)		regs.b.a += 0x60;
;;; 	}
;;; 
;;; 	regs.b.f &= FLAGS_CF|FLAGS_NF;
;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
;;; 	if (!regs.b.a)
;;; 		regs.b.f |= FLAGS_ZF;
;;; 
;;; 	regs.b.f &= ~FLAGS_PF;
;;; 	regs.b.f |= parity[regs.b.a];
;;; 	
;;; #else
;;; 
;;; 	unsigned char i;
;;; 	unsigned char c;
;;; 
;;; 	cycles_used += 4;
;;; 
;;; 	i = 0;
;;; 	c = regs.b.f & FLAGS_CF;
;;; 	if ((regs.b.f & FLAGS_HF) || ((regs.b.a & 0x0f) > 9))
;;; 			i |= 0x6;
;;; 	if ((regs.b.f & FLAGS_CF) || regs.b.a > 0x9f)
;;; 			i |= 0x60;
;;; 
;;; 	if (regs.b.a > 0x8F && (regs.b.a &0x0f) > 9)
;;; 			i |= 0x60;
;;; 
;;; 	if (regs.b.a > 0x99)
;;; 		c = FLAGS_CF;
;;; 
;;; 	if (regs.b.f & FLAGS_NF)
;;; 		sub(i);
;;; 	else
;;; 		add(i);
;;; 
;;; 	regs.b.f &= ~FLAGS_CF;
;;; 	regs.b.f |= c;
;;; 
;;; #endif
;;; 
;;; }

        pop       ecx                                           ;1182.1
        pop       ebx                                           ;1182.1
        pop       ebp                                           ;1182.1
        ret                                                     ;1182.1
        ALIGN     4
                                ; LOE
; mark_end;
?daa@@YAXXZ ENDP
.LN?daa@@YAXXZ:
;?daa@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?daa@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add@@YAXE@Z
; -- Begin  ?add@@YAXE@Z
; mark_begin;
       ALIGN     4

?add@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B47$1:                         ; Preds $B47$0

;;; {

$LN401:
        push      edi                                           ;273.1
$LN402:

;;; 	unsigned int c;
;;; 	c = regs.b.a + b;

        movzx     ecx, al                                       ;275.17
$LN403:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;275.6
$LN404:
        lea       eax, DWORD PTR [edx+ecx]                      ;275.17
$LN405:

;;; 
;;; 	regs.b.f = (unsigned char)(c&(FLAGS_SF|FLAGS_XF|FLAGS_YF));

        mov       edi, eax                                      ;277.31
        and       edi, 168                                      ;277.31
$LN406:

;;; 	if (c&0x100)

        test      eax, 256                                      ;278.8
$LN407:
        je        $B47$3        ; Prob 50%                      ;278.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B47$2:                         ; Preds $B47$1
$LN408:

;;; 		regs.b.f |= FLAGS_CF;

        or        edi, 1                                        ;279.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B47$3:                         ; Preds $B47$2 $B47$1
$LN409:

;;; //	if (~(regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
;;; //	if( (val^oldval^0x80) & (val^newval) & 0x80 )
;;; //	if( (c^regs.b.a^0x80) & (c^b) & 0x80 )
;;; 	if (c <-128 || c > 127)
;;; 		regs.b.f |= FLAGS_PF;

        or        edi, -252                                     ;284.3
$LN410:

;;; 
;;; 	regs.b.f |= ((regs.b.a & 0xf) + (b & 0xf)) & FLAGS_HF;

        and       edx, 15                                       ;286.27
$LN411:
        and       ecx, 15                                       ;286.39
        add       edx, ecx                                      ;286.39
$LN412:
        and       edx, 16                                       ;286.47
$LN413:
        or        edi, edx                                      ;286.2
        mov       edx, edi                                      ;286.2
        and       edx, 255                                      ;286.2
$LN414:

;;; 
;;; 	regs.b.a = (unsigned char)c;

        movzx     eax, al                                       ;288.28
$LN415:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;288.2
$LN416:

;;; 
;;; 	if (!regs.b.a)

        test      eax, eax                                      ;290.2
        jne       $B47$5        ; Prob 50%                      ;290.2
                                ; LOE edx ebx ebp esi
$B47$4:                         ; Preds $B47$3
$LN417:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, -192                                     ;291.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;291.3
        pop       edi                                           ;291.3
        ret                                                     ;291.3
                                ; LOE ebx ebp esi
$B47$5:                         ; Preds $B47$3
$LN418:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;277.2
                                ; LOE ebx ebp esi
$B47$6:                         ; Preds $B47$5

;;; }

$LN419:
        pop       edi                                           ;292.1
        ret                                                     ;292.1
        ALIGN     4
                                ; LOE
; mark_end;
?add@@YAXE@Z ENDP
.LN?add@@YAXE@Z:
;?add@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub@@YAXE@Z
; -- Begin  ?sub@@YAXE@Z
; mark_begin;
       ALIGN     4

?sub@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B48$1:                         ; Preds $B48$0

;;; {

$LN420:
        push      edi                                           ;321.1
$LN421:

;;; 	unsigned int c;
;;; 
;;; 	c = regs.b.a - b;

        movzx     ecx, al                                       ;324.17
$LN422:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;324.6
$LN423:
        mov       eax, edx                                      ;324.17
        sub       eax, ecx                                      ;324.17
$LN424:

;;; 
;;; 	regs.b.f = (unsigned char)((c&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_NF);

        mov       edi, eax                                      ;326.32
        and       edi, 168                                      ;326.32
$LN425:
        or        edi, 2                                        ;326.62
$LN426:

;;; 	if (c&0x100)

        test      eax, 256                                      ;327.8
$LN427:
        je        $B48$3        ; Prob 50%                      ;327.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B48$2:                         ; Preds $B48$1
$LN428:

;;; 		regs.b.f |= FLAGS_CF;

        or        edi, 1                                        ;328.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B48$3:                         ; Preds $B48$2 $B48$1
$LN429:

;;; //	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
;;; //	if( (val^oldval) & (oldval^newval) & 0x80 )
;;; //	if( (c^regs.b.a) & (regs.b.a^b) & 0x80 )
;;; 	if (c <-128 || c > 127)
;;; 		regs.b.f |= FLAGS_PF;

        or        edi, -252                                     ;333.3
$LN430:

;;; 	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf)) & FLAGS_HF;

        and       edx, 15                                       ;334.27
$LN431:
        and       ecx, 15                                       ;334.39
        sub       edx, ecx                                      ;334.39
$LN432:
        and       edx, 16                                       ;334.47
$LN433:
        or        edi, edx                                      ;334.2
        mov       edx, edi                                      ;334.2
        and       edx, 255                                      ;334.2
$LN434:

;;; 	
;;; 	regs.b.a = (unsigned char)c;

        movzx     eax, al                                       ;336.28
$LN435:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;336.2
$LN436:

;;; 
;;; 	if (!regs.b.a)

        test      eax, eax                                      ;338.2
        jne       $B48$5        ; Prob 50%                      ;338.2
                                ; LOE edx ebx ebp esi
$B48$4:                         ; Preds $B48$3
$LN437:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, -192                                     ;339.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;339.3
        pop       edi                                           ;339.3
        ret                                                     ;339.3
                                ; LOE ebx ebp esi
$B48$5:                         ; Preds $B48$3
$LN438:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;326.2
                                ; LOE ebx ebp esi
$B48$6:                         ; Preds $B48$5

;;; }

$LN439:
        pop       edi                                           ;340.1
        ret                                                     ;340.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub@@YAXE@Z ENDP
.LN?sub@@YAXE@Z:
;?sub@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jr_z@@YAXXZ
; -- Begin  ?jr_z@@YAXXZ
; mark_begin;
       ALIGN     4

?jr_z@@YAXXZ	PROC NEAR PRIVATE
$B49$1:                         ; Preds $B49$0

;;; {

$LN440:
$LN441:

;;; 	if (regs.b.f & FLAGS_ZF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;1186.6
$LN442:
        test      al, 64                                        ;1186.17
$LN443:
        jne       $B49$4        ; Prob 15%                      ;1186.2
                                ; LOE ebx ebp esi edi
$B49$2:                         ; Preds $B49$1
$LN444:

;;; 	{
;;; 		cycles_used += 12;
;;; 		regs.pc += (signed char)get_imm8();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1193.3
$LN445:

;;; 		regs.pc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1194.3
$LN446:
        add       eax, 7                                        ;1193.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1193.3
$LN447:
        add       edx, 1                                        ;1194.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1194.3
                                ; LOE ebx ebp esi edi
$B49$3:                         ; Preds $B49$2

;;; 	}
;;; }

$LN448:
        ret                                                     ;1196.1
                                ; LOE
$B49$4:                         ; Preds $B49$1                  ; Infreq
$LN449:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1188.3
$LN450:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1189.27
        push      ecx                                           ;1189.27
$LN451:
        add       eax, 12                                       ;1188.3
$LN452:
        lea       edx, DWORD PTR [ecx+1]                        ;1189.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1189.27
$LN453:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1188.3
$LN454:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1189.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1189.27
                                ; LOE eax ebx ebp esi edi
$B49$5:                         ; Preds $B49$4                  ; Infreq
        movsx     eax, al                                       ;1189.27
$LN455:
        add       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;1189.3
        ret                                                     ;1189.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jr_z@@YAXXZ ENDP
.LN?jr_z@@YAXXZ:
;?jr_z@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jr_z@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_hlhl@@YAXXZ
; -- Begin  ?add_hlhl@@YAXXZ
; mark_begin;
       ALIGN     4

?add_hlhl@@YAXXZ	PROC NEAR PRIVATE
$B50$1:                         ; Preds $B50$0

;;; {

$LN456:
        sub       esp, 8                                        ;1199.1
$LN457:

;;; 	cycles_used += 11;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;1200.2
$LN458:

;;; 	regs.secret = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1201.16
$LN459:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, dl          ;1201.2
$LN460:
        add       ecx, 11                                       ;1200.2
$LN461:

;;; 	add16(&regs.w.hl, regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1202.20
$LN462:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;1200.2
$LN463:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;1202.2
        call      ?add16@@YAXPAGG@Z                             ;1202.2
                                ; LOE ebx ebp esi edi
$B50$2:                         ; Preds $B50$1
$LN464:

;;; }

        add       esp, 8                                        ;1203.1
        ret                                                     ;1203.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_hlhl@@YAXXZ ENDP
.LN?add_hlhl@@YAXXZ:
;?add_hlhl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_hlhl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hlci16@@YAXXZ
; -- Begin  ?ld_hlci16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hlci16@@YAXXZ	PROC NEAR PRIVATE
$B51$1:                         ; Preds $B51$0

;;; {

$LN465:
        push      esi                                           ;1206.1
$LN466:

;;; 	cycles_used += 16;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1207.2
        add       eax, 16                                       ;1207.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1207.2
$LN467:

;;; 	regs.w.hl = peekw(get_imm16());

        call      ?get_imm16@@YAGXZ                             ;1208.20
                                ; LOE eax ebx ebp esi edi
$B51$2:                         ; Preds $B51$1
$LN468:
        call      ?peekw$@@YAGG@Z                               ;1208.14
                                ; LOE eax ebx ebp esi edi
$B51$3:                         ; Preds $B51$2
$LN469:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;1208.2
$LN470:

;;; }

        pop       ecx                                           ;1209.1
        ret                                                     ;1209.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hlci16@@YAXXZ ENDP
.LN?ld_hlci16@@YAXXZ:
;?ld_hlci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hlci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peekw@@YAGG@Z
; -- Begin  ?peekw@@YAGG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peekw@@YAGG@Z

?peekw@@YAGG@Z	PROC NEAR
; parameter 1(a): eax
$B52$1:                         ; Preds $B52$0

;;; {

$LN471:
        movzx     eax, WORD PTR [esp+4]                         ;76.1
	PUBLIC   ?peekw$@@YAGG@Z
?peekw$@@YAGG@Z::                                               ;
        push      esi                                           ;76.1
        push      ebp                                           ;76.1
        mov       esi, eax                                      ;76.1
        push      esi                                           ;76.1
$LN472:

;;; 	unsigned short p;
;;; 	p = machine->peek(a);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;78.15
        call      ?peek@MACHINE@@QAEEG@Z                        ;78.15
                                ; LOE eax ebx esi edi
$B52$2:                         ; Preds $B52$1
$LN473:

;;; 	p |= (unsigned short)machine->peek(a+1)<<8;

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;79.32
$LN474:
        movzx     ebp, al                                       ;78.15
$LN475:
        add       esi, 1                                        ;79.39
        movzx     edx, si                                       ;79.39
        push      edx                                           ;79.39
$LN476:
        call      ?peek@MACHINE@@QAEEG@Z                        ;79.32
                                ; LOE eax ebx ebp edi
$B52$3:                         ; Preds $B52$2
$LN477:
        shl       eax, 8                                        ;79.43
$LN478:
        or        ebp, eax                                      ;79.2
        movzx     eax, bp                                       ;79.2

;;; return p;

$LN479:
        pop       ebp                                           ;80.8
        pop       esi                                           ;80.8
        ret                                                     ;80.8
        ALIGN     4
                                ; LOE
; mark_end;
?peekw@@YAGG@Z ENDP
.LN?peekw@@YAGG@Z:
;?peekw@@YAGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peekw@@YAGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_hl@@YAXXZ
; -- Begin  ?dec_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_hl@@YAXXZ	PROC NEAR PRIVATE
$B53$1:                         ; Preds $B53$0

;;; {

$LN480:
$LN481:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1213.2
$LN482:

;;; 	regs.w.hl--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1214.2
$LN483:
        add       eax, 6                                        ;1213.2
$LN484:
        add       edx, -1                                       ;1214.2
$LN485:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1213.2
$LN486:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, dx           ;1214.2

;;; }

$LN487:
        ret                                                     ;1215.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_hl@@YAXXZ ENDP
.LN?dec_hl@@YAXXZ:
;?dec_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_l@@YAXXZ
; -- Begin  ?inc_l@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_l@@YAXXZ	PROC NEAR PRIVATE
$B54$1:                         ; Preds $B54$0

;;; {

$LN488:
        push      esi                                           ;1218.1
$LN489:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1219.2
        add       edx, 4                                        ;1219.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1219.2
$LN490:

;;; 	inc8(&regs.b.l);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;1220.2
        call      ?inc8@@YAXPAE@Z                               ;1220.2
                                ; LOE ebx ebp esi edi
$B54$2:                         ; Preds $B54$1
$LN491:

;;; }

        pop       ecx                                           ;1221.1
        ret                                                     ;1221.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_l@@YAXXZ ENDP
.LN?inc_l@@YAXXZ:
;?inc_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_l@@YAXXZ
; -- Begin  ?dec_l@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_l@@YAXXZ	PROC NEAR PRIVATE
$B55$1:                         ; Preds $B55$0

;;; {

$LN492:
        push      esi                                           ;1224.1
$LN493:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1225.2
        add       edx, 4                                        ;1225.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1225.2
$LN494:

;;; 	dec8(&regs.b.l);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;1226.2
        call      ?dec8@@YAXPAE@Z                               ;1226.2
                                ; LOE ebx ebp esi edi
$B55$2:                         ; Preds $B55$1
$LN495:

;;; }

        pop       ecx                                           ;1227.1
        ret                                                     ;1227.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_l@@YAXXZ ENDP
.LN?dec_l@@YAXXZ:
;?dec_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_li8@@YAXXZ
; -- Begin  ?ld_li8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_li8@@YAXXZ	PROC NEAR PRIVATE
$B56$1:                         ; Preds $B56$0

;;; {

$LN496:
$LN497:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1231.2
$LN498:

;;; 	regs.b.l = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1232.13
        push      ecx                                           ;1232.13
$LN499:
        add       eax, 7                                        ;1231.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1231.2
$LN500:
        lea       edx, DWORD PTR [ecx+1]                        ;1232.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1232.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1232.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1232.13
                                ; LOE eax ebx ebp esi edi
$B56$2:                         ; Preds $B56$1
$LN501:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, al           ;1232.2

;;; }

$LN502:
        ret                                                     ;1233.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_li8@@YAXXZ ENDP
.LN?ld_li8@@YAXXZ:
;?ld_li8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_li8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cpl@@YAXXZ
; -- Begin  ?cpl@@YAXXZ
; mark_begin;
       ALIGN     4

?cpl@@YAXXZ	PROC NEAR PRIVATE
$B57$1:                         ; Preds $B57$0

;;; {

$LN503:
$LN504:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1237.2
$LN505:

;;; 	regs.b.a ^= 0xff;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1238.2
$LN506:

;;; 	regs.b.f &= ~(FLAGS_XF|FLAGS_YF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1239.2
$LN507:
        add       eax, 4                                        ;1237.2
$LN508:
        xor       edx, 255                                      ;1238.2
$LN509:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1237.2
$LN510:
        movzx     edx, dl                                       ;1238.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1238.2
$LN511:
        and       ecx, -41                                      ;1239.2
$LN512:

;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        and       edx, 40                                       ;1240.23
$LN513:
        or        ecx, edx                                      ;1240.2
$LN514:

;;; 	regs.b.f |= FLAGS_HF|FLAGS_NF;

        or        ecx, -238                                     ;1241.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;1241.2

;;; }

$LN515:
        ret                                                     ;1242.1
        ALIGN     4
                                ; LOE
; mark_end;
?cpl@@YAXXZ ENDP
.LN?cpl@@YAXXZ:
;?cpl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cpl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jr_nc@@YAXXZ
; -- Begin  ?jr_nc@@YAXXZ
; mark_begin;
       ALIGN     4

?jr_nc@@YAXXZ	PROC NEAR PRIVATE
$B58$1:                         ; Preds $B58$0

;;; {

$LN516:
$LN517:

;;; 	if (!(regs.b.f & FLAGS_CF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;1246.8
$LN518:
        test      al, 1                                         ;1246.19
$LN519:
        je        $B58$3        ; Prob 29%                      ;1246.2
                                ; LOE ebx ebp esi edi
$B58$2:                         ; Preds $B58$1
$LN520:

;;; 	{
;;; 		cycles_used += 12;
;;; 		regs.pc += (signed char)get_imm8();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1253.3
$LN521:

;;; 		regs.pc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1254.3
$LN522:
        add       eax, 7                                        ;1253.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1253.3
$LN523:
        add       edx, 1                                        ;1254.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1254.3
        ret                                                     ;1254.3
                                ; LOE ebx ebp esi edi
$B58$3:                         ; Preds $B58$1
$LN524:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1248.3
$LN525:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1249.27
        push      ecx                                           ;1249.27
$LN526:
        add       eax, 12                                       ;1248.3
$LN527:
        lea       edx, DWORD PTR [ecx+1]                        ;1249.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1249.27
$LN528:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1248.3
$LN529:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1249.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1249.27
                                ; LOE eax ebx ebp esi edi
$B58$4:                         ; Preds $B58$3
        movsx     eax, al                                       ;1249.27
$LN530:
        add       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;1249.3
                                ; LOE ebx ebp esi edi
$B58$5:                         ; Preds $B58$4

;;; 	}
;;; }

$LN531:
        ret                                                     ;1256.1
        ALIGN     4
                                ; LOE
; mark_end;
?jr_nc@@YAXXZ ENDP
.LN?jr_nc@@YAXXZ:
;?jr_nc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jr_nc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_spi16@@YAXXZ
; -- Begin  ?ld_spi16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_spi16@@YAXXZ	PROC NEAR PRIVATE
$B59$1:                         ; Preds $B59$0

;;; {

$LN532:
$LN533:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1260.2
        add       eax, 10                                       ;1260.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1260.2
$LN534:

;;; 	regs.sp = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;1261.12
                                ; LOE eax ebx ebp esi edi
$B59$2:                         ; Preds $B59$1
$LN535:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, ax           ;1261.2

;;; }

$LN536:
        ret                                                     ;1262.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_spi16@@YAXXZ ENDP
.LN?ld_spi16@@YAXXZ:
;?ld_spi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_spi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_i16a@@YAXXZ
; -- Begin  ?ld_i16a@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_i16a@@YAXXZ	PROC NEAR PRIVATE
$B60$1:                         ; Preds $B60$0

;;; {

$LN537:
$LN538:

;;; 	cycles_used += 13;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1266.2
        add       eax, 13                                       ;1266.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1266.2
$LN539:

;;; 	machine->poke(get_imm16(), regs.b.a);

        call      ?get_imm16@@YAGXZ                             ;1267.16
                                ; LOE eax ebx ebp esi edi
$B60$2:                         ; Preds $B60$1
$LN540:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1267.29
$LN541:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1267.11
$LN542:
        push      edx                                           ;1267.29
        push      eax                                           ;1267.29
$LN543:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1267.11
                                ; LOE ebx ebp esi edi
$B60$3:                         ; Preds $B60$2

;;; }

$LN544:
        ret                                                     ;1268.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_i16a@@YAXXZ ENDP
.LN?ld_i16a@@YAXXZ:
;?ld_i16a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_i16a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_sp@@YAXXZ
; -- Begin  ?inc_sp@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_sp@@YAXXZ	PROC NEAR PRIVATE
$B61$1:                         ; Preds $B61$0

;;; {

$LN545:
$LN546:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1272.2
$LN547:

;;; 	regs.sp++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;1273.2
$LN548:
        add       eax, 6                                        ;1272.2
$LN549:
        add       edx, 1                                        ;1273.2
$LN550:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1272.2
$LN551:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, dx           ;1273.2

;;; }

$LN552:
        ret                                                     ;1274.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_sp@@YAXXZ ENDP
.LN?inc_sp@@YAXXZ:
;?inc_sp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_sp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_chl@@YAXXZ
; -- Begin  ?inc_chl@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_chl@@YAXXZ	PROC NEAR PRIVATE
$B62$1:                         ; Preds $B62$0

;;; {

$LN553:
        push      esi                                           ;1277.1
$LN554:

;;; 	cycles_used += 11;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1278.2
$LN555:

;;; 	inc8(machine->peeka(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1279.22
$LN556:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1279.16
$LN557:
        add       eax, 11                                       ;1278.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1278.2
$LN558:
        push      edx                                           ;1279.22
$LN559:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;1279.16
                                ; LOE eax ebx ebp esi edi
$B62$2:                         ; Preds $B62$1
$LN560:
        call      ?inc8@@YAXPAE@Z                               ;1279.2
                                ; LOE ebx ebp esi edi
$B62$3:                         ; Preds $B62$2
$LN561:

;;; }

        pop       ecx                                           ;1280.1
        ret                                                     ;1280.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_chl@@YAXXZ ENDP
.LN?inc_chl@@YAXXZ:
;?inc_chl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_chl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_chl@@YAXXZ
; -- Begin  ?dec_chl@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_chl@@YAXXZ	PROC NEAR PRIVATE
$B63$1:                         ; Preds $B63$0

;;; {

$LN562:
        push      esi                                           ;1283.1
$LN563:

;;; 	cycles_used += 11;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1284.2
$LN564:

;;; 	dec8(machine->peeka(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1285.22
$LN565:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1285.16
$LN566:
        add       eax, 11                                       ;1284.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1284.2
$LN567:
        push      edx                                           ;1285.22
$LN568:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;1285.16
                                ; LOE eax ebx ebp esi edi
$B63$2:                         ; Preds $B63$1
$LN569:
        call      ?dec8@@YAXPAE@Z                               ;1285.2
                                ; LOE ebx ebp esi edi
$B63$3:                         ; Preds $B63$2
$LN570:

;;; }

        pop       ecx                                           ;1286.1
        ret                                                     ;1286.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_chl@@YAXXZ ENDP
.LN?dec_chl@@YAXXZ:
;?dec_chl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_chl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hli8@@YAXXZ
; -- Begin  ?ld_hli8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hli8@@YAXXZ	PROC NEAR PRIVATE
$B64$1:                         ; Preds $B64$0

;;; {

$LN571:
$LN572:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1290.2
$LN573:

;;; 	machine->poke(regs.w.hl, get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1291.27
        push      ecx                                           ;1291.27
$LN574:
        add       eax, 10                                       ;1290.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1290.2
$LN575:
        lea       edx, DWORD PTR [ecx+1]                        ;1291.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1291.27
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1291.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1291.27
                                ; LOE eax ebx ebp esi edi
$B64$2:                         ; Preds $B64$1
$LN576:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1291.16
$LN577:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1291.11
$LN578:
        push      eax                                           ;1291.27
        push      edx                                           ;1291.27
$LN579:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1291.11
                                ; LOE ebx ebp esi edi
$B64$3:                         ; Preds $B64$2

;;; }

$LN580:
        ret                                                     ;1292.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hli8@@YAXXZ ENDP
.LN?ld_hli8@@YAXXZ:
;?ld_hli8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hli8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?scf@@YAXXZ
; -- Begin  ?scf@@YAXXZ
; mark_begin;
       ALIGN     4

?scf@@YAXXZ	PROC NEAR PRIVATE
$B65$1:                         ; Preds $B65$0

;;; {

$LN581:
$LN582:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1296.2
$LN583:

;;; 	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_HF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1297.2
$LN584:

;;; 	regs.b.f |= FLAGS_CF|(regs.b.a&(FLAGS_XF|FLAGS_YF));

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1298.24
$LN585:
        add       eax, 4                                        ;1296.2
$LN586:
        and       ecx, -59                                      ;1297.2
$LN587:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1296.2
$LN588:
        and       edx, 40                                       ;1298.33
        or        edx, -255                                     ;1298.33
$LN589:
        or        ecx, edx                                      ;1298.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;1298.2

;;; }

$LN590:
        ret                                                     ;1299.1
        ALIGN     4
                                ; LOE
; mark_end;
?scf@@YAXXZ ENDP
.LN?scf@@YAXXZ:
;?scf@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?scf@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jr_c@@YAXXZ
; -- Begin  ?jr_c@@YAXXZ
; mark_begin;
       ALIGN     4

?jr_c@@YAXXZ	PROC NEAR PRIVATE
$B66$1:                         ; Preds $B66$0

;;; {

$LN591:
$LN592:

;;; 	if (regs.b.f & FLAGS_CF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;1303.6
$LN593:
        test      al, 1                                         ;1303.17
$LN594:
        jne       $B66$4        ; Prob 15%                      ;1303.2
                                ; LOE ebx ebp esi edi
$B66$2:                         ; Preds $B66$1
$LN595:

;;; 	{
;;; 		cycles_used += 12;
;;; 		regs.pc += (signed char)get_imm8();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1310.3
$LN596:

;;; 		regs.pc++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1311.3
$LN597:
        add       eax, 7                                        ;1310.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1310.3
$LN598:
        add       edx, 1                                        ;1311.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1311.3
                                ; LOE ebx ebp esi edi
$B66$3:                         ; Preds $B66$2

;;; 	}
;;; }

$LN599:
        ret                                                     ;1313.1
                                ; LOE
$B66$4:                         ; Preds $B66$1                  ; Infreq
$LN600:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1305.3
$LN601:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1306.27
        push      ecx                                           ;1306.27
$LN602:
        add       eax, 12                                       ;1305.3
$LN603:
        lea       edx, DWORD PTR [ecx+1]                        ;1306.27
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1306.27
$LN604:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1305.3
$LN605:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1306.27
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1306.27
                                ; LOE eax ebx ebp esi edi
$B66$5:                         ; Preds $B66$4                  ; Infreq
        movsx     eax, al                                       ;1306.27
$LN606:
        add       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;1306.3
        ret                                                     ;1306.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jr_c@@YAXXZ ENDP
.LN?jr_c@@YAXXZ:
;?jr_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jr_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_hlsp@@YAXXZ
; -- Begin  ?add_hlsp@@YAXXZ
; mark_begin;
       ALIGN     4

?add_hlsp@@YAXXZ	PROC NEAR PRIVATE
$B67$1:                         ; Preds $B67$0

;;; {

$LN607:
        sub       esp, 8                                        ;1316.1
$LN608:

;;; 	cycles_used += 11;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;1317.2
$LN609:

;;; 	regs.secret = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1318.16
$LN610:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, dl          ;1318.2
$LN611:
        add       ecx, 11                                       ;1317.2
$LN612:

;;; 	add16(&regs.w.hl, regs.sp);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;1319.20
$LN613:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;1317.2
$LN614:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;1319.2
        call      ?add16@@YAXPAGG@Z                             ;1319.2
                                ; LOE ebx ebp esi edi
$B67$2:                         ; Preds $B67$1
$LN615:

;;; }

        add       esp, 8                                        ;1320.1
        ret                                                     ;1320.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_hlsp@@YAXXZ ENDP
.LN?add_hlsp@@YAXXZ:
;?add_hlsp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_hlsp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ai16@@YAXXZ
; -- Begin  ?ld_ai16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ai16@@YAXXZ	PROC NEAR PRIVATE
$B68$1:                         ; Preds $B68$0

;;; {

$LN616:
$LN617:

;;; 	cycles_used += 13;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1324.2
        add       eax, 13                                       ;1324.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1324.2
$LN618:

;;; 	regs.b.a = machine->peek(get_imm16());

        call      ?get_imm16@@YAGXZ                             ;1325.27
                                ; LOE eax ebx ebp esi edi
$B68$2:                         ; Preds $B68$1
$LN619:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1325.22
$LN620:
        push      eax                                           ;1325.27
$LN621:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1325.22
                                ; LOE eax ebx ebp esi edi
$B68$3:                         ; Preds $B68$2
$LN622:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;1325.2

;;; }

$LN623:
        ret                                                     ;1326.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ai16@@YAXXZ ENDP
.LN?ld_ai16@@YAXXZ:
;?ld_ai16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ai16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_sp@@YAXXZ
; -- Begin  ?dec_sp@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_sp@@YAXXZ	PROC NEAR PRIVATE
$B69$1:                         ; Preds $B69$0

;;; {

$LN624:
$LN625:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1330.2
$LN626:

;;; 	regs.sp--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;1331.2
$LN627:
        add       eax, 6                                        ;1330.2
$LN628:
        add       edx, -1                                       ;1331.2
$LN629:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1330.2
$LN630:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, dx           ;1331.2

;;; }

$LN631:
        ret                                                     ;1332.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_sp@@YAXXZ ENDP
.LN?dec_sp@@YAXXZ:
;?dec_sp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_sp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_a@@YAXXZ
; -- Begin  ?inc_a@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_a@@YAXXZ	PROC NEAR PRIVATE
$B70$1:                         ; Preds $B70$0

;;; {

$LN632:
        push      esi                                           ;1335.1
$LN633:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1336.2
        add       edx, 4                                        ;1336.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1336.2
$LN634:

;;; 	inc8(&regs.b.a);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;1337.2
        call      ?inc8@@YAXPAE@Z                               ;1337.2
                                ; LOE ebx ebp esi edi
$B70$2:                         ; Preds $B70$1
$LN635:

;;; }

        pop       ecx                                           ;1338.1
        ret                                                     ;1338.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_a@@YAXXZ ENDP
.LN?inc_a@@YAXXZ:
;?inc_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_a@@YAXXZ
; -- Begin  ?dec_a@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_a@@YAXXZ	PROC NEAR PRIVATE
$B71$1:                         ; Preds $B71$0

;;; {

$LN636:
        push      esi                                           ;1341.1
$LN637:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1342.2
        add       edx, 4                                        ;1342.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1342.2
$LN638:

;;; 	dec8(&regs.b.a);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;1343.2
        call      ?dec8@@YAXPAE@Z                               ;1343.2
                                ; LOE ebx ebp esi edi
$B71$2:                         ; Preds $B71$1
$LN639:

;;; }

        pop       ecx                                           ;1344.1
        ret                                                     ;1344.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_a@@YAXXZ ENDP
.LN?dec_a@@YAXXZ:
;?dec_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ai8@@YAXXZ
; -- Begin  ?ld_ai8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ai8@@YAXXZ	PROC NEAR PRIVATE
$B72$1:                         ; Preds $B72$0

;;; {

$LN640:
$LN641:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1348.2
$LN642:

;;; 	regs.b.a = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1349.13
        push      ecx                                           ;1349.13
$LN643:
        add       eax, 7                                        ;1348.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1348.2
$LN644:
        lea       edx, DWORD PTR [ecx+1]                        ;1349.13
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1349.13
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;1349.13
        call      ?peekc@MACHINE@@QAEEG@Z                       ;1349.13
                                ; LOE eax ebx ebp esi edi
$B72$2:                         ; Preds $B72$1
$LN645:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;1349.2

;;; }

$LN646:
        ret                                                     ;1350.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ai8@@YAXXZ ENDP
.LN?ld_ai8@@YAXXZ:
;?ld_ai8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ai8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ccf@@YAXXZ
; -- Begin  ?ccf@@YAXXZ
; mark_begin;
       ALIGN     4

?ccf@@YAXXZ	PROC NEAR PRIVATE
$B73$1:                         ; Preds $B73$0

;;; {

$LN647:
$LN648:

;;; 	unsigned char c;
;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1355.2
$LN649:

;;; 	c = (unsigned char)(regs.b.f&FLAGS_CF);
;;; 	regs.b.f &= ~(FLAGS_XF|FLAGS_YF|FLAGS_NF|FLAGS_CF|FLAGS_HF);
;;; 	regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1358.14
$LN650:
        add       edx, 4                                        ;1355.2
$LN651:
        and       ecx, 40                                       ;1358.23
$LN652:
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1355.2
$LN653:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;1356.22
$LN654:
        mov       eax, edx                                      ;1356.31
        and       eax, 1                                        ;1356.31
$LN655:
        and       edx, -60                                      ;1357.2
$LN656:
        or        edx, ecx                                      ;1358.2
        movzx     edx, dl                                       ;1358.2
$LN657:

;;; 	if (c)

        test      eax, eax                                      ;1359.2
        je        $B73$3        ; Prob 50%                      ;1359.2
                                ; LOE edx ebx ebp esi edi
$B73$2:                         ; Preds $B73$1
$LN658:

;;; 		regs.b.f |= FLAGS_HF;

        or        edx, -240                                     ;1360.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;1360.3
        ret                                                     ;1360.3
                                ; LOE ebx ebp esi edi
$B73$3:                         ; Preds $B73$1
$LN659:

;;; 	else
;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;1362.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;1362.3
                                ; LOE ebx ebp esi edi
$B73$4:                         ; Preds $B73$3

;;; }

$LN660:
        ret                                                     ;1363.1
        ALIGN     4
                                ; LOE
; mark_end;
?ccf@@YAXXZ ENDP
.LN?ccf@@YAXXZ:
;?ccf@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ccf@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bb@@YAXXZ
; -- Begin  ?ld_bb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bb@@YAXXZ	PROC NEAR PRIVATE
$B74$1:                         ; Preds $B74$0

;;; {

$LN661:
$LN662:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1367.2
        add       eax, 4                                        ;1367.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1367.2

;;; }

$LN663:
        ret                                                     ;1368.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bb@@YAXXZ ENDP
.LN?ld_bb@@YAXXZ:
;?ld_bb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bc@@YAXXZ
; -- Begin  ?ld_bc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bc@@YAXXZ	PROC NEAR PRIVATE
$B75$1:                         ; Preds $B75$0

;;; {

$LN664:
$LN665:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1372.2
$LN666:

;;; 	regs.b.b = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1373.13
$LN667:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1373.2
$LN668:
        add       eax, 4                                        ;1372.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1372.2

;;; }

$LN669:
        ret                                                     ;1374.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bc@@YAXXZ ENDP
.LN?ld_bc@@YAXXZ:
;?ld_bc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bd@@YAXXZ
; -- Begin  ?ld_bd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bd@@YAXXZ	PROC NEAR PRIVATE
$B76$1:                         ; Preds $B76$0

;;; {

$LN670:
$LN671:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1377.2
$LN672:

;;; 	regs.b.b = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1378.13
$LN673:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1378.2
$LN674:
        add       eax, 4                                        ;1377.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1377.2

;;; }

$LN675:
        ret                                                     ;1379.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bd@@YAXXZ ENDP
.LN?ld_bd@@YAXXZ:
;?ld_bd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_be@@YAXXZ
; -- Begin  ?ld_be@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_be@@YAXXZ	PROC NEAR PRIVATE
$B77$1:                         ; Preds $B77$0

;;; {

$LN676:
$LN677:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1383.2
$LN678:

;;; 	regs.b.b = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1384.13
$LN679:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1384.2
$LN680:
        add       eax, 4                                        ;1383.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1383.2

;;; }

$LN681:
        ret                                                     ;1385.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_be@@YAXXZ ENDP
.LN?ld_be@@YAXXZ:
;?ld_be@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_be@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bh@@YAXXZ
; -- Begin  ?ld_bh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bh@@YAXXZ	PROC NEAR PRIVATE
$B78$1:                         ; Preds $B78$0

;;; {

$LN682:
$LN683:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1389.2
$LN684:

;;; 	regs.b.b = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1390.13
$LN685:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1390.2
$LN686:
        add       eax, 4                                        ;1389.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1389.2

;;; }

$LN687:
        ret                                                     ;1391.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bh@@YAXXZ ENDP
.LN?ld_bh@@YAXXZ:
;?ld_bh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bl@@YAXXZ
; -- Begin  ?ld_bl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bl@@YAXXZ	PROC NEAR PRIVATE
$B79$1:                         ; Preds $B79$0

;;; {

$LN688:
$LN689:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1395.2
$LN690:

;;; 	regs.b.b = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1396.13
$LN691:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1396.2
$LN692:
        add       eax, 4                                        ;1395.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1395.2

;;; }

$LN693:
        ret                                                     ;1397.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bl@@YAXXZ ENDP
.LN?ld_bl@@YAXXZ:
;?ld_bl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bhl@@YAXXZ
; -- Begin  ?ld_bhl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bhl@@YAXXZ	PROC NEAR PRIVATE
$B80$1:                         ; Preds $B80$0

;;; {

$LN694:
$LN695:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1400.2
$LN696:

;;; 	regs.b.b = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1401.27
$LN697:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1401.22
$LN698:
        add       eax, 7                                        ;1400.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1400.2
$LN699:
        push      edx                                           ;1401.27
$LN700:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1401.22
                                ; LOE eax ebx ebp esi edi
$B80$2:                         ; Preds $B80$1
$LN701:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, al           ;1401.2

;;; }

$LN702:
        ret                                                     ;1402.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bhl@@YAXXZ ENDP
.LN?ld_bhl@@YAXXZ:
;?ld_bhl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bhl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ba@@YAXXZ
; -- Begin  ?ld_ba@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ba@@YAXXZ	PROC NEAR PRIVATE
$B81$1:                         ; Preds $B81$0

;;; {

$LN703:
$LN704:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1405.2
$LN705:

;;; 	regs.b.b = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1406.13
$LN706:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, dl           ;1406.2
$LN707:
        add       eax, 4                                        ;1405.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1405.2

;;; }

$LN708:
        ret                                                     ;1407.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ba@@YAXXZ ENDP
.LN?ld_ba@@YAXXZ:
;?ld_ba@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ba@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cb@@YAXXZ
; -- Begin  ?ld_cb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cb@@YAXXZ	PROC NEAR PRIVATE
$B82$1:                         ; Preds $B82$0

;;; {

$LN709:
$LN710:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1411.2
$LN711:

;;; 	regs.b.c = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1412.13
$LN712:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1412.2
$LN713:
        add       eax, 4                                        ;1411.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1411.2

;;; }

$LN714:
        ret                                                     ;1413.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cb@@YAXXZ ENDP
.LN?ld_cb@@YAXXZ:
;?ld_cb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cc@@YAXXZ
; -- Begin  ?ld_cc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cc@@YAXXZ	PROC NEAR PRIVATE
$B83$1:                         ; Preds $B83$0

;;; {

$LN715:
$LN716:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1416.2
        add       eax, 4                                        ;1416.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1416.2

;;; }

$LN717:
        ret                                                     ;1417.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cc@@YAXXZ ENDP
.LN?ld_cc@@YAXXZ:
;?ld_cc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cd@@YAXXZ
; -- Begin  ?ld_cd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cd@@YAXXZ	PROC NEAR PRIVATE
$B84$1:                         ; Preds $B84$0

;;; {

$LN718:
$LN719:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1420.2
$LN720:

;;; 	regs.b.c = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1421.13
$LN721:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1421.2
$LN722:
        add       eax, 4                                        ;1420.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1420.2

;;; }

$LN723:
        ret                                                     ;1422.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cd@@YAXXZ ENDP
.LN?ld_cd@@YAXXZ:
;?ld_cd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ce@@YAXXZ
; -- Begin  ?ld_ce@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ce@@YAXXZ	PROC NEAR PRIVATE
$B85$1:                         ; Preds $B85$0

;;; {

$LN724:
$LN725:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1425.2
$LN726:

;;; 	regs.b.c = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1426.13
$LN727:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1426.2
$LN728:
        add       eax, 4                                        ;1425.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1425.2

;;; }

$LN729:
        ret                                                     ;1427.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ce@@YAXXZ ENDP
.LN?ld_ce@@YAXXZ:
;?ld_ce@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ce@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ch@@YAXXZ
; -- Begin  ?ld_ch@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ch@@YAXXZ	PROC NEAR PRIVATE
$B86$1:                         ; Preds $B86$0

;;; {

$LN730:
$LN731:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1430.2
$LN732:

;;; 	regs.b.c = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1431.13
$LN733:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1431.2
$LN734:
        add       eax, 4                                        ;1430.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1430.2

;;; }

$LN735:
        ret                                                     ;1432.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ch@@YAXXZ ENDP
.LN?ld_ch@@YAXXZ:
;?ld_ch@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ch@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cl@@YAXXZ
; -- Begin  ?ld_cl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cl@@YAXXZ	PROC NEAR PRIVATE
$B87$1:                         ; Preds $B87$0

;;; {

$LN736:
$LN737:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1435.2
$LN738:

;;; 	regs.b.c = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1436.13
$LN739:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1436.2
$LN740:
        add       eax, 4                                        ;1435.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1435.2

;;; }

$LN741:
        ret                                                     ;1437.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cl@@YAXXZ ENDP
.LN?ld_cl@@YAXXZ:
;?ld_cl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_chl@@YAXXZ
; -- Begin  ?ld_chl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_chl@@YAXXZ	PROC NEAR PRIVATE
$B88$1:                         ; Preds $B88$0

;;; {

$LN742:
$LN743:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1440.2
$LN744:

;;; 	regs.b.c = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1441.27
$LN745:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1441.22
$LN746:
        add       eax, 7                                        ;1440.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1440.2
$LN747:
        push      edx                                           ;1441.27
$LN748:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1441.22
                                ; LOE eax ebx ebp esi edi
$B88$2:                         ; Preds $B88$1
$LN749:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, al           ;1441.2

;;; }

$LN750:
        ret                                                     ;1442.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_chl@@YAXXZ ENDP
.LN?ld_chl@@YAXXZ:
;?ld_chl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_chl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ca@@YAXXZ
; -- Begin  ?ld_ca@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ca@@YAXXZ	PROC NEAR PRIVATE
$B89$1:                         ; Preds $B89$0

;;; {

$LN751:
$LN752:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1445.2
$LN753:

;;; 	regs.b.c = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1446.13
$LN754:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, dl           ;1446.2
$LN755:
        add       eax, 4                                        ;1445.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1445.2

;;; }

$LN756:
        ret                                                     ;1447.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ca@@YAXXZ ENDP
.LN?ld_ca@@YAXXZ:
;?ld_ca@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ca@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_db@@YAXXZ
; -- Begin  ?ld_db@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_db@@YAXXZ	PROC NEAR PRIVATE
$B90$1:                         ; Preds $B90$0

;;; {

$LN757:
$LN758:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1450.2
$LN759:

;;; 	regs.b.d = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1451.13
$LN760:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1451.2
$LN761:
        add       eax, 4                                        ;1450.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1450.2

;;; }

$LN762:
        ret                                                     ;1452.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_db@@YAXXZ ENDP
.LN?ld_db@@YAXXZ:
;?ld_db@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_db@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dc@@YAXXZ
; -- Begin  ?ld_dc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dc@@YAXXZ	PROC NEAR PRIVATE
$B91$1:                         ; Preds $B91$0

;;; {

$LN763:
$LN764:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1455.2
$LN765:

;;; 	regs.b.d = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1456.13
$LN766:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1456.2
$LN767:
        add       eax, 4                                        ;1455.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1455.2

;;; }

$LN768:
        ret                                                     ;1457.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dc@@YAXXZ ENDP
.LN?ld_dc@@YAXXZ:
;?ld_dc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dd@@YAXXZ
; -- Begin  ?ld_dd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dd@@YAXXZ	PROC NEAR PRIVATE
$B92$1:                         ; Preds $B92$0

;;; {

$LN769:
$LN770:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1460.2
        add       eax, 4                                        ;1460.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1460.2

;;; }

$LN771:
        ret                                                     ;1461.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dd@@YAXXZ ENDP
.LN?ld_dd@@YAXXZ:
;?ld_dd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_de@@YAXXZ
; -- Begin  ?ld_de@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_de@@YAXXZ	PROC NEAR PRIVATE
$B93$1:                         ; Preds $B93$0

;;; {

$LN772:
$LN773:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1464.2
$LN774:

;;; 	regs.b.d = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1465.13
$LN775:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1465.2
$LN776:
        add       eax, 4                                        ;1464.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1464.2

;;; }

$LN777:
        ret                                                     ;1466.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_de@@YAXXZ ENDP
.LN?ld_de@@YAXXZ:
;?ld_de@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_de@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dh@@YAXXZ
; -- Begin  ?ld_dh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dh@@YAXXZ	PROC NEAR PRIVATE
$B94$1:                         ; Preds $B94$0

;;; {

$LN778:
$LN779:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1469.2
$LN780:

;;; 	regs.b.d = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1470.13
$LN781:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1470.2
$LN782:
        add       eax, 4                                        ;1469.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1469.2

;;; }

$LN783:
        ret                                                     ;1471.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dh@@YAXXZ ENDP
.LN?ld_dh@@YAXXZ:
;?ld_dh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dl@@YAXXZ
; -- Begin  ?ld_dl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dl@@YAXXZ	PROC NEAR PRIVATE
$B95$1:                         ; Preds $B95$0

;;; {

$LN784:
$LN785:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1474.2
$LN786:

;;; 	regs.b.d = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1475.13
$LN787:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1475.2
$LN788:
        add       eax, 4                                        ;1474.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1474.2

;;; }

$LN789:
        ret                                                     ;1476.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dl@@YAXXZ ENDP
.LN?ld_dl@@YAXXZ:
;?ld_dl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dhl@@YAXXZ
; -- Begin  ?ld_dhl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dhl@@YAXXZ	PROC NEAR PRIVATE
$B96$1:                         ; Preds $B96$0

;;; {

$LN790:
$LN791:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1479.2
$LN792:

;;; 	regs.b.d = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1480.27
$LN793:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1480.22
$LN794:
        add       eax, 7                                        ;1479.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1479.2
$LN795:
        push      edx                                           ;1480.27
$LN796:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1480.22
                                ; LOE eax ebx ebp esi edi
$B96$2:                         ; Preds $B96$1
$LN797:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, al           ;1480.2

;;; }

$LN798:
        ret                                                     ;1481.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dhl@@YAXXZ ENDP
.LN?ld_dhl@@YAXXZ:
;?ld_dhl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dhl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_da@@YAXXZ
; -- Begin  ?ld_da@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_da@@YAXXZ	PROC NEAR PRIVATE
$B97$1:                         ; Preds $B97$0

;;; {

$LN799:
$LN800:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1484.2
$LN801:

;;; 	regs.b.d = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1485.13
$LN802:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, dl           ;1485.2
$LN803:
        add       eax, 4                                        ;1484.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1484.2

;;; }

$LN804:
        ret                                                     ;1486.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_da@@YAXXZ ENDP
.LN?ld_da@@YAXXZ:
;?ld_da@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_da@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_eb@@YAXXZ
; -- Begin  ?ld_eb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_eb@@YAXXZ	PROC NEAR PRIVATE
$B98$1:                         ; Preds $B98$0

;;; {

$LN805:
$LN806:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1489.2
$LN807:

;;; 	regs.b.e = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1490.13
$LN808:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1490.2
$LN809:
        add       eax, 4                                        ;1489.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1489.2

;;; }

$LN810:
        ret                                                     ;1491.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_eb@@YAXXZ ENDP
.LN?ld_eb@@YAXXZ:
;?ld_eb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_eb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ec@@YAXXZ
; -- Begin  ?ld_ec@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ec@@YAXXZ	PROC NEAR PRIVATE
$B99$1:                         ; Preds $B99$0

;;; {

$LN811:
$LN812:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1494.2
$LN813:

;;; 	regs.b.e = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1495.13
$LN814:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1495.2
$LN815:
        add       eax, 4                                        ;1494.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1494.2

;;; }

$LN816:
        ret                                                     ;1496.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ec@@YAXXZ ENDP
.LN?ld_ec@@YAXXZ:
;?ld_ec@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ec@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ed@@YAXXZ
; -- Begin  ?ld_ed@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ed@@YAXXZ	PROC NEAR PRIVATE
$B100$1:                        ; Preds $B100$0

;;; {

$LN817:
$LN818:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1499.2
$LN819:

;;; 	regs.b.e = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1500.13
$LN820:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1500.2
$LN821:
        add       eax, 4                                        ;1499.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1499.2

;;; }

$LN822:
        ret                                                     ;1501.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ed@@YAXXZ ENDP
.LN?ld_ed@@YAXXZ:
;?ld_ed@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ed@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ee@@YAXXZ
; -- Begin  ?ld_ee@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ee@@YAXXZ	PROC NEAR PRIVATE
$B101$1:                        ; Preds $B101$0

;;; {

$LN823:
$LN824:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1504.2
        add       eax, 4                                        ;1504.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1504.2

;;; }

$LN825:
        ret                                                     ;1505.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ee@@YAXXZ ENDP
.LN?ld_ee@@YAXXZ:
;?ld_ee@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ee@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_eh@@YAXXZ
; -- Begin  ?ld_eh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_eh@@YAXXZ	PROC NEAR PRIVATE
$B102$1:                        ; Preds $B102$0

;;; {

$LN826:
$LN827:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1508.2
$LN828:

;;; 	regs.b.e = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1509.13
$LN829:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1509.2
$LN830:
        add       eax, 4                                        ;1508.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1508.2

;;; }

$LN831:
        ret                                                     ;1510.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_eh@@YAXXZ ENDP
.LN?ld_eh@@YAXXZ:
;?ld_eh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_eh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_el@@YAXXZ
; -- Begin  ?ld_el@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_el@@YAXXZ	PROC NEAR PRIVATE
$B103$1:                        ; Preds $B103$0

;;; {

$LN832:
$LN833:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1513.2
$LN834:

;;; 	regs.b.e = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1514.13
$LN835:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1514.2
$LN836:
        add       eax, 4                                        ;1513.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1513.2

;;; }

$LN837:
        ret                                                     ;1515.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_el@@YAXXZ ENDP
.LN?ld_el@@YAXXZ:
;?ld_el@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_el@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ehl@@YAXXZ
; -- Begin  ?ld_ehl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ehl@@YAXXZ	PROC NEAR PRIVATE
$B104$1:                        ; Preds $B104$0

;;; {

$LN838:
$LN839:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1518.2
$LN840:

;;; 	regs.b.e = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1519.27
$LN841:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1519.22
$LN842:
        add       eax, 7                                        ;1518.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1518.2
$LN843:
        push      edx                                           ;1519.27
$LN844:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1519.22
                                ; LOE eax ebx ebp esi edi
$B104$2:                        ; Preds $B104$1
$LN845:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, al           ;1519.2

;;; }

$LN846:
        ret                                                     ;1520.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ehl@@YAXXZ ENDP
.LN?ld_ehl@@YAXXZ:
;?ld_ehl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ehl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ea@@YAXXZ
; -- Begin  ?ld_ea@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ea@@YAXXZ	PROC NEAR PRIVATE
$B105$1:                        ; Preds $B105$0

;;; {

$LN847:
$LN848:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1523.2
$LN849:

;;; 	regs.b.e = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1524.13
$LN850:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, dl           ;1524.2
$LN851:
        add       eax, 4                                        ;1523.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1523.2

;;; }

$LN852:
        ret                                                     ;1525.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ea@@YAXXZ ENDP
.LN?ld_ea@@YAXXZ:
;?ld_ea@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ea@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hb@@YAXXZ
; -- Begin  ?ld_hb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hb@@YAXXZ	PROC NEAR PRIVATE
$B106$1:                        ; Preds $B106$0

;;; {

$LN853:
$LN854:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1528.2
$LN855:

;;; 	regs.b.h = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1529.13
$LN856:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1529.2
$LN857:
        add       eax, 4                                        ;1528.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1528.2

;;; }

$LN858:
        ret                                                     ;1530.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hb@@YAXXZ ENDP
.LN?ld_hb@@YAXXZ:
;?ld_hb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hc@@YAXXZ
; -- Begin  ?ld_hc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hc@@YAXXZ	PROC NEAR PRIVATE
$B107$1:                        ; Preds $B107$0

;;; {

$LN859:
$LN860:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1533.2
$LN861:

;;; 	regs.b.h = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1534.13
$LN862:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1534.2
$LN863:
        add       eax, 4                                        ;1533.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1533.2

;;; }

$LN864:
        ret                                                     ;1535.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hc@@YAXXZ ENDP
.LN?ld_hc@@YAXXZ:
;?ld_hc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hd@@YAXXZ
; -- Begin  ?ld_hd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hd@@YAXXZ	PROC NEAR PRIVATE
$B108$1:                        ; Preds $B108$0

;;; {

$LN865:
$LN866:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1538.2
$LN867:

;;; 	regs.b.h = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1539.13
$LN868:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1539.2
$LN869:
        add       eax, 4                                        ;1538.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1538.2

;;; }

$LN870:
        ret                                                     ;1540.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hd@@YAXXZ ENDP
.LN?ld_hd@@YAXXZ:
;?ld_hd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_he@@YAXXZ
; -- Begin  ?ld_he@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_he@@YAXXZ	PROC NEAR PRIVATE
$B109$1:                        ; Preds $B109$0

;;; {

$LN871:
$LN872:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1543.2
$LN873:

;;; 	regs.b.h = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1544.13
$LN874:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1544.2
$LN875:
        add       eax, 4                                        ;1543.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1543.2

;;; }

$LN876:
        ret                                                     ;1545.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_he@@YAXXZ ENDP
.LN?ld_he@@YAXXZ:
;?ld_he@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_he@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hh@@YAXXZ
; -- Begin  ?ld_hh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hh@@YAXXZ	PROC NEAR PRIVATE
$B110$1:                        ; Preds $B110$0

;;; {

$LN877:
$LN878:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1548.2
        add       eax, 4                                        ;1548.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1548.2

;;; }

$LN879:
        ret                                                     ;1549.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hh@@YAXXZ ENDP
.LN?ld_hh@@YAXXZ:
;?ld_hh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hl@@YAXXZ
; -- Begin  ?ld_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hl@@YAXXZ	PROC NEAR PRIVATE
$B111$1:                        ; Preds $B111$0

;;; {

$LN880:
$LN881:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1552.2
$LN882:

;;; 	regs.b.h = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1553.13
$LN883:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1553.2
$LN884:
        add       eax, 4                                        ;1552.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1552.2

;;; }

$LN885:
        ret                                                     ;1554.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hl@@YAXXZ ENDP
.LN?ld_hl@@YAXXZ:
;?ld_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hhl@@YAXXZ
; -- Begin  ?ld_hhl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hhl@@YAXXZ	PROC NEAR PRIVATE
$B112$1:                        ; Preds $B112$0

;;; {

$LN886:
$LN887:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1557.2
$LN888:

;;; 	regs.b.h = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1558.27
$LN889:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1558.22
$LN890:
        add       eax, 7                                        ;1557.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1557.2
$LN891:
        push      edx                                           ;1558.27
$LN892:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1558.22
                                ; LOE eax ebx ebp esi edi
$B112$2:                        ; Preds $B112$1
$LN893:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, al           ;1558.2

;;; }

$LN894:
        ret                                                     ;1559.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hhl@@YAXXZ ENDP
.LN?ld_hhl@@YAXXZ:
;?ld_hhl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hhl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ha@@YAXXZ
; -- Begin  ?ld_ha@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ha@@YAXXZ	PROC NEAR PRIVATE
$B113$1:                        ; Preds $B113$0

;;; {

$LN895:
$LN896:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1562.2
$LN897:

;;; 	regs.b.h = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1563.13
$LN898:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, dl           ;1563.2
$LN899:
        add       eax, 4                                        ;1562.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1562.2

;;; }

$LN900:
        ret                                                     ;1564.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ha@@YAXXZ ENDP
.LN?ld_ha@@YAXXZ:
;?ld_ha@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ha@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_lb@@YAXXZ
; -- Begin  ?ld_lb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_lb@@YAXXZ	PROC NEAR PRIVATE
$B114$1:                        ; Preds $B114$0

;;; {

$LN901:
$LN902:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1567.2
$LN903:

;;; 	regs.b.l = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1568.13
$LN904:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1568.2
$LN905:
        add       eax, 4                                        ;1567.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1567.2

;;; }

$LN906:
        ret                                                     ;1569.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_lb@@YAXXZ ENDP
.LN?ld_lb@@YAXXZ:
;?ld_lb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_lb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_lc@@YAXXZ
; -- Begin  ?ld_lc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_lc@@YAXXZ	PROC NEAR PRIVATE
$B115$1:                        ; Preds $B115$0

;;; {

$LN907:
$LN908:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1572.2
$LN909:

;;; 	regs.b.l = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1573.13
$LN910:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1573.2
$LN911:
        add       eax, 4                                        ;1572.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1572.2

;;; }

$LN912:
        ret                                                     ;1574.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_lc@@YAXXZ ENDP
.LN?ld_lc@@YAXXZ:
;?ld_lc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_lc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ld@@YAXXZ
; -- Begin  ?ld_ld@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ld@@YAXXZ	PROC NEAR PRIVATE
$B116$1:                        ; Preds $B116$0

;;; {

$LN913:
$LN914:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1577.2
$LN915:

;;; 	regs.b.l = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1578.13
$LN916:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1578.2
$LN917:
        add       eax, 4                                        ;1577.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1577.2

;;; }

$LN918:
        ret                                                     ;1579.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ld@@YAXXZ ENDP
.LN?ld_ld@@YAXXZ:
;?ld_ld@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ld@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_le@@YAXXZ
; -- Begin  ?ld_le@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_le@@YAXXZ	PROC NEAR PRIVATE
$B117$1:                        ; Preds $B117$0

;;; {

$LN919:
$LN920:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1582.2
$LN921:

;;; 	regs.b.l = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1583.13
$LN922:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1583.2
$LN923:
        add       eax, 4                                        ;1582.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1582.2

;;; }

$LN924:
        ret                                                     ;1584.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_le@@YAXXZ ENDP
.LN?ld_le@@YAXXZ:
;?ld_le@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_le@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_lh@@YAXXZ
; -- Begin  ?ld_lh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_lh@@YAXXZ	PROC NEAR PRIVATE
$B118$1:                        ; Preds $B118$0

;;; {

$LN925:
$LN926:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1587.2
$LN927:

;;; 	regs.b.l = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1588.13
$LN928:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1588.2
$LN929:
        add       eax, 4                                        ;1587.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1587.2

;;; }

$LN930:
        ret                                                     ;1589.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_lh@@YAXXZ ENDP
.LN?ld_lh@@YAXXZ:
;?ld_lh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_lh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ll@@YAXXZ
; -- Begin  ?ld_ll@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ll@@YAXXZ	PROC NEAR PRIVATE
$B119$1:                        ; Preds $B119$0

;;; {

$LN931:
$LN932:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1592.2
        add       eax, 4                                        ;1592.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1592.2

;;; }

$LN933:
        ret                                                     ;1593.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ll@@YAXXZ ENDP
.LN?ld_ll@@YAXXZ:
;?ld_ll@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ll@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_lhl@@YAXXZ
; -- Begin  ?ld_lhl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_lhl@@YAXXZ	PROC NEAR PRIVATE
$B120$1:                        ; Preds $B120$0

;;; {

$LN934:
$LN935:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1596.2
$LN936:

;;; 	regs.b.l = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1597.27
$LN937:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1597.22
$LN938:
        add       eax, 7                                        ;1596.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1596.2
$LN939:
        push      edx                                           ;1597.27
$LN940:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1597.22
                                ; LOE eax ebx ebp esi edi
$B120$2:                        ; Preds $B120$1
$LN941:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, al           ;1597.2

;;; }

$LN942:
        ret                                                     ;1598.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_lhl@@YAXXZ ENDP
.LN?ld_lhl@@YAXXZ:
;?ld_lhl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_lhl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_la@@YAXXZ
; -- Begin  ?ld_la@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_la@@YAXXZ	PROC NEAR PRIVATE
$B121$1:                        ; Preds $B121$0

;;; {

$LN943:
$LN944:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1601.2
$LN945:

;;; 	regs.b.l = regs.b.a;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1602.13
$LN946:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, dl           ;1602.2
$LN947:
        add       eax, 4                                        ;1601.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1601.2

;;; }

$LN948:
        ret                                                     ;1603.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_la@@YAXXZ ENDP
.LN?ld_la@@YAXXZ:
;?ld_la@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_la@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hlb@@YAXXZ
; -- Begin  ?ld_hlb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hlb@@YAXXZ	PROC NEAR PRIVATE
$B122$1:                        ; Preds $B122$0

;;; {

$LN949:
$LN950:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1606.2
$LN951:

;;; 	machine->poke(regs.w.hl, regs.b.b);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1607.16
$LN952:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1607.27
$LN953:
        add       eax, 7                                        ;1606.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1606.2
$LN954:
        push      edx                                           ;1607.27
        push      ecx                                           ;1607.27
$LN955:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1607.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1607.11
                                ; LOE ebx ebp esi edi
$B122$2:                        ; Preds $B122$1

;;; }

$LN956:
        ret                                                     ;1608.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hlb@@YAXXZ ENDP
.LN?ld_hlb@@YAXXZ:
;?ld_hlb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hlb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hlc@@YAXXZ
; -- Begin  ?ld_hlc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hlc@@YAXXZ	PROC NEAR PRIVATE
$B123$1:                        ; Preds $B123$0

;;; {

$LN957:
$LN958:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1611.2
$LN959:

;;; 	machine->poke(regs.w.hl, regs.b.c);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1612.16
$LN960:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1612.27
$LN961:
        add       eax, 7                                        ;1611.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1611.2
$LN962:
        push      edx                                           ;1612.27
        push      ecx                                           ;1612.27
$LN963:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1612.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1612.11
                                ; LOE ebx ebp esi edi
$B123$2:                        ; Preds $B123$1

;;; }

$LN964:
        ret                                                     ;1613.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hlc@@YAXXZ ENDP
.LN?ld_hlc@@YAXXZ:
;?ld_hlc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hlc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hld@@YAXXZ
; -- Begin  ?ld_hld@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hld@@YAXXZ	PROC NEAR PRIVATE
$B124$1:                        ; Preds $B124$0

;;; {

$LN965:
$LN966:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1616.2
$LN967:

;;; 	machine->poke(regs.w.hl, regs.b.d);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1617.16
$LN968:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1617.27
$LN969:
        add       eax, 7                                        ;1616.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1616.2
$LN970:
        push      edx                                           ;1617.27
        push      ecx                                           ;1617.27
$LN971:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1617.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1617.11
                                ; LOE ebx ebp esi edi
$B124$2:                        ; Preds $B124$1

;;; }

$LN972:
        ret                                                     ;1618.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hld@@YAXXZ ENDP
.LN?ld_hld@@YAXXZ:
;?ld_hld@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hld@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hle@@YAXXZ
; -- Begin  ?ld_hle@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hle@@YAXXZ	PROC NEAR PRIVATE
$B125$1:                        ; Preds $B125$0

;;; {

$LN973:
$LN974:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1621.2
$LN975:

;;; 	machine->poke(regs.w.hl, regs.b.e);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1622.16
$LN976:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1622.27
$LN977:
        add       eax, 7                                        ;1621.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1621.2
$LN978:
        push      edx                                           ;1622.27
        push      ecx                                           ;1622.27
$LN979:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1622.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1622.11
                                ; LOE ebx ebp esi edi
$B125$2:                        ; Preds $B125$1

;;; }

$LN980:
        ret                                                     ;1623.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hle@@YAXXZ ENDP
.LN?ld_hle@@YAXXZ:
;?ld_hle@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hle@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hlh@@YAXXZ
; -- Begin  ?ld_hlh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hlh@@YAXXZ	PROC NEAR PRIVATE
$B126$1:                        ; Preds $B126$0

;;; {

$LN981:
$LN982:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1626.2
$LN983:

;;; 	machine->poke(regs.w.hl, regs.b.h);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1627.16
$LN984:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1627.27
$LN985:
        add       eax, 7                                        ;1626.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1626.2
$LN986:
        push      edx                                           ;1627.27
        push      ecx                                           ;1627.27
$LN987:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1627.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1627.11
                                ; LOE ebx ebp esi edi
$B126$2:                        ; Preds $B126$1

;;; }

$LN988:
        ret                                                     ;1628.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hlh@@YAXXZ ENDP
.LN?ld_hlh@@YAXXZ:
;?ld_hlh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hlh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hll@@YAXXZ
; -- Begin  ?ld_hll@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hll@@YAXXZ	PROC NEAR PRIVATE
$B127$1:                        ; Preds $B127$0

;;; {

$LN989:
$LN990:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1631.2
$LN991:

;;; 	machine->poke(regs.w.hl, regs.b.l);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1632.16
$LN992:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1632.27
$LN993:
        add       eax, 7                                        ;1631.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1631.2
$LN994:
        push      edx                                           ;1632.27
        push      ecx                                           ;1632.27
$LN995:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1632.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1632.11
                                ; LOE ebx ebp esi edi
$B127$2:                        ; Preds $B127$1

;;; }

$LN996:
        ret                                                     ;1633.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hll@@YAXXZ ENDP
.LN?ld_hll@@YAXXZ:
;?ld_hll@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hll@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hla@@YAXXZ
; -- Begin  ?ld_hla@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hla@@YAXXZ	PROC NEAR PRIVATE
$B128$1:                        ; Preds $B128$0

;;; {

$LN997:
$LN998:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1643.2
$LN999:

;;; 	machine->poke(regs.w.hl, regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1644.16
$LN1000:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1644.27
$LN1001:
        add       eax, 7                                        ;1643.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1643.2
$LN1002:
        push      edx                                           ;1644.27
        push      ecx                                           ;1644.27
$LN1003:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1644.11
        call      ?poke@MACHINE@@QAEXGE@Z                       ;1644.11
                                ; LOE ebx ebp esi edi
$B128$2:                        ; Preds $B128$1

;;; }

$LN1004:
        ret                                                     ;1645.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hla@@YAXXZ ENDP
.LN?ld_hla@@YAXXZ:
;?ld_hla@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hla@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ab@@YAXXZ
; -- Begin  ?ld_ab@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ab@@YAXXZ	PROC NEAR PRIVATE
$B129$1:                        ; Preds $B129$0

;;; {

$LN1005:
$LN1006:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1649.2
$LN1007:

;;; 	regs.b.a = regs.b.b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1650.13
$LN1008:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1650.2
$LN1009:
        add       eax, 4                                        ;1649.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1649.2

;;; }

$LN1010:
        ret                                                     ;1651.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ab@@YAXXZ ENDP
.LN?ld_ab@@YAXXZ:
;?ld_ab@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ab@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ac@@YAXXZ
; -- Begin  ?ld_ac@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ac@@YAXXZ	PROC NEAR PRIVATE
$B130$1:                        ; Preds $B130$0

;;; {

$LN1011:
$LN1012:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1654.2
$LN1013:

;;; 	regs.b.a = regs.b.c;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1655.13
$LN1014:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1655.2
$LN1015:
        add       eax, 4                                        ;1654.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1654.2

;;; }

$LN1016:
        ret                                                     ;1656.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ac@@YAXXZ ENDP
.LN?ld_ac@@YAXXZ:
;?ld_ac@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ac@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ad@@YAXXZ
; -- Begin  ?ld_ad@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ad@@YAXXZ	PROC NEAR PRIVATE
$B131$1:                        ; Preds $B131$0

;;; {

$LN1017:
$LN1018:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1659.2
$LN1019:

;;; 	regs.b.a = regs.b.d;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1660.13
$LN1020:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1660.2
$LN1021:
        add       eax, 4                                        ;1659.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1659.2

;;; }

$LN1022:
        ret                                                     ;1661.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ad@@YAXXZ ENDP
.LN?ld_ad@@YAXXZ:
;?ld_ad@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ad@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ae@@YAXXZ
; -- Begin  ?ld_ae@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ae@@YAXXZ	PROC NEAR PRIVATE
$B132$1:                        ; Preds $B132$0

;;; {

$LN1023:
$LN1024:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1664.2
$LN1025:

;;; 	regs.b.a = regs.b.e;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1665.13
$LN1026:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1665.2
$LN1027:
        add       eax, 4                                        ;1664.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1664.2

;;; }

$LN1028:
        ret                                                     ;1666.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ae@@YAXXZ ENDP
.LN?ld_ae@@YAXXZ:
;?ld_ae@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ae@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ah@@YAXXZ
; -- Begin  ?ld_ah@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ah@@YAXXZ	PROC NEAR PRIVATE
$B133$1:                        ; Preds $B133$0

;;; {

$LN1029:
$LN1030:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1669.2
$LN1031:

;;; 	regs.b.a = regs.b.h;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1670.13
$LN1032:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1670.2
$LN1033:
        add       eax, 4                                        ;1669.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1669.2

;;; }

$LN1034:
        ret                                                     ;1671.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ah@@YAXXZ ENDP
.LN?ld_ah@@YAXXZ:
;?ld_ah@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ah@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_al@@YAXXZ
; -- Begin  ?ld_al@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_al@@YAXXZ	PROC NEAR PRIVATE
$B134$1:                        ; Preds $B134$0

;;; {

$LN1035:
$LN1036:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1674.2
$LN1037:

;;; 	regs.b.a = regs.b.l;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1675.13
$LN1038:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;1675.2
$LN1039:
        add       eax, 4                                        ;1674.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1674.2

;;; }

$LN1040:
        ret                                                     ;1676.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_al@@YAXXZ ENDP
.LN?ld_al@@YAXXZ:
;?ld_al@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_al@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ahl@@YAXXZ
; -- Begin  ?ld_ahl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ahl@@YAXXZ	PROC NEAR PRIVATE
$B135$1:                        ; Preds $B135$0

;;; {

$LN1041:
$LN1042:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1679.2
$LN1043:

;;; 	regs.b.a = machine->peek(regs.w.hl);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1680.27
$LN1044:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1680.22
$LN1045:
        add       eax, 7                                        ;1679.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1679.2
$LN1046:
        push      edx                                           ;1680.27
$LN1047:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1680.22
                                ; LOE eax ebx ebp esi edi
$B135$2:                        ; Preds $B135$1
$LN1048:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;1680.2

;;; }

$LN1049:
        ret                                                     ;1681.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ahl@@YAXXZ ENDP
.LN?ld_ahl@@YAXXZ:
;?ld_ahl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ahl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_aa@@YAXXZ
; -- Begin  ?ld_aa@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_aa@@YAXXZ	PROC NEAR PRIVATE
$B136$1:                        ; Preds $B136$0

;;; {

$LN1050:
$LN1051:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1684.2
        add       eax, 4                                        ;1684.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1684.2

;;; }

$LN1052:
        ret                                                     ;1685.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_aa@@YAXXZ ENDP
.LN?ld_aa@@YAXXZ:
;?ld_aa@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_aa@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_b@@YAXXZ
; -- Begin  ?add_b@@YAXXZ
; mark_begin;
       ALIGN     4

?add_b@@YAXXZ	PROC NEAR PRIVATE
$B137$1:                        ; Preds $B137$0

;;; {

$LN1053:
        push      esi                                           ;1688.1
$LN1054:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1689.2
$LN1055:

;;; 	add(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1690.6
$LN1056:
        add       edx, 4                                        ;1689.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1689.2
$LN1057:
        call      ?add@@YAXE@Z                                  ;1690.2
                                ; LOE ebx ebp esi edi
$B137$2:                        ; Preds $B137$1
$LN1058:

;;; }

        pop       ecx                                           ;1691.1
        ret                                                     ;1691.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_b@@YAXXZ ENDP
.LN?add_b@@YAXXZ:
;?add_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_c@@YAXXZ
; -- Begin  ?add_c@@YAXXZ
; mark_begin;
       ALIGN     4

?add_c@@YAXXZ	PROC NEAR PRIVATE
$B138$1:                        ; Preds $B138$0

;;; {

$LN1059:
        push      esi                                           ;1693.1
$LN1060:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1694.2
$LN1061:

;;; 	add(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1695.6
$LN1062:
        add       edx, 4                                        ;1694.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1694.2
$LN1063:
        call      ?add@@YAXE@Z                                  ;1695.2
                                ; LOE ebx ebp esi edi
$B138$2:                        ; Preds $B138$1
$LN1064:

;;; }

        pop       ecx                                           ;1696.1
        ret                                                     ;1696.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_c@@YAXXZ ENDP
.LN?add_c@@YAXXZ:
;?add_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_d@@YAXXZ
; -- Begin  ?add_d@@YAXXZ
; mark_begin;
       ALIGN     4

?add_d@@YAXXZ	PROC NEAR PRIVATE
$B139$1:                        ; Preds $B139$0

;;; {

$LN1065:
        push      esi                                           ;1698.1
$LN1066:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1699.2
$LN1067:

;;; 	add(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1700.6
$LN1068:
        add       edx, 4                                        ;1699.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1699.2
$LN1069:
        call      ?add@@YAXE@Z                                  ;1700.2
                                ; LOE ebx ebp esi edi
$B139$2:                        ; Preds $B139$1
$LN1070:

;;; }

        pop       ecx                                           ;1701.1
        ret                                                     ;1701.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_d@@YAXXZ ENDP
.LN?add_d@@YAXXZ:
;?add_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_e@@YAXXZ
; -- Begin  ?add_e@@YAXXZ
; mark_begin;
       ALIGN     4

?add_e@@YAXXZ	PROC NEAR PRIVATE
$B140$1:                        ; Preds $B140$0

;;; {

$LN1071:
        push      esi                                           ;1703.1
$LN1072:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1704.2
$LN1073:

;;; 	add(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1705.6
$LN1074:
        add       edx, 4                                        ;1704.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1704.2
$LN1075:
        call      ?add@@YAXE@Z                                  ;1705.2
                                ; LOE ebx ebp esi edi
$B140$2:                        ; Preds $B140$1
$LN1076:

;;; }

        pop       ecx                                           ;1706.1
        ret                                                     ;1706.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_e@@YAXXZ ENDP
.LN?add_e@@YAXXZ:
;?add_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_h@@YAXXZ
; -- Begin  ?add_h@@YAXXZ
; mark_begin;
       ALIGN     4

?add_h@@YAXXZ	PROC NEAR PRIVATE
$B141$1:                        ; Preds $B141$0

;;; {

$LN1077:
        push      esi                                           ;1708.1
$LN1078:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1709.2
$LN1079:

;;; 	add(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1710.6
$LN1080:
        add       edx, 4                                        ;1709.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1709.2
$LN1081:
        call      ?add@@YAXE@Z                                  ;1710.2
                                ; LOE ebx ebp esi edi
$B141$2:                        ; Preds $B141$1
$LN1082:

;;; }

        pop       ecx                                           ;1711.1
        ret                                                     ;1711.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_h@@YAXXZ ENDP
.LN?add_h@@YAXXZ:
;?add_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_l@@YAXXZ
; -- Begin  ?add_l@@YAXXZ
; mark_begin;
       ALIGN     4

?add_l@@YAXXZ	PROC NEAR PRIVATE
$B142$1:                        ; Preds $B142$0

;;; {

$LN1083:
        push      esi                                           ;1713.1
$LN1084:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1714.2
$LN1085:

;;; 	add(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1715.6
$LN1086:
        add       edx, 4                                        ;1714.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1714.2
$LN1087:
        call      ?add@@YAXE@Z                                  ;1715.2
                                ; LOE ebx ebp esi edi
$B142$2:                        ; Preds $B142$1
$LN1088:

;;; }

        pop       ecx                                           ;1716.1
        ret                                                     ;1716.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_l@@YAXXZ ENDP
.LN?add_l@@YAXXZ:
;?add_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_hl@@YAXXZ
; -- Begin  ?add_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?add_hl@@YAXXZ	PROC NEAR PRIVATE
$B143$1:                        ; Preds $B143$0

;;; {

$LN1089:
        push      esi                                           ;1718.1
$LN1090:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1719.2
$LN1091:

;;; 	add(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1720.20
$LN1092:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1720.15
$LN1093:
        add       eax, 7                                        ;1719.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1719.2
$LN1094:
        push      edx                                           ;1720.20
$LN1095:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1720.15
                                ; LOE eax ebx ebp esi edi
$B143$2:                        ; Preds $B143$1
$LN1096:
        call      ?add@@YAXE@Z                                  ;1720.2
                                ; LOE ebx ebp esi edi
$B143$3:                        ; Preds $B143$2
$LN1097:

;;; }

        pop       ecx                                           ;1721.1
        ret                                                     ;1721.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_hl@@YAXXZ ENDP
.LN?add_hl@@YAXXZ:
;?add_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_a@@YAXXZ
; -- Begin  ?add_a@@YAXXZ
; mark_begin;
       ALIGN     4

?add_a@@YAXXZ	PROC NEAR PRIVATE
$B144$1:                        ; Preds $B144$0

;;; {

$LN1098:
        push      esi                                           ;1723.1
$LN1099:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1724.2
$LN1100:

;;; 	add(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1725.6
$LN1101:
        add       edx, 4                                        ;1724.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1724.2
$LN1102:
        call      ?add@@YAXE@Z                                  ;1725.2
                                ; LOE ebx ebp esi edi
$B144$2:                        ; Preds $B144$1
$LN1103:

;;; } 

        pop       ecx                                           ;1726.1
        ret                                                     ;1726.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_a@@YAXXZ ENDP
.LN?add_a@@YAXXZ:
;?add_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_b@@YAXXZ
; -- Begin  ?adc_b@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_b@@YAXXZ	PROC NEAR PRIVATE
$B145$1:                        ; Preds $B145$0

;;; {

$LN1104:
        push      esi                                           ;1728.1
$LN1105:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1729.2
$LN1106:

;;; 	adc(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1730.6
$LN1107:
        add       edx, 4                                        ;1729.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1729.2
$LN1108:
        call      ?adc@@YAXE@Z                                  ;1730.2
                                ; LOE ebx ebp esi edi
$B145$2:                        ; Preds $B145$1
$LN1109:

;;; }

        pop       ecx                                           ;1731.1
        ret                                                     ;1731.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_b@@YAXXZ ENDP
.LN?adc_b@@YAXXZ:
;?adc_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc@@YAXE@Z
; -- Begin  ?adc@@YAXE@Z
; mark_begin;
       ALIGN     4

?adc@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B146$1:                        ; Preds $B146$0

;;; {

$LN1110:
        push      edi                                           ;247.1
        push      esi                                           ;247.1
$LN1111:

;;; 	unsigned int c;
;;; 	unsigned char d;
;;; 
;;; 	d = (unsigned char)!!(regs.b.f & FLAGS_CF);

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;251.24
$LN1112:

;;; 	c = regs.b.a + b + d;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;252.6
$LN1113:
        and       edx, 1                                        ;251.35
$LN1114:
        movzx     esi, al                                       ;252.17
        lea       eax, DWORD PTR [ecx+esi]                      ;252.17
$LN1115:
        add       eax, edx                                      ;252.21
$LN1116:

;;; 
;;; 	regs.b.f = (unsigned char)(c&(FLAGS_SF|FLAGS_XF|FLAGS_YF));

        mov       edi, eax                                      ;254.31
        and       edi, 168                                      ;254.31
$LN1117:

;;; 	if (c&0x100)

        test      eax, 256                                      ;255.8
$LN1118:
        je        $B146$3       ; Prob 50%                      ;255.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B146$2:                        ; Preds $B146$1
$LN1119:

;;; 		regs.b.f |= FLAGS_CF;

        or        edi, 1                                        ;256.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B146$3:                        ; Preds $B146$2 $B146$1
$LN1120:

;;; //	if (~(regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
;;; //	if( (val^oldval^0x80) & (val^newval) & 0x80 )
;;; //	if( (c^regs.b.a^0x80) & (c^b) & 0x80 )
;;; 
;;; 	if (c <-128 || c > 127)
;;; 		regs.b.f |= FLAGS_PF;

        or        edi, -252                                     ;262.3
$LN1121:

;;; 	regs.b.f |= ((regs.b.a & 0xf) + (b & 0xf) + d) & FLAGS_HF;

        and       ecx, 15                                       ;263.27
$LN1122:
        and       esi, 15                                       ;263.39
        add       ecx, esi                                      ;263.39
$LN1123:
        add       ecx, edx                                      ;263.46
$LN1124:
        and       ecx, 16                                       ;263.51
$LN1125:
        or        edi, ecx                                      ;263.2
        mov       edx, edi                                      ;263.2
        and       edx, 255                                      ;263.2
$LN1126:

;;; 
;;; 	regs.b.a = (unsigned char)c;

        movzx     eax, al                                       ;265.28
$LN1127:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;265.2
$LN1128:

;;; 
;;; 	if (!regs.b.a)

        test      eax, eax                                      ;267.2
        jne       $B146$5       ; Prob 50%                      ;267.2
                                ; LOE edx ebx ebp
$B146$4:                        ; Preds $B146$3
$LN1129:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, -192                                     ;268.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;268.3
        pop       esi                                           ;268.3
        pop       edi                                           ;268.3
        ret                                                     ;268.3
                                ; LOE ebx ebp
$B146$5:                        ; Preds $B146$3
$LN1130:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;254.2
                                ; LOE ebx ebp
$B146$6:                        ; Preds $B146$5

;;; }

$LN1131:
        pop       esi                                           ;269.1
        pop       edi                                           ;269.1
        ret                                                     ;269.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc@@YAXE@Z ENDP
.LN?adc@@YAXE@Z:
;?adc@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_c@@YAXXZ
; -- Begin  ?adc_c@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_c@@YAXXZ	PROC NEAR PRIVATE
$B147$1:                        ; Preds $B147$0

;;; {

$LN1132:
        push      esi                                           ;1733.1
$LN1133:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1734.2
$LN1134:

;;; 	adc(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1735.6
$LN1135:
        add       edx, 4                                        ;1734.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1734.2
$LN1136:
        call      ?adc@@YAXE@Z                                  ;1735.2
                                ; LOE ebx ebp esi edi
$B147$2:                        ; Preds $B147$1
$LN1137:

;;; }

        pop       ecx                                           ;1736.1
        ret                                                     ;1736.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_c@@YAXXZ ENDP
.LN?adc_c@@YAXXZ:
;?adc_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_d@@YAXXZ
; -- Begin  ?adc_d@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_d@@YAXXZ	PROC NEAR PRIVATE
$B148$1:                        ; Preds $B148$0

;;; {

$LN1138:
        push      esi                                           ;1738.1
$LN1139:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1739.2
$LN1140:

;;; 	adc(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1740.6
$LN1141:
        add       edx, 4                                        ;1739.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1739.2
$LN1142:
        call      ?adc@@YAXE@Z                                  ;1740.2
                                ; LOE ebx ebp esi edi
$B148$2:                        ; Preds $B148$1
$LN1143:

;;; }

        pop       ecx                                           ;1741.1
        ret                                                     ;1741.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_d@@YAXXZ ENDP
.LN?adc_d@@YAXXZ:
;?adc_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_e@@YAXXZ
; -- Begin  ?adc_e@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_e@@YAXXZ	PROC NEAR PRIVATE
$B149$1:                        ; Preds $B149$0

;;; {

$LN1144:
        push      esi                                           ;1743.1
$LN1145:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1744.2
$LN1146:

;;; 	adc(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1745.6
$LN1147:
        add       edx, 4                                        ;1744.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1744.2
$LN1148:
        call      ?adc@@YAXE@Z                                  ;1745.2
                                ; LOE ebx ebp esi edi
$B149$2:                        ; Preds $B149$1
$LN1149:

;;; }

        pop       ecx                                           ;1746.1
        ret                                                     ;1746.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_e@@YAXXZ ENDP
.LN?adc_e@@YAXXZ:
;?adc_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_h@@YAXXZ
; -- Begin  ?adc_h@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_h@@YAXXZ	PROC NEAR PRIVATE
$B150$1:                        ; Preds $B150$0

;;; {

$LN1150:
        push      esi                                           ;1748.1
$LN1151:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1749.2
$LN1152:

;;; 	adc(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1750.6
$LN1153:
        add       edx, 4                                        ;1749.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1749.2
$LN1154:
        call      ?adc@@YAXE@Z                                  ;1750.2
                                ; LOE ebx ebp esi edi
$B150$2:                        ; Preds $B150$1
$LN1155:

;;; }

        pop       ecx                                           ;1751.1
        ret                                                     ;1751.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_h@@YAXXZ ENDP
.LN?adc_h@@YAXXZ:
;?adc_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_l@@YAXXZ
; -- Begin  ?adc_l@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_l@@YAXXZ	PROC NEAR PRIVATE
$B151$1:                        ; Preds $B151$0

;;; {

$LN1156:
        push      esi                                           ;1753.1
$LN1157:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1754.2
$LN1158:

;;; 	adc(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1755.6
$LN1159:
        add       edx, 4                                        ;1754.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1754.2
$LN1160:
        call      ?adc@@YAXE@Z                                  ;1755.2
                                ; LOE ebx ebp esi edi
$B151$2:                        ; Preds $B151$1
$LN1161:

;;; }

        pop       ecx                                           ;1756.1
        ret                                                     ;1756.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_l@@YAXXZ ENDP
.LN?adc_l@@YAXXZ:
;?adc_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_hl@@YAXXZ
; -- Begin  ?adc_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_hl@@YAXXZ	PROC NEAR PRIVATE
$B152$1:                        ; Preds $B152$0

;;; {

$LN1162:
        push      esi                                           ;1758.1
$LN1163:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1759.2
$LN1164:

;;; 	adc(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1760.20
$LN1165:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1760.15
$LN1166:
        add       eax, 7                                        ;1759.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1759.2
$LN1167:
        push      edx                                           ;1760.20
$LN1168:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1760.15
                                ; LOE eax ebx ebp esi edi
$B152$2:                        ; Preds $B152$1
$LN1169:
        call      ?adc@@YAXE@Z                                  ;1760.2
                                ; LOE ebx ebp esi edi
$B152$3:                        ; Preds $B152$2
$LN1170:

;;; }

        pop       ecx                                           ;1761.1
        ret                                                     ;1761.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_hl@@YAXXZ ENDP
.LN?adc_hl@@YAXXZ:
;?adc_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_a@@YAXXZ
; -- Begin  ?adc_a@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_a@@YAXXZ	PROC NEAR PRIVATE
$B153$1:                        ; Preds $B153$0

;;; {

$LN1171:
        push      esi                                           ;1763.1
$LN1172:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1764.2
$LN1173:

;;; 	adc(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1765.6
$LN1174:
        add       edx, 4                                        ;1764.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1764.2
$LN1175:
        call      ?adc@@YAXE@Z                                  ;1765.2
                                ; LOE ebx ebp esi edi
$B153$2:                        ; Preds $B153$1
$LN1176:

;;; } 

        pop       ecx                                           ;1766.1
        ret                                                     ;1766.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_a@@YAXXZ ENDP
.LN?adc_a@@YAXXZ:
;?adc_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_b@@YAXXZ
; -- Begin  ?sub_b@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_b@@YAXXZ	PROC NEAR PRIVATE
$B154$1:                        ; Preds $B154$0

;;; {

$LN1177:
        push      esi                                           ;1768.1
$LN1178:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1769.2
$LN1179:

;;; 	sub(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1770.6
$LN1180:
        add       edx, 4                                        ;1769.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1769.2
$LN1181:
        call      ?sub@@YAXE@Z                                  ;1770.2
                                ; LOE ebx ebp esi edi
$B154$2:                        ; Preds $B154$1
$LN1182:

;;; }

        pop       ecx                                           ;1771.1
        ret                                                     ;1771.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_b@@YAXXZ ENDP
.LN?sub_b@@YAXXZ:
;?sub_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_c@@YAXXZ
; -- Begin  ?sub_c@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_c@@YAXXZ	PROC NEAR PRIVATE
$B155$1:                        ; Preds $B155$0

;;; {

$LN1183:
        push      esi                                           ;1773.1
$LN1184:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1774.2
$LN1185:

;;; 	sub(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1775.6
$LN1186:
        add       edx, 4                                        ;1774.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1774.2
$LN1187:
        call      ?sub@@YAXE@Z                                  ;1775.2
                                ; LOE ebx ebp esi edi
$B155$2:                        ; Preds $B155$1
$LN1188:

;;; }

        pop       ecx                                           ;1776.1
        ret                                                     ;1776.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_c@@YAXXZ ENDP
.LN?sub_c@@YAXXZ:
;?sub_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_d@@YAXXZ
; -- Begin  ?sub_d@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_d@@YAXXZ	PROC NEAR PRIVATE
$B156$1:                        ; Preds $B156$0

;;; {

$LN1189:
        push      esi                                           ;1778.1
$LN1190:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1779.2
$LN1191:

;;; 	sub(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1780.6
$LN1192:
        add       edx, 4                                        ;1779.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1779.2
$LN1193:
        call      ?sub@@YAXE@Z                                  ;1780.2
                                ; LOE ebx ebp esi edi
$B156$2:                        ; Preds $B156$1
$LN1194:

;;; }

        pop       ecx                                           ;1781.1
        ret                                                     ;1781.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_d@@YAXXZ ENDP
.LN?sub_d@@YAXXZ:
;?sub_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_e@@YAXXZ
; -- Begin  ?sub_e@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_e@@YAXXZ	PROC NEAR PRIVATE
$B157$1:                        ; Preds $B157$0

;;; {

$LN1195:
        push      esi                                           ;1783.1
$LN1196:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1784.2
$LN1197:

;;; 	sub(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1785.6
$LN1198:
        add       edx, 4                                        ;1784.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1784.2
$LN1199:
        call      ?sub@@YAXE@Z                                  ;1785.2
                                ; LOE ebx ebp esi edi
$B157$2:                        ; Preds $B157$1
$LN1200:

;;; }

        pop       ecx                                           ;1786.1
        ret                                                     ;1786.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_e@@YAXXZ ENDP
.LN?sub_e@@YAXXZ:
;?sub_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_h@@YAXXZ
; -- Begin  ?sub_h@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_h@@YAXXZ	PROC NEAR PRIVATE
$B158$1:                        ; Preds $B158$0

;;; {

$LN1201:
        push      esi                                           ;1788.1
$LN1202:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1789.2
$LN1203:

;;; 	sub(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1790.6
$LN1204:
        add       edx, 4                                        ;1789.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1789.2
$LN1205:
        call      ?sub@@YAXE@Z                                  ;1790.2
                                ; LOE ebx ebp esi edi
$B158$2:                        ; Preds $B158$1
$LN1206:

;;; }

        pop       ecx                                           ;1791.1
        ret                                                     ;1791.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_h@@YAXXZ ENDP
.LN?sub_h@@YAXXZ:
;?sub_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_l@@YAXXZ
; -- Begin  ?sub_l@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_l@@YAXXZ	PROC NEAR PRIVATE
$B159$1:                        ; Preds $B159$0

;;; {

$LN1207:
        push      esi                                           ;1793.1
$LN1208:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1794.2
$LN1209:

;;; 	sub(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1795.6
$LN1210:
        add       edx, 4                                        ;1794.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1794.2
$LN1211:
        call      ?sub@@YAXE@Z                                  ;1795.2
                                ; LOE ebx ebp esi edi
$B159$2:                        ; Preds $B159$1
$LN1212:

;;; }

        pop       ecx                                           ;1796.1
        ret                                                     ;1796.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_l@@YAXXZ ENDP
.LN?sub_l@@YAXXZ:
;?sub_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_hl@@YAXXZ
; -- Begin  ?sub_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_hl@@YAXXZ	PROC NEAR PRIVATE
$B160$1:                        ; Preds $B160$0

;;; {

$LN1213:
        push      esi                                           ;1798.1
$LN1214:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1799.2
$LN1215:

;;; 	sub(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1800.20
$LN1216:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1800.15
$LN1217:
        add       eax, 7                                        ;1799.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1799.2
$LN1218:
        push      edx                                           ;1800.20
$LN1219:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1800.15
                                ; LOE eax ebx ebp esi edi
$B160$2:                        ; Preds $B160$1
$LN1220:
        call      ?sub@@YAXE@Z                                  ;1800.2
                                ; LOE ebx ebp esi edi
$B160$3:                        ; Preds $B160$2
$LN1221:

;;; }

        pop       ecx                                           ;1801.1
        ret                                                     ;1801.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_hl@@YAXXZ ENDP
.LN?sub_hl@@YAXXZ:
;?sub_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_a@@YAXXZ
; -- Begin  ?sub_a@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_a@@YAXXZ	PROC NEAR PRIVATE
$B161$1:                        ; Preds $B161$0

;;; {

$LN1222:
        push      esi                                           ;1803.1
$LN1223:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1804.2
$LN1224:

;;; 	sub(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1805.6
$LN1225:
        add       edx, 4                                        ;1804.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1804.2
$LN1226:
        call      ?sub@@YAXE@Z                                  ;1805.2
                                ; LOE ebx ebp esi edi
$B161$2:                        ; Preds $B161$1
$LN1227:

;;; } 

        pop       ecx                                           ;1806.1
        ret                                                     ;1806.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_a@@YAXXZ ENDP
.LN?sub_a@@YAXXZ:
;?sub_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_b@@YAXXZ
; -- Begin  ?sbc_b@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_b@@YAXXZ	PROC NEAR PRIVATE
$B162$1:                        ; Preds $B162$0

;;; {

$LN1228:
        push      esi                                           ;1809.1
$LN1229:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1810.2
$LN1230:

;;; 	sbc(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1811.6
$LN1231:
        add       edx, 4                                        ;1810.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1810.2
$LN1232:
        call      ?sbc@@YAXE@Z                                  ;1811.2
                                ; LOE ebx ebp esi edi
$B162$2:                        ; Preds $B162$1
$LN1233:

;;; }

        pop       ecx                                           ;1812.1
        ret                                                     ;1812.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_b@@YAXXZ ENDP
.LN?sbc_b@@YAXXZ:
;?sbc_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc@@YAXE@Z
; -- Begin  ?sbc@@YAXE@Z
; mark_begin;
       ALIGN     4

?sbc@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B163$1:                        ; Preds $B163$0

;;; {

$LN1234:
        push      edi                                           ;296.1
        push      esi                                           ;296.1
$LN1235:

;;; 	unsigned int c;
;;; 	unsigned char d;
;;; 
;;; 	d = (unsigned char)!!(regs.b.f & FLAGS_CF);

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;300.24
$LN1236:

;;; 	c = regs.b.a - b - d;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;301.6
$LN1237:
        and       edx, 1                                        ;300.35
$LN1238:
        movzx     esi, al                                       ;301.17
        mov       eax, ecx                                      ;301.17
        sub       eax, esi                                      ;301.17
$LN1239:
        sub       eax, edx                                      ;301.21
$LN1240:

;;; 
;;; 	regs.b.f = (unsigned char)((c&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_NF);

        mov       edi, eax                                      ;303.32
        and       edi, 168                                      ;303.32
$LN1241:
        or        edi, 2                                        ;303.62
$LN1242:

;;; 	if (c&0x100)

        test      eax, 256                                      ;304.8
$LN1243:
        je        $B163$3       ; Prob 50%                      ;304.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B163$2:                        ; Preds $B163$1
$LN1244:

;;; 		regs.b.f |= FLAGS_CF;

        or        edi, 1                                        ;305.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B163$3:                        ; Preds $B163$2 $B163$1
$LN1245:

;;; //	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
;;; //	if( (val^oldval) & (oldval^newval) & 0x80 )
;;; //	if( (c^regs.b.a) & (regs.b.a^b) & 0x80 )
;;; 	if (c <-128 || c > 127)
;;; 		regs.b.f |= FLAGS_PF;

        or        edi, -252                                     ;310.3
$LN1246:

;;; 	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf) - d) & FLAGS_HF;

        and       ecx, 15                                       ;311.27
$LN1247:
        and       esi, 15                                       ;311.39
        sub       ecx, esi                                      ;311.39
$LN1248:
        sub       ecx, edx                                      ;311.46
$LN1249:
        and       ecx, 16                                       ;311.51
$LN1250:
        or        edi, ecx                                      ;311.2
        mov       edx, edi                                      ;311.2
        and       edx, 255                                      ;311.2
$LN1251:

;;; 	
;;; 	regs.b.a = (unsigned char)c;

        movzx     eax, al                                       ;313.28
$LN1252:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;313.2
$LN1253:

;;; 
;;; 	if (!regs.b.a)

        test      eax, eax                                      ;315.2
        jne       $B163$5       ; Prob 50%                      ;315.2
                                ; LOE edx ebx ebp
$B163$4:                        ; Preds $B163$3
$LN1254:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, -192                                     ;316.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;316.3
        pop       esi                                           ;316.3
        pop       edi                                           ;316.3
        ret                                                     ;316.3
                                ; LOE ebx ebp
$B163$5:                        ; Preds $B163$3
$LN1255:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;303.2
                                ; LOE ebx ebp
$B163$6:                        ; Preds $B163$5

;;; }

$LN1256:
        pop       esi                                           ;317.1
        pop       edi                                           ;317.1
        ret                                                     ;317.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc@@YAXE@Z ENDP
.LN?sbc@@YAXE@Z:
;?sbc@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_c@@YAXXZ
; -- Begin  ?sbc_c@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_c@@YAXXZ	PROC NEAR PRIVATE
$B164$1:                        ; Preds $B164$0

;;; {

$LN1257:
        push      esi                                           ;1814.1
$LN1258:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1815.2
$LN1259:

;;; 	sbc(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1816.6
$LN1260:
        add       edx, 4                                        ;1815.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1815.2
$LN1261:
        call      ?sbc@@YAXE@Z                                  ;1816.2
                                ; LOE ebx ebp esi edi
$B164$2:                        ; Preds $B164$1
$LN1262:

;;; }

        pop       ecx                                           ;1817.1
        ret                                                     ;1817.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_c@@YAXXZ ENDP
.LN?sbc_c@@YAXXZ:
;?sbc_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_d@@YAXXZ
; -- Begin  ?sbc_d@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_d@@YAXXZ	PROC NEAR PRIVATE
$B165$1:                        ; Preds $B165$0

;;; {

$LN1263:
        push      esi                                           ;1819.1
$LN1264:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1820.2
$LN1265:

;;; 	sbc(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1821.6
$LN1266:
        add       edx, 4                                        ;1820.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1820.2
$LN1267:
        call      ?sbc@@YAXE@Z                                  ;1821.2
                                ; LOE ebx ebp esi edi
$B165$2:                        ; Preds $B165$1
$LN1268:

;;; }

        pop       ecx                                           ;1822.1
        ret                                                     ;1822.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_d@@YAXXZ ENDP
.LN?sbc_d@@YAXXZ:
;?sbc_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_e@@YAXXZ
; -- Begin  ?sbc_e@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_e@@YAXXZ	PROC NEAR PRIVATE
$B166$1:                        ; Preds $B166$0

;;; {

$LN1269:
        push      esi                                           ;1824.1
$LN1270:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1825.2
$LN1271:

;;; 	sbc(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1826.6
$LN1272:
        add       edx, 4                                        ;1825.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1825.2
$LN1273:
        call      ?sbc@@YAXE@Z                                  ;1826.2
                                ; LOE ebx ebp esi edi
$B166$2:                        ; Preds $B166$1
$LN1274:

;;; }

        pop       ecx                                           ;1827.1
        ret                                                     ;1827.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_e@@YAXXZ ENDP
.LN?sbc_e@@YAXXZ:
;?sbc_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_h@@YAXXZ
; -- Begin  ?sbc_h@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_h@@YAXXZ	PROC NEAR PRIVATE
$B167$1:                        ; Preds $B167$0

;;; {

$LN1275:
        push      esi                                           ;1829.1
$LN1276:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1830.2
$LN1277:

;;; 	sbc(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1831.6
$LN1278:
        add       edx, 4                                        ;1830.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1830.2
$LN1279:
        call      ?sbc@@YAXE@Z                                  ;1831.2
                                ; LOE ebx ebp esi edi
$B167$2:                        ; Preds $B167$1
$LN1280:

;;; }

        pop       ecx                                           ;1832.1
        ret                                                     ;1832.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_h@@YAXXZ ENDP
.LN?sbc_h@@YAXXZ:
;?sbc_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_l@@YAXXZ
; -- Begin  ?sbc_l@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_l@@YAXXZ	PROC NEAR PRIVATE
$B168$1:                        ; Preds $B168$0

;;; {

$LN1281:
        push      esi                                           ;1834.1
$LN1282:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1835.2
$LN1283:

;;; 	sbc(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1836.6
$LN1284:
        add       edx, 4                                        ;1835.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1835.2
$LN1285:
        call      ?sbc@@YAXE@Z                                  ;1836.2
                                ; LOE ebx ebp esi edi
$B168$2:                        ; Preds $B168$1
$LN1286:

;;; }

        pop       ecx                                           ;1837.1
        ret                                                     ;1837.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_l@@YAXXZ ENDP
.LN?sbc_l@@YAXXZ:
;?sbc_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_hl@@YAXXZ
; -- Begin  ?sbc_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_hl@@YAXXZ	PROC NEAR PRIVATE
$B169$1:                        ; Preds $B169$0

;;; {

$LN1287:
        push      esi                                           ;1839.1
$LN1288:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1840.2
$LN1289:

;;; 	sbc(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1841.20
$LN1290:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1841.15
$LN1291:
        add       eax, 7                                        ;1840.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1840.2
$LN1292:
        push      edx                                           ;1841.20
$LN1293:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1841.15
                                ; LOE eax ebx ebp esi edi
$B169$2:                        ; Preds $B169$1
$LN1294:
        call      ?sbc@@YAXE@Z                                  ;1841.2
                                ; LOE ebx ebp esi edi
$B169$3:                        ; Preds $B169$2
$LN1295:

;;; }

        pop       ecx                                           ;1842.1
        ret                                                     ;1842.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_hl@@YAXXZ ENDP
.LN?sbc_hl@@YAXXZ:
;?sbc_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_a@@YAXXZ
; -- Begin  ?sbc_a@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_a@@YAXXZ	PROC NEAR PRIVATE
$B170$1:                        ; Preds $B170$0

;;; {

$LN1296:
        push      esi                                           ;1844.1
$LN1297:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1845.2
$LN1298:

;;; 	sbc(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1846.6
$LN1299:
        add       edx, 4                                        ;1845.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1845.2
$LN1300:
        call      ?sbc@@YAXE@Z                                  ;1846.2
                                ; LOE ebx ebp esi edi
$B170$2:                        ; Preds $B170$1
$LN1301:

;;; } 

        pop       ecx                                           ;1847.1
        ret                                                     ;1847.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_a@@YAXXZ ENDP
.LN?sbc_a@@YAXXZ:
;?sbc_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_b@@YAXXZ
; -- Begin  ?and_b@@YAXXZ
; mark_begin;
       ALIGN     4

?and_b@@YAXXZ	PROC NEAR PRIVATE
$B171$1:                        ; Preds $B171$0

;;; {

$LN1302:
        push      esi                                           ;1849.1
$LN1303:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1850.2
$LN1304:

;;; 	and(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1851.6
$LN1305:
        add       edx, 4                                        ;1850.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1850.2
$LN1306:
        call      ?and@@YAXE@Z                                  ;1851.2
                                ; LOE ebx ebp esi edi
$B171$2:                        ; Preds $B171$1
$LN1307:

;;; }

        pop       ecx                                           ;1852.1
        ret                                                     ;1852.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_b@@YAXXZ ENDP
.LN?and_b@@YAXXZ:
;?and_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and@@YAXE@Z
; -- Begin  ?and@@YAXE@Z
; mark_begin;
       ALIGN     4

?and@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B172$1:                        ; Preds $B172$0

;;; {

$LN1308:
$LN1309:

;;; 	regs.b.a &= b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;368.2
        and       edx, eax                                      ;368.2
        movzx     edx, dl                                       ;368.2
$LN1310:

;;; 	regs.b.f = (unsigned char)((regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF))|FLAGS_HF);
;;; 	regs.b.f |= parity[regs.b.a];

        movzx     ecx, BYTE PTR ?parity@@4QBEB[edx]             ;370.14
$LN1311:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;368.2
$LN1312:
        mov       eax, edx                                      ;369.39
        and       eax, -88                                      ;369.39
$LN1313:
        or        eax, -240                                     ;369.69
$LN1314:
        or        eax, ecx                                      ;370.2
        movzx     eax, al                                       ;370.2
$LN1315:

;;; 	if (!regs.b.a)

        test      edx, edx                                      ;371.2
        jne       $B172$3       ; Prob 50%                      ;371.2
                                ; LOE eax ebx ebp esi edi
$B172$2:                        ; Preds $B172$1
$LN1316:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, -192                                     ;372.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;372.3
        ret                                                     ;372.3
                                ; LOE ebx ebp esi edi
$B172$3:                        ; Preds $B172$1
$LN1317:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;369.2
                                ; LOE ebx ebp esi edi
$B172$4:                        ; Preds $B172$3

;;; }

$LN1318:
        ret                                                     ;373.1
        ALIGN     4
                                ; LOE
; mark_end;
?and@@YAXE@Z ENDP
.LN?and@@YAXE@Z:
;?and@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_c@@YAXXZ
; -- Begin  ?and_c@@YAXXZ
; mark_begin;
       ALIGN     4

?and_c@@YAXXZ	PROC NEAR PRIVATE
$B173$1:                        ; Preds $B173$0

;;; {

$LN1319:
        push      esi                                           ;1854.1
$LN1320:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1855.2
$LN1321:

;;; 	and(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1856.6
$LN1322:
        add       edx, 4                                        ;1855.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1855.2
$LN1323:
        call      ?and@@YAXE@Z                                  ;1856.2
                                ; LOE ebx ebp esi edi
$B173$2:                        ; Preds $B173$1
$LN1324:

;;; }

        pop       ecx                                           ;1857.1
        ret                                                     ;1857.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_c@@YAXXZ ENDP
.LN?and_c@@YAXXZ:
;?and_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_d@@YAXXZ
; -- Begin  ?and_d@@YAXXZ
; mark_begin;
       ALIGN     4

?and_d@@YAXXZ	PROC NEAR PRIVATE
$B174$1:                        ; Preds $B174$0

;;; {

$LN1325:
        push      esi                                           ;1859.1
$LN1326:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1860.2
$LN1327:

;;; 	and(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1861.6
$LN1328:
        add       edx, 4                                        ;1860.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1860.2
$LN1329:
        call      ?and@@YAXE@Z                                  ;1861.2
                                ; LOE ebx ebp esi edi
$B174$2:                        ; Preds $B174$1
$LN1330:

;;; }

        pop       ecx                                           ;1862.1
        ret                                                     ;1862.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_d@@YAXXZ ENDP
.LN?and_d@@YAXXZ:
;?and_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_e@@YAXXZ
; -- Begin  ?and_e@@YAXXZ
; mark_begin;
       ALIGN     4

?and_e@@YAXXZ	PROC NEAR PRIVATE
$B175$1:                        ; Preds $B175$0

;;; {

$LN1331:
        push      esi                                           ;1864.1
$LN1332:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1865.2
$LN1333:

;;; 	and(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1866.6
$LN1334:
        add       edx, 4                                        ;1865.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1865.2
$LN1335:
        call      ?and@@YAXE@Z                                  ;1866.2
                                ; LOE ebx ebp esi edi
$B175$2:                        ; Preds $B175$1
$LN1336:

;;; }

        pop       ecx                                           ;1867.1
        ret                                                     ;1867.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_e@@YAXXZ ENDP
.LN?and_e@@YAXXZ:
;?and_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_h@@YAXXZ
; -- Begin  ?and_h@@YAXXZ
; mark_begin;
       ALIGN     4

?and_h@@YAXXZ	PROC NEAR PRIVATE
$B176$1:                        ; Preds $B176$0

;;; {

$LN1337:
        push      esi                                           ;1869.1
$LN1338:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1870.2
$LN1339:

;;; 	and(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1871.6
$LN1340:
        add       edx, 4                                        ;1870.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1870.2
$LN1341:
        call      ?and@@YAXE@Z                                  ;1871.2
                                ; LOE ebx ebp esi edi
$B176$2:                        ; Preds $B176$1
$LN1342:

;;; }

        pop       ecx                                           ;1872.1
        ret                                                     ;1872.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_h@@YAXXZ ENDP
.LN?and_h@@YAXXZ:
;?and_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_l@@YAXXZ
; -- Begin  ?and_l@@YAXXZ
; mark_begin;
       ALIGN     4

?and_l@@YAXXZ	PROC NEAR PRIVATE
$B177$1:                        ; Preds $B177$0

;;; {

$LN1343:
        push      esi                                           ;1874.1
$LN1344:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1875.2
$LN1345:

;;; 	and(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1876.6
$LN1346:
        add       edx, 4                                        ;1875.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1875.2
$LN1347:
        call      ?and@@YAXE@Z                                  ;1876.2
                                ; LOE ebx ebp esi edi
$B177$2:                        ; Preds $B177$1
$LN1348:

;;; }

        pop       ecx                                           ;1877.1
        ret                                                     ;1877.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_l@@YAXXZ ENDP
.LN?and_l@@YAXXZ:
;?and_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_hl@@YAXXZ
; -- Begin  ?and_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?and_hl@@YAXXZ	PROC NEAR PRIVATE
$B178$1:                        ; Preds $B178$0

;;; {

$LN1349:
        push      esi                                           ;1879.1
$LN1350:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1880.2
$LN1351:

;;; 	and(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1881.20
$LN1352:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1881.15
$LN1353:
        add       eax, 7                                        ;1880.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1880.2
$LN1354:
        push      edx                                           ;1881.20
$LN1355:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1881.15
                                ; LOE eax ebx ebp esi edi
$B178$2:                        ; Preds $B178$1
$LN1356:
        call      ?and@@YAXE@Z                                  ;1881.2
                                ; LOE ebx ebp esi edi
$B178$3:                        ; Preds $B178$2
$LN1357:

;;; }

        pop       ecx                                           ;1882.1
        ret                                                     ;1882.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_hl@@YAXXZ ENDP
.LN?and_hl@@YAXXZ:
;?and_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_a@@YAXXZ
; -- Begin  ?and_a@@YAXXZ
; mark_begin;
       ALIGN     4

?and_a@@YAXXZ	PROC NEAR PRIVATE
$B179$1:                        ; Preds $B179$0

;;; {

$LN1358:
        push      esi                                           ;1884.1
$LN1359:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1885.2
$LN1360:

;;; 	and(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1886.6
$LN1361:
        add       edx, 4                                        ;1885.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1885.2
$LN1362:
        call      ?and@@YAXE@Z                                  ;1886.2
                                ; LOE ebx ebp esi edi
$B179$2:                        ; Preds $B179$1
$LN1363:

;;; } 

        pop       ecx                                           ;1887.1
        ret                                                     ;1887.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_a@@YAXXZ ENDP
.LN?and_a@@YAXXZ:
;?and_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_b@@YAXXZ
; -- Begin  ?xor_b@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_b@@YAXXZ	PROC NEAR PRIVATE
$B180$1:                        ; Preds $B180$0

;;; {

$LN1364:
        push      esi                                           ;1889.1
$LN1365:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1890.2
$LN1366:

;;; 	xor(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1891.6
$LN1367:
        add       edx, 4                                        ;1890.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1890.2
$LN1368:
        call      ?xor@@YAXE@Z                                  ;1891.2
                                ; LOE ebx ebp esi edi
$B180$2:                        ; Preds $B180$1
$LN1369:

;;; }

        pop       ecx                                           ;1892.1
        ret                                                     ;1892.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_b@@YAXXZ ENDP
.LN?xor_b@@YAXXZ:
;?xor_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor@@YAXE@Z
; -- Begin  ?xor@@YAXE@Z
; mark_begin;
       ALIGN     4

?xor@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B181$1:                        ; Preds $B181$0

;;; {

$LN1370:
$LN1371:

;;; 	regs.b.a ^= b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;388.2
        xor       edx, eax                                      ;388.2
        movzx     edx, dl                                       ;388.2
$LN1372:

;;; 	regs.b.f = regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
;;; 	regs.b.f |= parity[regs.b.a];

        movzx     ecx, BYTE PTR ?parity@@4QBEB[edx]             ;390.14
$LN1373:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;388.2
$LN1374:
        mov       eax, edx                                      ;389.22
        and       eax, -88                                      ;389.22
$LN1375:
        or        eax, ecx                                      ;390.2
        movzx     eax, al                                       ;390.2
$LN1376:

;;; 	if (!regs.b.a)

        test      edx, edx                                      ;391.2
        jne       $B181$3       ; Prob 50%                      ;391.2
                                ; LOE eax ebx ebp esi edi
$B181$2:                        ; Preds $B181$1
$LN1377:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, -192                                     ;392.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;392.3
        ret                                                     ;392.3
                                ; LOE ebx ebp esi edi
$B181$3:                        ; Preds $B181$1
$LN1378:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;389.2
                                ; LOE ebx ebp esi edi
$B181$4:                        ; Preds $B181$3

;;; }

$LN1379:
        ret                                                     ;393.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor@@YAXE@Z ENDP
.LN?xor@@YAXE@Z:
;?xor@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_c@@YAXXZ
; -- Begin  ?xor_c@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_c@@YAXXZ	PROC NEAR PRIVATE
$B182$1:                        ; Preds $B182$0

;;; {

$LN1380:
        push      esi                                           ;1894.1
$LN1381:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1895.2
$LN1382:

;;; 	xor(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1896.6
$LN1383:
        add       edx, 4                                        ;1895.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1895.2
$LN1384:
        call      ?xor@@YAXE@Z                                  ;1896.2
                                ; LOE ebx ebp esi edi
$B182$2:                        ; Preds $B182$1
$LN1385:

;;; }

        pop       ecx                                           ;1897.1
        ret                                                     ;1897.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_c@@YAXXZ ENDP
.LN?xor_c@@YAXXZ:
;?xor_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_d@@YAXXZ
; -- Begin  ?xor_d@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_d@@YAXXZ	PROC NEAR PRIVATE
$B183$1:                        ; Preds $B183$0

;;; {

$LN1386:
        push      esi                                           ;1899.1
$LN1387:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1900.2
$LN1388:

;;; 	xor(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1901.6
$LN1389:
        add       edx, 4                                        ;1900.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1900.2
$LN1390:
        call      ?xor@@YAXE@Z                                  ;1901.2
                                ; LOE ebx ebp esi edi
$B183$2:                        ; Preds $B183$1
$LN1391:

;;; }

        pop       ecx                                           ;1902.1
        ret                                                     ;1902.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_d@@YAXXZ ENDP
.LN?xor_d@@YAXXZ:
;?xor_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_e@@YAXXZ
; -- Begin  ?xor_e@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_e@@YAXXZ	PROC NEAR PRIVATE
$B184$1:                        ; Preds $B184$0

;;; {

$LN1392:
        push      esi                                           ;1904.1
$LN1393:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1905.2
$LN1394:

;;; 	xor(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1906.6
$LN1395:
        add       edx, 4                                        ;1905.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1905.2
$LN1396:
        call      ?xor@@YAXE@Z                                  ;1906.2
                                ; LOE ebx ebp esi edi
$B184$2:                        ; Preds $B184$1
$LN1397:

;;; }

        pop       ecx                                           ;1907.1
        ret                                                     ;1907.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_e@@YAXXZ ENDP
.LN?xor_e@@YAXXZ:
;?xor_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_h@@YAXXZ
; -- Begin  ?xor_h@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_h@@YAXXZ	PROC NEAR PRIVATE
$B185$1:                        ; Preds $B185$0

;;; {

$LN1398:
        push      esi                                           ;1909.1
$LN1399:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1910.2
$LN1400:

;;; 	xor(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1911.6
$LN1401:
        add       edx, 4                                        ;1910.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1910.2
$LN1402:
        call      ?xor@@YAXE@Z                                  ;1911.2
                                ; LOE ebx ebp esi edi
$B185$2:                        ; Preds $B185$1
$LN1403:

;;; }

        pop       ecx                                           ;1912.1
        ret                                                     ;1912.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_h@@YAXXZ ENDP
.LN?xor_h@@YAXXZ:
;?xor_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_l@@YAXXZ
; -- Begin  ?xor_l@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_l@@YAXXZ	PROC NEAR PRIVATE
$B186$1:                        ; Preds $B186$0

;;; {

$LN1404:
        push      esi                                           ;1914.1
$LN1405:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1915.2
$LN1406:

;;; 	xor(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1916.6
$LN1407:
        add       edx, 4                                        ;1915.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1915.2
$LN1408:
        call      ?xor@@YAXE@Z                                  ;1916.2
                                ; LOE ebx ebp esi edi
$B186$2:                        ; Preds $B186$1
$LN1409:

;;; }

        pop       ecx                                           ;1917.1
        ret                                                     ;1917.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_l@@YAXXZ ENDP
.LN?xor_l@@YAXXZ:
;?xor_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_hl@@YAXXZ
; -- Begin  ?xor_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_hl@@YAXXZ	PROC NEAR PRIVATE
$B187$1:                        ; Preds $B187$0

;;; {

$LN1410:
        push      esi                                           ;1919.1
$LN1411:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1920.2
$LN1412:

;;; 	xor(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1921.20
$LN1413:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1921.15
$LN1414:
        add       eax, 7                                        ;1920.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1920.2
$LN1415:
        push      edx                                           ;1921.20
$LN1416:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1921.15
                                ; LOE eax ebx ebp esi edi
$B187$2:                        ; Preds $B187$1
$LN1417:
        call      ?xor@@YAXE@Z                                  ;1921.2
                                ; LOE ebx ebp esi edi
$B187$3:                        ; Preds $B187$2
$LN1418:

;;; }

        pop       ecx                                           ;1922.1
        ret                                                     ;1922.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_hl@@YAXXZ ENDP
.LN?xor_hl@@YAXXZ:
;?xor_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_a@@YAXXZ
; -- Begin  ?xor_a@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_a@@YAXXZ	PROC NEAR PRIVATE
$B188$1:                        ; Preds $B188$0

;;; {

$LN1419:
        push      esi                                           ;1924.1
$LN1420:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1925.2
$LN1421:

;;; 	xor(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1926.6
$LN1422:
        add       edx, 4                                        ;1925.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1925.2
$LN1423:
        call      ?xor@@YAXE@Z                                  ;1926.2
                                ; LOE ebx ebp esi edi
$B188$2:                        ; Preds $B188$1
$LN1424:

;;; } 

        pop       ecx                                           ;1927.1
        ret                                                     ;1927.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_a@@YAXXZ ENDP
.LN?xor_a@@YAXXZ:
;?xor_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_b@@YAXXZ
; -- Begin  ?or_b@@YAXXZ
; mark_begin;
       ALIGN     4

?or_b@@YAXXZ	PROC NEAR PRIVATE
$B189$1:                        ; Preds $B189$0

;;; {

$LN1425:
        push      esi                                           ;1930.1
$LN1426:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1931.2
$LN1427:

;;; 	or(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1932.5
$LN1428:
        add       edx, 4                                        ;1931.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1931.2
$LN1429:
        call      ?or@@YAXE@Z                                   ;1932.2
                                ; LOE ebx ebp esi edi
$B189$2:                        ; Preds $B189$1
$LN1430:

;;; }

        pop       ecx                                           ;1933.1
        ret                                                     ;1933.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_b@@YAXXZ ENDP
.LN?or_b@@YAXXZ:
;?or_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or@@YAXE@Z
; -- Begin  ?or@@YAXE@Z
; mark_begin;
       ALIGN     4

?or@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B190$1:                        ; Preds $B190$0

;;; {

$LN1431:
$LN1432:

;;; 	regs.b.a |= b;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;378.2
        or        edx, eax                                      ;378.2
        movzx     edx, dl                                       ;378.2
$LN1433:

;;; 	regs.b.f = regs.b.a&(FLAGS_SF|FLAGS_XF|FLAGS_YF);
;;; 	regs.b.f |= parity[regs.b.a];

        movzx     ecx, BYTE PTR ?parity@@4QBEB[edx]             ;380.14
$LN1434:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;378.2
$LN1435:
        mov       eax, edx                                      ;379.22
        and       eax, -88                                      ;379.22
$LN1436:
        or        eax, ecx                                      ;380.2
        movzx     eax, al                                       ;380.2
$LN1437:

;;; 	if (!regs.b.a)

        test      edx, edx                                      ;381.2
        jne       $B190$3       ; Prob 50%                      ;381.2
                                ; LOE eax ebx ebp esi edi
$B190$2:                        ; Preds $B190$1
$LN1438:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, -192                                     ;382.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;382.3
        ret                                                     ;382.3
                                ; LOE ebx ebp esi edi
$B190$3:                        ; Preds $B190$1
$LN1439:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;379.2
                                ; LOE ebx ebp esi edi
$B190$4:                        ; Preds $B190$3

;;; }

$LN1440:
        ret                                                     ;383.1
        ALIGN     4
                                ; LOE
; mark_end;
?or@@YAXE@Z ENDP
.LN?or@@YAXE@Z:
;?or@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_c@@YAXXZ
; -- Begin  ?or_c@@YAXXZ
; mark_begin;
       ALIGN     4

?or_c@@YAXXZ	PROC NEAR PRIVATE
$B191$1:                        ; Preds $B191$0

;;; {

$LN1441:
        push      esi                                           ;1935.1
$LN1442:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1936.2
$LN1443:

;;; 	or(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1937.5
$LN1444:
        add       edx, 4                                        ;1936.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1936.2
$LN1445:
        call      ?or@@YAXE@Z                                   ;1937.2
                                ; LOE ebx ebp esi edi
$B191$2:                        ; Preds $B191$1
$LN1446:

;;; }

        pop       ecx                                           ;1938.1
        ret                                                     ;1938.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_c@@YAXXZ ENDP
.LN?or_c@@YAXXZ:
;?or_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_d@@YAXXZ
; -- Begin  ?or_d@@YAXXZ
; mark_begin;
       ALIGN     4

?or_d@@YAXXZ	PROC NEAR PRIVATE
$B192$1:                        ; Preds $B192$0

;;; {

$LN1447:
        push      esi                                           ;1940.1
$LN1448:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1941.2
$LN1449:

;;; 	or(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1942.5
$LN1450:
        add       edx, 4                                        ;1941.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1941.2
$LN1451:
        call      ?or@@YAXE@Z                                   ;1942.2
                                ; LOE ebx ebp esi edi
$B192$2:                        ; Preds $B192$1
$LN1452:

;;; }

        pop       ecx                                           ;1943.1
        ret                                                     ;1943.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_d@@YAXXZ ENDP
.LN?or_d@@YAXXZ:
;?or_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_e@@YAXXZ
; -- Begin  ?or_e@@YAXXZ
; mark_begin;
       ALIGN     4

?or_e@@YAXXZ	PROC NEAR PRIVATE
$B193$1:                        ; Preds $B193$0

;;; {

$LN1453:
        push      esi                                           ;1945.1
$LN1454:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1946.2
$LN1455:

;;; 	or(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1947.5
$LN1456:
        add       edx, 4                                        ;1946.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1946.2
$LN1457:
        call      ?or@@YAXE@Z                                   ;1947.2
                                ; LOE ebx ebp esi edi
$B193$2:                        ; Preds $B193$1
$LN1458:

;;; }

        pop       ecx                                           ;1948.1
        ret                                                     ;1948.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_e@@YAXXZ ENDP
.LN?or_e@@YAXXZ:
;?or_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_h@@YAXXZ
; -- Begin  ?or_h@@YAXXZ
; mark_begin;
       ALIGN     4

?or_h@@YAXXZ	PROC NEAR PRIVATE
$B194$1:                        ; Preds $B194$0

;;; {

$LN1459:
        push      esi                                           ;1950.1
$LN1460:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1951.2
$LN1461:

;;; 	or(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1952.5
$LN1462:
        add       edx, 4                                        ;1951.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1951.2
$LN1463:
        call      ?or@@YAXE@Z                                   ;1952.2
                                ; LOE ebx ebp esi edi
$B194$2:                        ; Preds $B194$1
$LN1464:

;;; }

        pop       ecx                                           ;1953.1
        ret                                                     ;1953.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_h@@YAXXZ ENDP
.LN?or_h@@YAXXZ:
;?or_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_l@@YAXXZ
; -- Begin  ?or_l@@YAXXZ
; mark_begin;
       ALIGN     4

?or_l@@YAXXZ	PROC NEAR PRIVATE
$B195$1:                        ; Preds $B195$0

;;; {

$LN1465:
        push      esi                                           ;1955.1
$LN1466:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1956.2
$LN1467:

;;; 	or(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1957.5
$LN1468:
        add       edx, 4                                        ;1956.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1956.2
$LN1469:
        call      ?or@@YAXE@Z                                   ;1957.2
                                ; LOE ebx ebp esi edi
$B195$2:                        ; Preds $B195$1
$LN1470:

;;; }

        pop       ecx                                           ;1958.1
        ret                                                     ;1958.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_l@@YAXXZ ENDP
.LN?or_l@@YAXXZ:
;?or_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_hl@@YAXXZ
; -- Begin  ?or_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?or_hl@@YAXXZ	PROC NEAR PRIVATE
$B196$1:                        ; Preds $B196$0

;;; {

$LN1471:
        push      esi                                           ;1960.1
$LN1472:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1961.2
$LN1473:

;;; 	or(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;1962.19
$LN1474:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;1962.14
$LN1475:
        add       eax, 7                                        ;1961.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1961.2
$LN1476:
        push      edx                                           ;1962.19
$LN1477:
        call      ?peek@MACHINE@@QAEEG@Z                        ;1962.14
                                ; LOE eax ebx ebp esi edi
$B196$2:                        ; Preds $B196$1
$LN1478:
        call      ?or@@YAXE@Z                                   ;1962.2
                                ; LOE ebx ebp esi edi
$B196$3:                        ; Preds $B196$2
$LN1479:

;;; }

        pop       ecx                                           ;1963.1
        ret                                                     ;1963.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_hl@@YAXXZ ENDP
.LN?or_hl@@YAXXZ:
;?or_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_a@@YAXXZ
; -- Begin  ?or_a@@YAXXZ
; mark_begin;
       ALIGN     4

?or_a@@YAXXZ	PROC NEAR PRIVATE
$B197$1:                        ; Preds $B197$0

;;; {

$LN1480:
        push      esi                                           ;1965.1
$LN1481:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1966.2
$LN1482:

;;; 	or(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;1967.5
$LN1483:
        add       edx, 4                                        ;1966.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1966.2
$LN1484:
        call      ?or@@YAXE@Z                                   ;1967.2
                                ; LOE ebx ebp esi edi
$B197$2:                        ; Preds $B197$1
$LN1485:

;;; } 

        pop       ecx                                           ;1968.1
        ret                                                     ;1968.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_a@@YAXXZ ENDP
.LN?or_a@@YAXXZ:
;?or_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_b@@YAXXZ
; -- Begin  ?cp_b@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_b@@YAXXZ	PROC NEAR PRIVATE
$B198$1:                        ; Preds $B198$0

;;; {

$LN1486:
        push      esi                                           ;1970.1
$LN1487:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1971.2
$LN1488:

;;; 	cp(regs.b.b);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;1972.5
$LN1489:
        add       edx, 4                                        ;1971.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1971.2
$LN1490:
        call      ?cp@@YAXE@Z                                   ;1972.2
                                ; LOE ebx ebp esi edi
$B198$2:                        ; Preds $B198$1
$LN1491:

;;; }

        pop       ecx                                           ;1973.1
        ret                                                     ;1973.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_b@@YAXXZ ENDP
.LN?cp_b@@YAXXZ:
;?cp_b@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_b@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp@@YAXE@Z
; -- Begin  ?cp@@YAXE@Z
; mark_begin;
       ALIGN     4

?cp@@YAXE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
$B199$1:                        ; Preds $B199$0

;;; {

$LN1492:
        push      edi                                           ;344.1
        push      esi                                           ;344.1
$LN1493:

;;; 	unsigned int c;
;;; 
;;; 	c = regs.b.a - b;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;347.6
$LN1494:
        movzx     eax, al                                       ;347.17
        mov       edx, ecx                                      ;347.17
        sub       edx, eax                                      ;347.17
$LN1495:

;;; 
;;; 	regs.b.f = (unsigned char)((c&FLAGS_SF)|FLAGS_NF);

        mov       edi, edx                                      ;349.32
        and       edi, -128                                     ;349.32
$LN1496:
        or        edi, -254                                     ;349.42
$LN1497:

;;; 	regs.b.f |= b&(FLAGS_XF|FLAGS_YF);

        mov       esi, eax                                      ;350.16
        and       esi, 40                                       ;350.16
$LN1498:
        or        edi, esi                                      ;350.2
        and       edi, 255                                      ;350.2
$LN1499:

;;; 
;;; 	if (c&0x100)

        test      edx, 256                                      ;352.8
$LN1500:
        je        $B199$3       ; Prob 50%                      ;352.2
                                ; LOE eax edx ecx ebx ebp edi
$B199$2:                        ; Preds $B199$1
$LN1501:

;;; 		regs.b.f |= FLAGS_CF;

        or        edi, 1                                        ;353.3
                                ; LOE eax edx ecx ebx ebp edi
$B199$3:                        ; Preds $B199$2 $B199$1
$LN1502:

;;; //	if ((regs.b.a ^ b)&(regs.b.a ^ c)&0x80)
;;; //	if( (val^oldval) & (oldval^newval) & 0x80 )
;;; //	if( (c^regs.b.a) & (regs.b.a^b) & 0x80 )
;;; 	if (c <-128 || c > 127)
;;; 		regs.b.f |= FLAGS_PF;

        or        edi, -252                                     ;358.3
$LN1503:

;;; 	regs.b.f |= ((regs.b.a & 0xf) - (b & 0xf)) & FLAGS_HF;

        and       ecx, 15                                       ;359.27
$LN1504:
        and       eax, 15                                       ;359.39
        sub       ecx, eax                                      ;359.39
$LN1505:
        and       ecx, 16                                       ;359.47
$LN1506:
        or        edi, ecx                                      ;359.2
        mov       eax, edi                                      ;359.2
        and       eax, 255                                      ;359.2
$LN1507:

;;; 	
;;; 	if (!(c&0xff))

        movzx     edx, dl                                       ;361.10
$LN1508:
        test      edx, edx                                      ;361.2
        jne       $B199$5       ; Prob 50%                      ;361.2
                                ; LOE eax ebx ebp
$B199$4:                        ; Preds $B199$3
$LN1509:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, -192                                     ;362.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;362.3
        pop       esi                                           ;362.3
        pop       edi                                           ;362.3
        ret                                                     ;362.3
                                ; LOE ebx ebp
$B199$5:                        ; Preds $B199$3
$LN1510:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;349.2
                                ; LOE ebx ebp
$B199$6:                        ; Preds $B199$5

;;; }

$LN1511:
        pop       esi                                           ;363.1
        pop       edi                                           ;363.1
        ret                                                     ;363.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp@@YAXE@Z ENDP
.LN?cp@@YAXE@Z:
;?cp@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_c@@YAXXZ
; -- Begin  ?cp_c@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_c@@YAXXZ	PROC NEAR PRIVATE
$B200$1:                        ; Preds $B200$0

;;; {

$LN1512:
        push      esi                                           ;1975.1
$LN1513:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1976.2
$LN1514:

;;; 	cp(regs.b.c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;1977.5
$LN1515:
        add       edx, 4                                        ;1976.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1976.2
$LN1516:
        call      ?cp@@YAXE@Z                                   ;1977.2
                                ; LOE ebx ebp esi edi
$B200$2:                        ; Preds $B200$1
$LN1517:

;;; }

        pop       ecx                                           ;1978.1
        ret                                                     ;1978.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_c@@YAXXZ ENDP
.LN?cp_c@@YAXXZ:
;?cp_c@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_c@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_d@@YAXXZ
; -- Begin  ?cp_d@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_d@@YAXXZ	PROC NEAR PRIVATE
$B201$1:                        ; Preds $B201$0

;;; {

$LN1518:
        push      esi                                           ;1980.1
$LN1519:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1981.2
$LN1520:

;;; 	cp(regs.b.d);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;1982.5
$LN1521:
        add       edx, 4                                        ;1981.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1981.2
$LN1522:
        call      ?cp@@YAXE@Z                                   ;1982.2
                                ; LOE ebx ebp esi edi
$B201$2:                        ; Preds $B201$1
$LN1523:

;;; }

        pop       ecx                                           ;1983.1
        ret                                                     ;1983.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_d@@YAXXZ ENDP
.LN?cp_d@@YAXXZ:
;?cp_d@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_d@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_e@@YAXXZ
; -- Begin  ?cp_e@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_e@@YAXXZ	PROC NEAR PRIVATE
$B202$1:                        ; Preds $B202$0

;;; {

$LN1524:
        push      esi                                           ;1985.1
$LN1525:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1986.2
$LN1526:

;;; 	cp(regs.b.e);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;1987.5
$LN1527:
        add       edx, 4                                        ;1986.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1986.2
$LN1528:
        call      ?cp@@YAXE@Z                                   ;1987.2
                                ; LOE ebx ebp esi edi
$B202$2:                        ; Preds $B202$1
$LN1529:

;;; }

        pop       ecx                                           ;1988.1
        ret                                                     ;1988.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_e@@YAXXZ ENDP
.LN?cp_e@@YAXXZ:
;?cp_e@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_e@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_h@@YAXXZ
; -- Begin  ?cp_h@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_h@@YAXXZ	PROC NEAR PRIVATE
$B203$1:                        ; Preds $B203$0

;;; {

$LN1530:
        push      esi                                           ;1990.1
$LN1531:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1991.2
$LN1532:

;;; 	cp(regs.b.h);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;1992.5
$LN1533:
        add       edx, 4                                        ;1991.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1991.2
$LN1534:
        call      ?cp@@YAXE@Z                                   ;1992.2
                                ; LOE ebx ebp esi edi
$B203$2:                        ; Preds $B203$1
$LN1535:

;;; }

        pop       ecx                                           ;1993.1
        ret                                                     ;1993.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_h@@YAXXZ ENDP
.LN?cp_h@@YAXXZ:
;?cp_h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_l@@YAXXZ
; -- Begin  ?cp_l@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_l@@YAXXZ	PROC NEAR PRIVATE
$B204$1:                        ; Preds $B204$0

;;; {

$LN1536:
        push      esi                                           ;1995.1
$LN1537:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;1996.2
$LN1538:

;;; 	cp(regs.b.l);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;1997.5
$LN1539:
        add       edx, 4                                        ;1996.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;1996.2
$LN1540:
        call      ?cp@@YAXE@Z                                   ;1997.2
                                ; LOE ebx ebp esi edi
$B204$2:                        ; Preds $B204$1
$LN1541:

;;; }

        pop       ecx                                           ;1998.1
        ret                                                     ;1998.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_l@@YAXXZ ENDP
.LN?cp_l@@YAXXZ:
;?cp_l@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_l@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_hl@@YAXXZ
; -- Begin  ?cp_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_hl@@YAXXZ	PROC NEAR PRIVATE
$B205$1:                        ; Preds $B205$0

;;; {

$LN1542:
        push      esi                                           ;2000.1
$LN1543:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2001.2
$LN1544:

;;; 	cp(machine->peek(regs.w.hl));

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2002.19
$LN1545:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2002.14
$LN1546:
        add       eax, 7                                        ;2001.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2001.2
$LN1547:
        push      edx                                           ;2002.19
$LN1548:
        call      ?peek@MACHINE@@QAEEG@Z                        ;2002.14
                                ; LOE eax ebx ebp esi edi
$B205$2:                        ; Preds $B205$1
$LN1549:
        call      ?cp@@YAXE@Z                                   ;2002.2
                                ; LOE ebx ebp esi edi
$B205$3:                        ; Preds $B205$2
$LN1550:

;;; }

        pop       ecx                                           ;2003.1
        ret                                                     ;2003.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_hl@@YAXXZ ENDP
.LN?cp_hl@@YAXXZ:
;?cp_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_a@@YAXXZ
; -- Begin  ?cp_a@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_a@@YAXXZ	PROC NEAR PRIVATE
$B206$1:                        ; Preds $B206$0

;;; {

$LN1551:
        push      esi                                           ;2005.1
$LN1552:

;;; 	cycles_used += 4;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2006.2
$LN1553:

;;; 	cp(regs.b.a);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2007.5
$LN1554:
        add       edx, 4                                        ;2006.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2006.2
$LN1555:
        call      ?cp@@YAXE@Z                                   ;2007.2
                                ; LOE ebx ebp esi edi
$B206$2:                        ; Preds $B206$1
$LN1556:

;;; } 

        pop       ecx                                           ;2008.1
        ret                                                     ;2008.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_a@@YAXXZ ENDP
.LN?cp_a@@YAXXZ:
;?cp_a@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_a@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retnz@@YAXXZ
; -- Begin  ?retnz@@YAXXZ
; mark_begin;
       ALIGN     4

?retnz@@YAXXZ	PROC NEAR PRIVATE
$B207$1:                        ; Preds $B207$0

;;; {

$LN1557:
$LN1558:

;;; 	if (!(regs.b.f & FLAGS_ZF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2012.8
$LN1559:
        test      al, 64                                        ;2012.19
$LN1560:
        je        $B207$3       ; Prob 29%                      ;2012.2
                                ; LOE ebx ebp esi edi
$B207$2:                        ; Preds $B207$1
$LN1561:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2019.3
        add       eax, 5                                        ;2019.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2019.3
        ret                                                     ;2019.3
                                ; LOE ebx ebp esi edi
$B207$3:                        ; Preds $B207$1
$LN1562:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2014.3
        add       eax, 11                                       ;2014.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2014.3
$LN1563:
        call      ?pop@@YAGXZ                                   ;2015.13
                                ; LOE eax ebx ebp esi edi
$B207$4:                        ; Preds $B207$3
$LN1564:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2015.3
                                ; LOE ebx ebp esi edi
$B207$5:                        ; Preds $B207$4

;;; 	}
;;; }

$LN1565:
        ret                                                     ;2021.1
        ALIGN     4
                                ; LOE
; mark_end;
?retnz@@YAXXZ ENDP
.LN?retnz@@YAXXZ:
;?retnz@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retnz@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop@@YAGXZ
; -- Begin  ?pop@@YAGXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?pop@@YAGXZ

?pop@@YAGXZ	PROC NEAR
$B208$1:                        ; Preds $B208$0

;;; {

$LN1566:
        push      esi                                           ;98.1
$LN1567:

;;; 	unsigned short t;
;;; 	t = peekw(regs.sp);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+8          ;100.12
$LN1568:
        call      ?peekw$@@YAGG@Z                               ;100.6
                                ; LOE eax ebx ebp esi edi
$B208$2:                        ; Preds $B208$1
$LN1569:

;;; 	regs.sp += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;101.2
        add       edx, 2                                        ;101.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, dx           ;101.2
$LN1570:

;;; return t;

        pop       ecx                                           ;102.8
        ret                                                     ;102.8
        ALIGN     4
                                ; LOE
; mark_end;
?pop@@YAGXZ ENDP
.LN?pop@@YAGXZ:
;?pop@@YAGXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop@@YAGXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop_bc@@YAXXZ
; -- Begin  ?pop_bc@@YAXXZ
; mark_begin;
       ALIGN     4

?pop_bc@@YAXXZ	PROC NEAR PRIVATE
$B209$1:                        ; Preds $B209$0

;;; {

$LN1571:
$LN1572:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2025.2
        add       eax, 10                                       ;2025.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2025.2
$LN1573:

;;; 	regs.w.bc = pop();

        call      ?pop@@YAGXZ                                   ;2026.14
                                ; LOE eax ebx ebp esi edi
$B209$2:                        ; Preds $B209$1
$LN1574:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, ax           ;2026.2

;;; }

$LN1575:
        ret                                                     ;2027.1
        ALIGN     4
                                ; LOE
; mark_end;
?pop_bc@@YAXXZ ENDP
.LN?pop_bc@@YAXXZ:
;?pop_bc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop_bc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_nzi16@@YAXXZ
; -- Begin  ?jp_nzi16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_nzi16@@YAXXZ	PROC NEAR PRIVATE
$B210$1:                        ; Preds $B210$0

;;; {

$LN1576:
$LN1577:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2031.2
$LN1578:

;;; 	if (!(regs.b.f & FLAGS_ZF))

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2032.8
$LN1579:
        add       eax, 10                                       ;2031.2
$LN1580:
        test      dl, 64                                        ;2032.19
$LN1581:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2031.2
$LN1582:
        je        $B210$3       ; Prob 29%                      ;2032.2
                                ; LOE ebx ebp esi edi
$B210$2:                        ; Preds $B210$1
$LN1583:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc+=2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2035.3
        add       eax, 2                                        ;2035.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2035.3
        ret                                                     ;2035.3
                                ; LOE ebx ebp esi edi
$B210$3:                        ; Preds $B210$1
$LN1584:
        call      ?get_imm16@@YAGXZ                             ;2033.13
                                ; LOE eax ebx ebp esi edi
$B210$4:                        ; Preds $B210$3
$LN1585:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2033.3
                                ; LOE ebx ebp esi edi
$B210$5:                        ; Preds $B210$4

;;; }

$LN1586:
        ret                                                     ;2036.1
        ALIGN     4
                                ; LOE
; mark_end;
?jp_nzi16@@YAXXZ ENDP
.LN?jp_nzi16@@YAXXZ:
;?jp_nzi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_nzi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_i16@@YAXXZ
; -- Begin  ?jp_i16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_i16@@YAXXZ	PROC NEAR PRIVATE
$B211$1:                        ; Preds $B211$0

;;; {

$LN1587:
$LN1588:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2040.2
        add       eax, 10                                       ;2040.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2040.2
$LN1589:

;;; 	regs.pc = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;2041.12
                                ; LOE eax ebx ebp esi edi
$B211$2:                        ; Preds $B211$1
$LN1590:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2041.2

;;; }

$LN1591:
        ret                                                     ;2042.1
        ALIGN     4
                                ; LOE
; mark_end;
?jp_i16@@YAXXZ ENDP
.LN?jp_i16@@YAXXZ:
;?jp_i16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_i16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_nzi16@@YAXXZ
; -- Begin  ?call_nzi16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_nzi16@@YAXXZ	PROC NEAR PRIVATE
$B212$1:                        ; Preds $B212$0

;;; {

$LN1592:
        push      edi                                           ;2045.1
        push      esi                                           ;2045.1
$LN1593:

;;; 	if (!(regs.b.f & FLAGS_ZF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2046.8
$LN1594:
        test      al, 64                                        ;2046.19
$LN1595:
        je        $B212$3       ; Prob 29%                      ;2046.2
                                ; LOE ebx ebp esi
$B212$2:                        ; Preds $B212$1
$LN1596:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2056.3
$LN1597:

;;; 		regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2057.3
$LN1598:
        add       eax, 10                                       ;2056.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2056.3
$LN1599:
        add       edx, 2                                        ;2057.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2057.3
        pop       ecx                                           ;2057.3
        pop       edi                                           ;2057.3
        ret                                                     ;2057.3
                                ; LOE ebx ebp esi
$B212$3:                        ; Preds $B212$1
$LN1600:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2049.3
        add       eax, 17                                       ;2049.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2049.3
$LN1601:
        call      ?get_imm16@@YAGXZ                             ;2050.7
                                ; LOE eax ebx ebp esi
$B212$9:                        ; Preds $B212$3
        mov       edi, eax                                      ;2050.7
                                ; LOE ebx ebp esi edi
$B212$4:                        ; Preds $B212$9
$LN1602:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2051.8
$LN1603:
        call      ?push@@YAXG@Z                                 ;2051.3
                                ; LOE ebx ebp esi edi
$B212$5:                        ; Preds $B212$4
$LN1604:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, di          ;2052.3
                                ; LOE ebx ebp esi
$B212$6:                        ; Preds $B212$5
$LN1605:

;;; 	}
;;; }

        pop       ecx                                           ;2059.1
        pop       edi                                           ;2059.1
        ret                                                     ;2059.1
        ALIGN     4
                                ; LOE
; mark_end;
?call_nzi16@@YAXXZ ENDP
.LN?call_nzi16@@YAXXZ:
;?call_nzi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_nzi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push_bc@@YAXXZ
; -- Begin  ?push_bc@@YAXXZ
; mark_begin;
       ALIGN     4

?push_bc@@YAXXZ	PROC NEAR PRIVATE
$B213$1:                        ; Preds $B213$0

;;; {

$LN1606:
        push      esi                                           ;2062.1
$LN1607:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2063.2
$LN1608:

;;; 	push(regs.w.bc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2064.7
$LN1609:
        add       edx, 11                                       ;2063.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2063.2
$LN1610:
        call      ?push@@YAXG@Z                                 ;2064.2
                                ; LOE ebx ebp esi edi
$B213$2:                        ; Preds $B213$1
$LN1611:

;;; }

        pop       ecx                                           ;2065.1
        ret                                                     ;2065.1
        ALIGN     4
                                ; LOE
; mark_end;
?push_bc@@YAXXZ ENDP
.LN?push_bc@@YAXXZ:
;?push_bc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push_bc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_i8@@YAXXZ
; -- Begin  ?add_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?add_i8@@YAXXZ	PROC NEAR PRIVATE
$B214$1:                        ; Preds $B214$0

;;; {

$LN1612:
        push      esi                                           ;2068.1
$LN1613:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2069.2
$LN1614:

;;; 	add(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2070.6
        push      ecx                                           ;2070.6
$LN1615:
        add       eax, 7                                        ;2069.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2069.2
$LN1616:
        lea       edx, DWORD PTR [ecx+1]                        ;2070.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2070.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2070.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2070.6
                                ; LOE eax ebx ebp esi edi
$B214$2:                        ; Preds $B214$1
$LN1617:
        call      ?add@@YAXE@Z                                  ;2070.2
                                ; LOE ebx ebp esi edi
$B214$3:                        ; Preds $B214$2
$LN1618:

;;; }

        pop       ecx                                           ;2071.1
        ret                                                     ;2071.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_i8@@YAXXZ ENDP
.LN?add_i8@@YAXXZ:
;?add_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_00h@@YAXXZ
; -- Begin  ?rst_00h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_00h@@YAXXZ	PROC NEAR PRIVATE
$B215$1:                        ; Preds $B215$0

;;; {

$LN1619:
        push      esi                                           ;2074.1
$LN1620:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2075.2
$LN1621:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2076.7
$LN1622:
        add       edx, 11                                       ;2075.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2075.2
$LN1623:
        call      ?push@@YAXG@Z                                 ;2076.2
                                ; LOE ebx ebp esi edi
$B215$2:                        ; Preds $B215$1
$LN1624:

;;; 	regs.pc = 0;

        xor       eax, eax                                      ;2077.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2077.2
$LN1625:

;;; } 

        pop       ecx                                           ;2078.1
        ret                                                     ;2078.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_00h@@YAXXZ ENDP
.LN?rst_00h@@YAXXZ:
;?rst_00h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_00h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retz@@YAXXZ
; -- Begin  ?retz@@YAXXZ
; mark_begin;
       ALIGN     4

?retz@@YAXXZ	PROC NEAR PRIVATE
$B216$1:                        ; Preds $B216$0

;;; {

$LN1626:
$LN1627:

;;; 	if (regs.b.f & FLAGS_ZF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2082.6
$LN1628:
        test      al, 64                                        ;2082.17
$LN1629:
        jne       $B216$4       ; Prob 15%                      ;2082.2
                                ; LOE ebx ebp esi edi
$B216$2:                        ; Preds $B216$1
$LN1630:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2089.3
        add       eax, 5                                        ;2089.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2089.3
                                ; LOE ebx ebp esi edi
$B216$3:                        ; Preds $B216$2

;;; 	}
;;; }

$LN1631:
        ret                                                     ;2091.1
                                ; LOE
$B216$4:                        ; Preds $B216$1                 ; Infreq
$LN1632:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2084.3
        add       eax, 11                                       ;2084.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2084.3
$LN1633:
        call      ?pop@@YAGXZ                                   ;2085.13
                                ; LOE eax ebx ebp esi edi
$B216$5:                        ; Preds $B216$4                 ; Infreq
$LN1634:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2085.3
        ret                                                     ;2085.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?retz@@YAXXZ ENDP
.LN?retz@@YAXXZ:
;?retz@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retz@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ret@@YAXXZ
; -- Begin  ?ret@@YAXXZ
; mark_begin;
       ALIGN     4

?ret@@YAXXZ	PROC NEAR PRIVATE
$B217$1:                        ; Preds $B217$0

;;; {

$LN1635:
$LN1636:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2095.2
        add       eax, 10                                       ;2095.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2095.2
$LN1637:

;;; 	regs.pc = pop();

        call      ?pop@@YAGXZ                                   ;2096.12
                                ; LOE eax ebx ebp esi edi
$B217$2:                        ; Preds $B217$1
$LN1638:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2096.2

;;; }

$LN1639:
        ret                                                     ;2097.1
        ALIGN     4
                                ; LOE
; mark_end;
?ret@@YAXXZ ENDP
.LN?ret@@YAXXZ:
;?ret@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ret@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_zi16@@YAXXZ
; -- Begin  ?jp_zi16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_zi16@@YAXXZ	PROC NEAR PRIVATE
$B218$1:                        ; Preds $B218$0

;;; {

$LN1640:
$LN1641:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2101.2
$LN1642:

;;; 	if (regs.b.f & FLAGS_ZF)

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2102.6
$LN1643:
        add       eax, 10                                       ;2101.2
$LN1644:
        test      dl, 64                                        ;2102.17
$LN1645:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2101.2
$LN1646:
        jne       $B218$4       ; Prob 15%                      ;2102.2
                                ; LOE ebx ebp esi edi
$B218$2:                        ; Preds $B218$1
$LN1647:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2105.3
        add       eax, 2                                        ;2105.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2105.3
                                ; LOE ebx ebp esi edi
$B218$3:                        ; Preds $B218$2

;;; }

$LN1648:
        ret                                                     ;2106.1
                                ; LOE
$B218$4:                        ; Preds $B218$1                 ; Infreq
$LN1649:
        call      ?get_imm16@@YAGXZ                             ;2103.13
                                ; LOE eax ebx ebp esi edi
$B218$5:                        ; Preds $B218$4                 ; Infreq
$LN1650:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2103.3
        ret                                                     ;2103.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jp_zi16@@YAXXZ ENDP
.LN?jp_zi16@@YAXXZ:
;?jp_zi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_zi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_zi16@@YAXXZ
; -- Begin  ?call_zi16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_zi16@@YAXXZ	PROC NEAR PRIVATE
$B219$1:                        ; Preds $B219$0

;;; {

$LN1651:
        push      ebp                                           ;2275.1
        push      esi                                           ;2275.1
$LN1652:

;;; 	if (regs.b.f & FLAGS_ZF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2276.6
$LN1653:
        test      al, 64                                        ;2276.17
$LN1654:
        jne       $B219$4       ; Prob 15%                      ;2276.2
                                ; LOE ebx esi edi
$B219$2:                        ; Preds $B219$1
$LN1655:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2286.3
$LN1656:

;;; 		regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2287.3
$LN1657:
        add       eax, 10                                       ;2286.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2286.3
$LN1658:
        add       edx, 2                                        ;2287.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2287.3
                                ; LOE ebx esi edi
$B219$3:                        ; Preds $B219$2
$LN1659:

;;; 	}
;;; }

        pop       ecx                                           ;2289.1
        pop       ebp                                           ;2289.1
        ret                                                     ;2289.1
                                ; LOE
$B219$4:                        ; Preds $B219$1                 ; Infreq
$LN1660:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2279.3
        add       eax, 17                                       ;2279.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2279.3
$LN1661:
        call      ?get_imm16@@YAGXZ                             ;2280.7
                                ; LOE eax ebx esi edi
$B219$9:                        ; Preds $B219$4                 ; Infreq
        mov       ebp, eax                                      ;2280.7
                                ; LOE ebx ebp esi edi
$B219$5:                        ; Preds $B219$9                 ; Infreq
$LN1662:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2281.8
$LN1663:
        call      ?push@@YAXG@Z                                 ;2281.3
                                ; LOE ebx ebp esi edi
$B219$6:                        ; Preds $B219$5                 ; Infreq
$LN1664:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bp          ;2282.3
        pop       ecx                                           ;2282.3
        pop       ebp                                           ;2282.3
        ret                                                     ;2282.3
        ALIGN     4
                                ; LOE ebx esi edi
; mark_end;
?call_zi16@@YAXXZ ENDP
.LN?call_zi16@@YAXXZ:
;?call_zi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_zi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_i16@@YAXXZ
; -- Begin  ?call_i16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_i16@@YAXXZ	PROC NEAR PRIVATE
$B220$1:                        ; Preds $B220$0

;;; {

$LN1665:
        push      ebx                                           ;2292.1
        push      esi                                           ;2292.1
$LN1666:

;;; 	unsigned short t;
;;; 	cycles_used += 17;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2294.2
        add       eax, 17                                       ;2294.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2294.2
$LN1667:

;;; 	t = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;2295.6
                                ; LOE eax ebp esi edi
$B220$6:                        ; Preds $B220$1
        mov       ebx, eax                                      ;2295.6
                                ; LOE ebx ebp esi edi
$B220$2:                        ; Preds $B220$6
$LN1668:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2296.7
$LN1669:
        call      ?push@@YAXG@Z                                 ;2296.2
                                ; LOE ebx ebp esi edi
$B220$3:                        ; Preds $B220$2
$LN1670:

;;; 	regs.pc = t;

        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bx          ;2297.2
$LN1671:

;;; }

        pop       ecx                                           ;2298.1
        pop       ebx                                           ;2298.1
        ret                                                     ;2298.1
        ALIGN     4
                                ; LOE
; mark_end;
?call_i16@@YAXXZ ENDP
.LN?call_i16@@YAXXZ:
;?call_i16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_i16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_i8@@YAXXZ
; -- Begin  ?adc_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_i8@@YAXXZ	PROC NEAR PRIVATE
$B221$1:                        ; Preds $B221$0

;;; {

$LN1672:
        push      esi                                           ;2301.1
$LN1673:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2302.2
$LN1674:

;;; 	adc(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2303.6
        push      ecx                                           ;2303.6
$LN1675:
        add       eax, 7                                        ;2302.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2302.2
$LN1676:
        lea       edx, DWORD PTR [ecx+1]                        ;2303.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2303.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2303.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2303.6
                                ; LOE eax ebx ebp esi edi
$B221$2:                        ; Preds $B221$1
$LN1677:
        call      ?adc@@YAXE@Z                                  ;2303.2
                                ; LOE ebx ebp esi edi
$B221$3:                        ; Preds $B221$2
$LN1678:

;;; }

        pop       ecx                                           ;2304.1
        ret                                                     ;2304.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_i8@@YAXXZ ENDP
.LN?adc_i8@@YAXXZ:
;?adc_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_08h@@YAXXZ
; -- Begin  ?rst_08h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_08h@@YAXXZ	PROC NEAR PRIVATE
$B222$1:                        ; Preds $B222$0

;;; {

$LN1679:
        push      esi                                           ;2307.1
$LN1680:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2308.2
$LN1681:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2309.7
$LN1682:
        add       edx, 11                                       ;2308.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2308.2
$LN1683:
        call      ?push@@YAXG@Z                                 ;2309.2
                                ; LOE ebx ebp esi edi
$B222$2:                        ; Preds $B222$1
$LN1684:

;;; 	regs.pc = 8;

        mov       eax, 8                                        ;2310.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2310.2
$LN1685:

;;; } 

        pop       ecx                                           ;2311.1
        ret                                                     ;2311.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_08h@@YAXXZ ENDP
.LN?rst_08h@@YAXXZ:
;?rst_08h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_08h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retnc@@YAXXZ
; -- Begin  ?retnc@@YAXXZ
; mark_begin;
       ALIGN     4

?retnc@@YAXXZ	PROC NEAR PRIVATE
$B223$1:                        ; Preds $B223$0

;;; {

$LN1686:
$LN1687:

;;; 	if (!(regs.b.f & FLAGS_CF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2315.8
$LN1688:
        test      al, 1                                         ;2315.19
$LN1689:
        je        $B223$3       ; Prob 29%                      ;2315.2
                                ; LOE ebx ebp esi edi
$B223$2:                        ; Preds $B223$1
$LN1690:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2322.3
        add       eax, 5                                        ;2322.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2322.3
        ret                                                     ;2322.3
                                ; LOE ebx ebp esi edi
$B223$3:                        ; Preds $B223$1
$LN1691:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2317.3
        add       eax, 11                                       ;2317.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2317.3
$LN1692:
        call      ?pop@@YAGXZ                                   ;2318.13
                                ; LOE eax ebx ebp esi edi
$B223$4:                        ; Preds $B223$3
$LN1693:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2318.3
                                ; LOE ebx ebp esi edi
$B223$5:                        ; Preds $B223$4

;;; 	}
;;; }

$LN1694:
        ret                                                     ;2324.1
        ALIGN     4
                                ; LOE
; mark_end;
?retnc@@YAXXZ ENDP
.LN?retnc@@YAXXZ:
;?retnc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retnc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop_de@@YAXXZ
; -- Begin  ?pop_de@@YAXXZ
; mark_begin;
       ALIGN     4

?pop_de@@YAXXZ	PROC NEAR PRIVATE
$B224$1:                        ; Preds $B224$0

;;; {

$LN1695:
$LN1696:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2328.2
        add       eax, 10                                       ;2328.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2328.2
$LN1697:

;;; 	regs.w.de=pop();

        call      ?pop@@YAGXZ                                   ;2329.12
                                ; LOE eax ebx ebp esi edi
$B224$2:                        ; Preds $B224$1
$LN1698:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, ax           ;2329.2

;;; }

$LN1699:
        ret                                                     ;2330.1
        ALIGN     4
                                ; LOE
; mark_end;
?pop_de@@YAXXZ ENDP
.LN?pop_de@@YAXXZ:
;?pop_de@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop_de@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_nci16@@YAXXZ
; -- Begin  ?jp_nci16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_nci16@@YAXXZ	PROC NEAR PRIVATE
$B225$1:                        ; Preds $B225$0

;;; {

$LN1700:
$LN1701:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2334.2
$LN1702:

;;; 	if (!(regs.b.f & FLAGS_CF))

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2335.8
$LN1703:
        add       eax, 10                                       ;2334.2
$LN1704:
        test      dl, 1                                         ;2335.19
$LN1705:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2334.2
$LN1706:
        je        $B225$3       ; Prob 29%                      ;2335.2
                                ; LOE ebx ebp esi edi
$B225$2:                        ; Preds $B225$1
$LN1707:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2338.3
        add       eax, 2                                        ;2338.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2338.3
        ret                                                     ;2338.3
                                ; LOE ebx ebp esi edi
$B225$3:                        ; Preds $B225$1
$LN1708:
        call      ?get_imm16@@YAGXZ                             ;2336.13
                                ; LOE eax ebx ebp esi edi
$B225$4:                        ; Preds $B225$3
$LN1709:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2336.3
                                ; LOE ebx ebp esi edi
$B225$5:                        ; Preds $B225$4

;;; }

$LN1710:
        ret                                                     ;2339.1
        ALIGN     4
                                ; LOE
; mark_end;
?jp_nci16@@YAXXZ ENDP
.LN?jp_nci16@@YAXXZ:
;?jp_nci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_nci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?outai8@@YAXXZ
; -- Begin  ?outai8@@YAXXZ
; mark_begin;
       ALIGN     4

?outai8@@YAXXZ	PROC NEAR PRIVATE
$B226$1:                        ; Preds $B226$0

;;; {

$LN1711:
        sub       esp, 8                                        ;2342.1
$LN1712:

;;; 	cycles_used += 11;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2343.2
$LN1713:

;;; 	out(((unsigned short)regs.b.a<<8)+get_imm8(), regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2344.36
        push      ecx                                           ;2344.36
$LN1714:
        add       eax, 11                                       ;2343.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2343.2
$LN1715:
        lea       edx, DWORD PTR [ecx+1]                        ;2344.36
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2344.36
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2344.36
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2344.36
                                ; LOE eax ebx ebp esi edi
$B226$2:                        ; Preds $B226$1
$LN1716:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2344.23
$LN1717:
        mov       ecx, edx                                      ;2344.33
        shl       ecx, 8                                        ;2344.33
$LN1718:
        movzx     eax, al                                       ;2344.36
        add       ecx, eax                                      ;2344.36
        movzx     eax, cx                                       ;2344.36
$LN1719:
        call      ?out$@@YAXGE@Z                                ;2344.2
                                ; LOE ebx ebp esi edi
$B226$3:                        ; Preds $B226$2
$LN1720:

;;; }

        add       esp, 8                                        ;2345.1
        ret                                                     ;2345.1
        ALIGN     4
                                ; LOE
; mark_end;
?outai8@@YAXXZ ENDP
.LN?outai8@@YAXXZ:
;?outai8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?outai8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?out@@YAXGE@Z
; -- Begin  ?out@@YAXGE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?out@@YAXGE@Z

?out@@YAXGE@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(d): edx
$B227$1:                        ; Preds $B227$0

;;; {

$LN1721:
        movzx     eax, WORD PTR [esp+4]                         ;423.1
        movzx     edx, BYTE PTR [esp+8]                         ;423.1
	PUBLIC   ?out$@@YAXGE@Z
?out$@@YAXGE@Z::                                                ;
$LN1722:

;;; #pragma message("out not correctly implemented")
;;; 	regs.b.f &= FLAGS_CF;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;425.2
        and       ecx, 1                                        ;425.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;425.2
$LN1723:

;;; 
;;; 	machine->out(p,d);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;427.11
$LN1724:
        push      edx                                           ;423.1
        push      eax                                           ;423.1
$LN1725:
        call      ?out@MACHINE@@QAEXGE@Z                        ;427.11
                                ; LOE ebx ebp esi edi
$B227$2:                        ; Preds $B227$1

;;; }

$LN1726:
        ret                                                     ;428.1
        ALIGN     4
                                ; LOE
; mark_end;
?out@@YAXGE@Z ENDP
.LN?out@@YAXGE@Z:
;?out@@YAXGE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?out@@YAXGE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_nci16@@YAXXZ
; -- Begin  ?call_nci16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_nci16@@YAXXZ	PROC NEAR PRIVATE
$B228$1:                        ; Preds $B228$0

;;; {

$LN1727:
        push      edi                                           ;2348.1
        push      esi                                           ;2348.1
$LN1728:

;;; 	if (!(regs.b.f & FLAGS_CF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2349.8
$LN1729:
        test      al, 1                                         ;2349.19
$LN1730:
        je        $B228$3       ; Prob 29%                      ;2349.2
                                ; LOE ebx ebp esi
$B228$2:                        ; Preds $B228$1
$LN1731:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2359.3
$LN1732:

;;; 		regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2360.3
$LN1733:
        add       eax, 10                                       ;2359.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2359.3
$LN1734:
        add       edx, 2                                        ;2360.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2360.3
        pop       ecx                                           ;2360.3
        pop       edi                                           ;2360.3
        ret                                                     ;2360.3
                                ; LOE ebx ebp esi
$B228$3:                        ; Preds $B228$1
$LN1735:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2352.3
        add       eax, 17                                       ;2352.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2352.3
$LN1736:
        call      ?get_imm16@@YAGXZ                             ;2353.7
                                ; LOE eax ebx ebp esi
$B228$9:                        ; Preds $B228$3
        mov       edi, eax                                      ;2353.7
                                ; LOE ebx ebp esi edi
$B228$4:                        ; Preds $B228$9
$LN1737:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2354.8
$LN1738:
        call      ?push@@YAXG@Z                                 ;2354.3
                                ; LOE ebx ebp esi edi
$B228$5:                        ; Preds $B228$4
$LN1739:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, di          ;2355.3
                                ; LOE ebx ebp esi
$B228$6:                        ; Preds $B228$5
$LN1740:

;;; 	}
;;; }

        pop       ecx                                           ;2362.1
        pop       edi                                           ;2362.1
        ret                                                     ;2362.1
        ALIGN     4
                                ; LOE
; mark_end;
?call_nci16@@YAXXZ ENDP
.LN?call_nci16@@YAXXZ:
;?call_nci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_nci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push_de@@YAXXZ
; -- Begin  ?push_de@@YAXXZ
; mark_begin;
       ALIGN     4

?push_de@@YAXXZ	PROC NEAR PRIVATE
$B229$1:                        ; Preds $B229$0

;;; {

$LN1741:
        push      esi                                           ;2365.1
$LN1742:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2366.2
$LN1743:

;;; 	push(regs.w.de);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+4          ;2367.7
$LN1744:
        add       edx, 11                                       ;2366.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2366.2
$LN1745:
        call      ?push@@YAXG@Z                                 ;2367.2
                                ; LOE ebx ebp esi edi
$B229$2:                        ; Preds $B229$1
$LN1746:

;;; }

        pop       ecx                                           ;2368.1
        ret                                                     ;2368.1
        ALIGN     4
                                ; LOE
; mark_end;
?push_de@@YAXXZ ENDP
.LN?push_de@@YAXXZ:
;?push_de@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push_de@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_i8@@YAXXZ
; -- Begin  ?sub_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_i8@@YAXXZ	PROC NEAR PRIVATE
$B230$1:                        ; Preds $B230$0

;;; {

$LN1747:
        push      esi                                           ;2371.1
$LN1748:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2372.2
$LN1749:

;;; 	sub(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2373.6
        push      ecx                                           ;2373.6
$LN1750:
        add       eax, 7                                        ;2372.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2372.2
$LN1751:
        lea       edx, DWORD PTR [ecx+1]                        ;2373.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2373.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2373.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2373.6
                                ; LOE eax ebx ebp esi edi
$B230$2:                        ; Preds $B230$1
$LN1752:
        call      ?sub@@YAXE@Z                                  ;2373.2
                                ; LOE ebx ebp esi edi
$B230$3:                        ; Preds $B230$2
$LN1753:

;;; }

        pop       ecx                                           ;2374.1
        ret                                                     ;2374.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_i8@@YAXXZ ENDP
.LN?sub_i8@@YAXXZ:
;?sub_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_10h@@YAXXZ
; -- Begin  ?rst_10h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_10h@@YAXXZ	PROC NEAR PRIVATE
$B231$1:                        ; Preds $B231$0

;;; {

$LN1754:
        push      esi                                           ;2377.1
$LN1755:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2378.2
$LN1756:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2379.7
$LN1757:
        add       edx, 11                                       ;2378.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2378.2
$LN1758:
        call      ?push@@YAXG@Z                                 ;2379.2
                                ; LOE ebx ebp esi edi
$B231$2:                        ; Preds $B231$1
$LN1759:

;;; 	regs.pc = 0x10;

        mov       eax, 16                                       ;2380.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2380.2
$LN1760:

;;; } 

        pop       ecx                                           ;2381.1
        ret                                                     ;2381.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_10h@@YAXXZ ENDP
.LN?rst_10h@@YAXXZ:
;?rst_10h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_10h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retc@@YAXXZ
; -- Begin  ?retc@@YAXXZ
; mark_begin;
       ALIGN     4

?retc@@YAXXZ	PROC NEAR PRIVATE
$B232$1:                        ; Preds $B232$0

;;; {

$LN1761:
$LN1762:

;;; 	if (regs.b.f & FLAGS_CF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2385.6
$LN1763:
        test      al, 1                                         ;2385.17
$LN1764:
        jne       $B232$4       ; Prob 15%                      ;2385.2
                                ; LOE ebx ebp esi edi
$B232$2:                        ; Preds $B232$1
$LN1765:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2392.3
        add       eax, 5                                        ;2392.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2392.3
                                ; LOE ebx ebp esi edi
$B232$3:                        ; Preds $B232$2

;;; 	}
;;; }

$LN1766:
        ret                                                     ;2394.1
                                ; LOE
$B232$4:                        ; Preds $B232$1                 ; Infreq
$LN1767:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2387.3
        add       eax, 11                                       ;2387.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2387.3
$LN1768:
        call      ?pop@@YAGXZ                                   ;2388.13
                                ; LOE eax ebx ebp esi edi
$B232$5:                        ; Preds $B232$4                 ; Infreq
$LN1769:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2388.3
        ret                                                     ;2388.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?retc@@YAXXZ ENDP
.LN?retc@@YAXXZ:
;?retc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?exx@@YAXXZ
; -- Begin  ?exx@@YAXXZ
; mark_begin;
       ALIGN     4

?exx@@YAXXZ	PROC NEAR PRIVATE
$B233$1:                        ; Preds $B233$0

;;; {

$LN1770:
$LN1771:

;;; 	unsigned short t;
;;; 
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2400.2
$LN1772:

;;; 
;;; 	t = regs.w.bc;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2402.6
$LN1773:

;;; 	regs.w.bc = regs.exregs.bc;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+26         ;2403.14
$LN1774:
        add       eax, 4                                        ;2400.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2400.2
$LN1775:

;;; 	regs.exregs.bc = t;
;;; 
;;; 	t = regs.w.de;
;;; 	regs.w.de = regs.exregs.de;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+28         ;2407.14
$LN1776:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, dx           ;2403.2
$LN1777:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;2406.6
$LN1778:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+26, cx          ;2404.2
$LN1779:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, ax           ;2407.2
$LN1780:

;;; 	regs.exregs.de = t;
;;; 
;;; 	t = regs.w.hl;
;;; 	regs.w.hl = regs.exregs.hl;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+30         ;2411.14
$LN1781:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+28, dx          ;2408.2
$LN1782:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2410.6
$LN1783:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;2411.2
$LN1784:

;;; 	regs.exregs.hl = t;

        mov       WORD PTR ?regs@@4UREG_PACK@@A+30, dx          ;2412.2

;;; }

$LN1785:
        ret                                                     ;2413.1
        ALIGN     4
                                ; LOE
; mark_end;
?exx@@YAXXZ ENDP
.LN?exx@@YAXXZ:
;?exx@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?exx@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_ci16@@YAXXZ
; -- Begin  ?jp_ci16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_ci16@@YAXXZ	PROC NEAR PRIVATE
$B234$1:                        ; Preds $B234$0

;;; {

$LN1786:
$LN1787:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2417.2
$LN1788:

;;; 	if (regs.b.f & FLAGS_CF)

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2418.6
$LN1789:
        add       eax, 10                                       ;2417.2
$LN1790:
        test      dl, 1                                         ;2418.17
$LN1791:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2417.2
$LN1792:
        jne       $B234$4       ; Prob 15%                      ;2418.2
                                ; LOE ebx ebp esi edi
$B234$2:                        ; Preds $B234$1
$LN1793:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2421.3
        add       eax, 2                                        ;2421.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2421.3
                                ; LOE ebx ebp esi edi
$B234$3:                        ; Preds $B234$2

;;; }

$LN1794:
        ret                                                     ;2422.1
                                ; LOE
$B234$4:                        ; Preds $B234$1                 ; Infreq
$LN1795:
        call      ?get_imm16@@YAGXZ                             ;2419.13
                                ; LOE eax ebx ebp esi edi
$B234$5:                        ; Preds $B234$4                 ; Infreq
$LN1796:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2419.3
        ret                                                     ;2419.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jp_ci16@@YAXXZ ENDP
.LN?jp_ci16@@YAXXZ:
;?jp_ci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_ci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inai8@@YAXXZ
; -- Begin  ?inai8@@YAXXZ
; mark_begin;
       ALIGN     4

?inai8@@YAXXZ	PROC NEAR PRIVATE
$B235$1:                        ; Preds $B235$0

;;; {

$LN1797:
        sub       esp, 8                                        ;2425.1
$LN1798:

;;; 	cycles_used += 11;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2426.2
$LN1799:

;;; 	tape_cycles_adjust = 7;
;;; 	regs.b.a = in(((unsigned short)regs.b.a<<8)|get_imm8(), &regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2428.46
        push      ecx                                           ;2428.46
$LN1800:
        add       eax, 11                                       ;2426.2
$LN1801:
        mov       DWORD PTR ?tape_cycles_adjust@@3IA, 7         ;2427.2
$LN1802:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2426.2
$LN1803:
        lea       edx, DWORD PTR [ecx+1]                        ;2428.46
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2428.46
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2428.46
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2428.46
                                ; LOE eax ebx ebp esi edi
$B235$2:                        ; Preds $B235$1
$LN1804:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2428.33
$LN1805:
        shl       ecx, 8                                        ;2428.43
$LN1806:
        movzx     eax, al                                       ;2428.46
        or        ecx, eax                                      ;2428.46
        movzx     eax, cx                                       ;2428.46
$LN1807:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2428.13
        call      ?in$@@YAEGPAE@Z                               ;2428.13
                                ; LOE eax ebx ebp esi edi
$B235$3:                        ; Preds $B235$2
$LN1808:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;2428.2
$LN1809:

;;; }

        add       esp, 8                                        ;2429.1
        ret                                                     ;2429.1
        ALIGN     4
                                ; LOE
; mark_end;
?inai8@@YAXXZ ENDP
.LN?inai8@@YAXXZ:
;?inai8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inai8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?in@@YAEGPAE@Z
; -- Begin  ?in@@YAEGPAE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?in@@YAEGPAE@Z

?in@@YAEGPAE@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(d): edx
$B236$1:                        ; Preds $B236$0

;;; {

$LN1810:
        movzx     eax, WORD PTR [esp+4]                         ;409.1
        mov       edx, DWORD PTR [esp+8]                        ;409.1
	PUBLIC   ?in$@@YAEGPAE@Z
?in$@@YAEGPAE@Z::                                               ;
        push      ebx                                           ;409.1
        mov       ebx, edx                                      ;409.1
$LN1811:

;;; #pragma message("in not correctly implemented")
;;; 	*d = 0xff;

        mov       BYTE PTR [ebx], 255                           ;411.2
$LN1812:

;;; 
;;; 	*d = machine->in(p,d);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;413.16
$LN1813:
        push      ebx                                           ;409.1
        push      eax                                           ;409.1
$LN1814:
        call      ?in@MACHINE@@QAEEGPAE@Z                       ;413.16
                                ; LOE eax ebx ebp esi edi
$B236$2:                        ; Preds $B236$1
$LN1815:
        mov       BYTE PTR [ebx], al                            ;413.2
$LN1816:

;;; 
;;; 	regs.b.f &= FLAGS_CF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;415.2
        and       eax, 1                                        ;415.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;415.2
$LN1817:

;;; 	regs.b.f |= *d&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        movzx     ecx, BYTE PTR [ebx]                           ;416.15
$LN1818:
        and       ecx, -88                                      ;416.17
$LN1819:
        or        eax, ecx                                      ;416.2
        movzx     eax, al                                       ;416.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;416.2
$LN1820:

;;; 	regs.b.f |= parity[*d];

        movzx     ecx, BYTE PTR [ebx]                           ;417.22
$LN1821:
        movzx     ecx, BYTE PTR ?parity@@4QBEB[ecx]             ;417.14
$LN1822:
        or        eax, ecx                                      ;417.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;417.2
$LN1823:

;;; 
;;; return *d;

        movzx     eax, BYTE PTR [ebx]                           ;419.9
        pop       ebx                                           ;419.9
        ret                                                     ;419.9
        ALIGN     4
                                ; LOE
; mark_end;
?in@@YAEGPAE@Z ENDP
.LN?in@@YAEGPAE@Z:
;?in@@YAEGPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?in@@YAEGPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_ci16@@YAXXZ
; -- Begin  ?call_ci16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_ci16@@YAXXZ	PROC NEAR PRIVATE
$B237$1:                        ; Preds $B237$0

;;; {

$LN1824:
        push      ebp                                           ;2432.1
        push      esi                                           ;2432.1
$LN1825:

;;; 	if (regs.b.f & FLAGS_CF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2433.6
$LN1826:
        test      al, 1                                         ;2433.17
$LN1827:
        jne       $B237$4       ; Prob 15%                      ;2433.2
                                ; LOE ebx esi edi
$B237$2:                        ; Preds $B237$1
$LN1828:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2443.3
$LN1829:

;;; 		regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2444.3
$LN1830:
        add       eax, 10                                       ;2443.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2443.3
$LN1831:
        add       edx, 2                                        ;2444.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2444.3
                                ; LOE ebx esi edi
$B237$3:                        ; Preds $B237$2
$LN1832:

;;; 	}
;;; }

        pop       ecx                                           ;2446.1
        pop       ebp                                           ;2446.1
        ret                                                     ;2446.1
                                ; LOE
$B237$4:                        ; Preds $B237$1                 ; Infreq
$LN1833:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2436.3
        add       eax, 17                                       ;2436.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2436.3
$LN1834:
        call      ?get_imm16@@YAGXZ                             ;2437.7
                                ; LOE eax ebx esi edi
$B237$9:                        ; Preds $B237$4                 ; Infreq
        mov       ebp, eax                                      ;2437.7
                                ; LOE ebx ebp esi edi
$B237$5:                        ; Preds $B237$9                 ; Infreq
$LN1835:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2438.8
$LN1836:
        call      ?push@@YAXG@Z                                 ;2438.3
                                ; LOE ebx ebp esi edi
$B237$6:                        ; Preds $B237$5                 ; Infreq
$LN1837:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bp          ;2439.3
        pop       ecx                                           ;2439.3
        pop       ebp                                           ;2439.3
        ret                                                     ;2439.3
        ALIGN     4
                                ; LOE ebx esi edi
; mark_end;
?call_ci16@@YAXXZ ENDP
.LN?call_ci16@@YAXXZ:
;?call_ci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_ci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_i8@@YAXXZ
; -- Begin  ?sbc_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_i8@@YAXXZ	PROC NEAR PRIVATE
$B238$1:                        ; Preds $B238$0

;;; {

$LN1838:
        push      esi                                           ;2451.1
$LN1839:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2452.2
$LN1840:

;;; 	sbc(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2453.6
        push      ecx                                           ;2453.6
$LN1841:
        add       eax, 7                                        ;2452.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2452.2
$LN1842:
        lea       edx, DWORD PTR [ecx+1]                        ;2453.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2453.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2453.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2453.6
                                ; LOE eax ebx ebp esi edi
$B238$2:                        ; Preds $B238$1
$LN1843:
        call      ?sbc@@YAXE@Z                                  ;2453.2
                                ; LOE ebx ebp esi edi
$B238$3:                        ; Preds $B238$2
$LN1844:

;;; }

        pop       ecx                                           ;2454.1
        ret                                                     ;2454.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_i8@@YAXXZ ENDP
.LN?sbc_i8@@YAXXZ:
;?sbc_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_18h@@YAXXZ
; -- Begin  ?rst_18h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_18h@@YAXXZ	PROC NEAR PRIVATE
$B239$1:                        ; Preds $B239$0

;;; {

$LN1845:
        push      esi                                           ;2457.1
$LN1846:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2458.2
$LN1847:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2459.7
$LN1848:
        add       edx, 11                                       ;2458.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2458.2
$LN1849:
        call      ?push@@YAXG@Z                                 ;2459.2
                                ; LOE ebx ebp esi edi
$B239$2:                        ; Preds $B239$1
$LN1850:

;;; 	regs.pc = 0x18;

        mov       eax, 24                                       ;2460.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2460.2
$LN1851:

;;; } 

        pop       ecx                                           ;2461.1
        ret                                                     ;2461.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_18h@@YAXXZ ENDP
.LN?rst_18h@@YAXXZ:
;?rst_18h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_18h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retpo@@YAXXZ
; -- Begin  ?retpo@@YAXXZ
; mark_begin;
       ALIGN     4

?retpo@@YAXXZ	PROC NEAR PRIVATE
$B240$1:                        ; Preds $B240$0

;;; {

$LN1852:
$LN1853:

;;; 	if (!(regs.b.f & FLAGS_PF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2465.8
$LN1854:
        test      al, 4                                         ;2465.19
$LN1855:
        je        $B240$3       ; Prob 29%                      ;2465.2
                                ; LOE ebx ebp esi edi
$B240$2:                        ; Preds $B240$1
$LN1856:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2472.3
        add       eax, 5                                        ;2472.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2472.3
        ret                                                     ;2472.3
                                ; LOE ebx ebp esi edi
$B240$3:                        ; Preds $B240$1
$LN1857:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2467.3
        add       eax, 11                                       ;2467.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2467.3
$LN1858:
        call      ?pop@@YAGXZ                                   ;2468.13
                                ; LOE eax ebx ebp esi edi
$B240$4:                        ; Preds $B240$3
$LN1859:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2468.3
                                ; LOE ebx ebp esi edi
$B240$5:                        ; Preds $B240$4

;;; 	}
;;; }

$LN1860:
        ret                                                     ;2474.1
        ALIGN     4
                                ; LOE
; mark_end;
?retpo@@YAXXZ ENDP
.LN?retpo@@YAXXZ:
;?retpo@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retpo@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop_hl@@YAXXZ
; -- Begin  ?pop_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?pop_hl@@YAXXZ	PROC NEAR PRIVATE
$B241$1:                        ; Preds $B241$0

;;; {

$LN1861:
$LN1862:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2478.2
        add       eax, 10                                       ;2478.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2478.2
$LN1863:

;;; 	regs.w.hl = pop();

        call      ?pop@@YAGXZ                                   ;2479.14
                                ; LOE eax ebx ebp esi edi
$B241$2:                        ; Preds $B241$1
$LN1864:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;2479.2

;;; }

$LN1865:
        ret                                                     ;2480.1
        ALIGN     4
                                ; LOE
; mark_end;
?pop_hl@@YAXXZ ENDP
.LN?pop_hl@@YAXXZ:
;?pop_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_poi16@@YAXXZ
; -- Begin  ?jp_poi16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_poi16@@YAXXZ	PROC NEAR PRIVATE
$B242$1:                        ; Preds $B242$0

;;; {

$LN1866:
$LN1867:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2484.2
$LN1868:

;;; 	if (!(regs.b.f & FLAGS_PF))

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2485.8
$LN1869:
        add       eax, 10                                       ;2484.2
$LN1870:
        test      dl, 4                                         ;2485.19
$LN1871:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2484.2
$LN1872:
        je        $B242$3       ; Prob 29%                      ;2485.2
                                ; LOE ebx ebp esi edi
$B242$2:                        ; Preds $B242$1
$LN1873:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2488.3
        add       eax, 2                                        ;2488.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2488.3
        ret                                                     ;2488.3
                                ; LOE ebx ebp esi edi
$B242$3:                        ; Preds $B242$1
$LN1874:
        call      ?get_imm16@@YAGXZ                             ;2486.13
                                ; LOE eax ebx ebp esi edi
$B242$4:                        ; Preds $B242$3
$LN1875:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2486.3
                                ; LOE ebx ebp esi edi
$B242$5:                        ; Preds $B242$4

;;; }

$LN1876:
        ret                                                     ;2489.1
        ALIGN     4
                                ; LOE
; mark_end;
?jp_poi16@@YAXXZ ENDP
.LN?jp_poi16@@YAXXZ:
;?jp_poi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_poi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?exhlsp@@YAXXZ
; -- Begin  ?exhlsp@@YAXXZ
; mark_begin;
       ALIGN     4

?exhlsp@@YAXXZ	PROC NEAR PRIVATE
$B243$1:                        ; Preds $B243$0

;;; {

$LN1877:
        push      edi                                           ;2492.1
        sub       esp, 8                                        ;2492.1
$LN1878:

;;; 	unsigned short hl;
;;; 	cycles_used += 19;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2494.2
        add       edx, 19                                       ;2494.2
$LN1879:

;;; 	hl = regs.w.hl;

        movzx     edi, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2495.7
$LN1880:

;;; 	regs.w.hl = peekw(regs.sp);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+8          ;2496.20
$LN1881:
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2494.2
$LN1882:
        call      ?peekw$@@YAGG@Z                               ;2496.14
                                ; LOE eax ebx ebp esi edi
$B243$2:                        ; Preds $B243$1
$LN1883:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;2496.2
$LN1884:

;;; 	pokew(regs.sp, hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+8          ;2497.8
$LN1885:
        mov       edx, edi                                      ;2497.2
        call      ?pokew@@YAXGG@Z                               ;2497.2
                                ; LOE ebx ebp esi
$B243$3:                        ; Preds $B243$2
$LN1886:

;;; }

        add       esp, 8                                        ;2498.1
        pop       edi                                           ;2498.1
        ret                                                     ;2498.1
        ALIGN     4
                                ; LOE
; mark_end;
?exhlsp@@YAXXZ ENDP
.LN?exhlsp@@YAXXZ:
;?exhlsp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?exhlsp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_poi16@@YAXXZ
; -- Begin  ?call_poi16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_poi16@@YAXXZ	PROC NEAR PRIVATE
$B244$1:                        ; Preds $B244$0

;;; {

$LN1887:
        push      edi                                           ;2501.1
        push      esi                                           ;2501.1
$LN1888:

;;; 	if (!(regs.b.f & FLAGS_PF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2502.8
$LN1889:
        test      al, 4                                         ;2502.19
$LN1890:
        je        $B244$3       ; Prob 29%                      ;2502.2
                                ; LOE ebx ebp esi
$B244$2:                        ; Preds $B244$1
$LN1891:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2512.3
$LN1892:

;;; 		regs.pc+=2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2513.3
$LN1893:
        add       eax, 10                                       ;2512.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2512.3
$LN1894:
        add       edx, 2                                        ;2513.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2513.3
        pop       ecx                                           ;2513.3
        pop       edi                                           ;2513.3
        ret                                                     ;2513.3
                                ; LOE ebx ebp esi
$B244$3:                        ; Preds $B244$1
$LN1895:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2505.3
        add       eax, 17                                       ;2505.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2505.3
$LN1896:
        call      ?get_imm16@@YAGXZ                             ;2506.7
                                ; LOE eax ebx ebp esi
$B244$9:                        ; Preds $B244$3
        mov       edi, eax                                      ;2506.7
                                ; LOE ebx ebp esi edi
$B244$4:                        ; Preds $B244$9
$LN1897:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2507.8
$LN1898:
        call      ?push@@YAXG@Z                                 ;2507.3
                                ; LOE ebx ebp esi edi
$B244$5:                        ; Preds $B244$4
$LN1899:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, di          ;2508.3
                                ; LOE ebx ebp esi
$B244$6:                        ; Preds $B244$5
$LN1900:

;;; 	}
;;; }

        pop       ecx                                           ;2515.1
        pop       edi                                           ;2515.1
        ret                                                     ;2515.1
        ALIGN     4
                                ; LOE
; mark_end;
?call_poi16@@YAXXZ ENDP
.LN?call_poi16@@YAXXZ:
;?call_poi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_poi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push_hl@@YAXXZ
; -- Begin  ?push_hl@@YAXXZ
; mark_begin;
       ALIGN     4

?push_hl@@YAXXZ	PROC NEAR PRIVATE
$B245$1:                        ; Preds $B245$0

;;; {

$LN1901:
        push      esi                                           ;2518.1
$LN1902:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2519.2
$LN1903:

;;; 	push(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2520.7
$LN1904:
        add       edx, 11                                       ;2519.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2519.2
$LN1905:
        call      ?push@@YAXG@Z                                 ;2520.2
                                ; LOE ebx ebp esi edi
$B245$2:                        ; Preds $B245$1
$LN1906:

;;; }

        pop       ecx                                           ;2521.1
        ret                                                     ;2521.1
        ALIGN     4
                                ; LOE
; mark_end;
?push_hl@@YAXXZ ENDP
.LN?push_hl@@YAXXZ:
;?push_hl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push_hl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_i8@@YAXXZ
; -- Begin  ?and_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?and_i8@@YAXXZ	PROC NEAR PRIVATE
$B246$1:                        ; Preds $B246$0

;;; {

$LN1907:
        push      esi                                           ;2524.1
$LN1908:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2525.2
$LN1909:

;;; 	and(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2526.6
        push      ecx                                           ;2526.6
$LN1910:
        add       eax, 7                                        ;2525.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2525.2
$LN1911:
        lea       edx, DWORD PTR [ecx+1]                        ;2526.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2526.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2526.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2526.6
                                ; LOE eax ebx ebp esi edi
$B246$2:                        ; Preds $B246$1
$LN1912:
        call      ?and@@YAXE@Z                                  ;2526.2
                                ; LOE ebx ebp esi edi
$B246$3:                        ; Preds $B246$2
$LN1913:

;;; }

        pop       ecx                                           ;2527.1
        ret                                                     ;2527.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_i8@@YAXXZ ENDP
.LN?and_i8@@YAXXZ:
;?and_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_20h@@YAXXZ
; -- Begin  ?rst_20h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_20h@@YAXXZ	PROC NEAR PRIVATE
$B247$1:                        ; Preds $B247$0

;;; {

$LN1914:
        push      esi                                           ;2530.1
$LN1915:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2531.2
$LN1916:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2532.7
$LN1917:
        add       edx, 11                                       ;2531.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2531.2
$LN1918:
        call      ?push@@YAXG@Z                                 ;2532.2
                                ; LOE ebx ebp esi edi
$B247$2:                        ; Preds $B247$1
$LN1919:

;;; 	regs.pc = 0x20;

        mov       eax, 32                                       ;2533.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2533.2
$LN1920:

;;; } 

        pop       ecx                                           ;2534.1
        ret                                                     ;2534.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_20h@@YAXXZ ENDP
.LN?rst_20h@@YAXXZ:
;?rst_20h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_20h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retpe@@YAXXZ
; -- Begin  ?retpe@@YAXXZ
; mark_begin;
       ALIGN     4

?retpe@@YAXXZ	PROC NEAR PRIVATE
$B248$1:                        ; Preds $B248$0

;;; {

$LN1921:
$LN1922:

;;; 	if (regs.b.f & FLAGS_PF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2538.6
$LN1923:
        test      al, 4                                         ;2538.17
$LN1924:
        jne       $B248$4       ; Prob 15%                      ;2538.2
                                ; LOE ebx ebp esi edi
$B248$2:                        ; Preds $B248$1
$LN1925:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2545.3
        add       eax, 5                                        ;2545.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2545.3
                                ; LOE ebx ebp esi edi
$B248$3:                        ; Preds $B248$2

;;; 	}
;;; }

$LN1926:
        ret                                                     ;2547.1
                                ; LOE
$B248$4:                        ; Preds $B248$1                 ; Infreq
$LN1927:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2540.3
        add       eax, 11                                       ;2540.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2540.3
$LN1928:
        call      ?pop@@YAGXZ                                   ;2541.13
                                ; LOE eax ebx ebp esi edi
$B248$5:                        ; Preds $B248$4                 ; Infreq
$LN1929:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2541.3
        ret                                                     ;2541.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?retpe@@YAXXZ ENDP
.LN?retpe@@YAXXZ:
;?retpe@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retpe@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_pchl@@YAXXZ
; -- Begin  ?ld_pchl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_pchl@@YAXXZ	PROC NEAR PRIVATE
$B249$1:                        ; Preds $B249$0

;;; {

$LN1930:
$LN1931:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2551.2
$LN1932:

;;; 	regs.pc = regs.w.hl;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2552.12
$LN1933:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2552.2
$LN1934:
        add       eax, 4                                        ;2551.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2551.2

;;; }

$LN1935:
        ret                                                     ;2553.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_pchl@@YAXXZ ENDP
.LN?ld_pchl@@YAXXZ:
;?ld_pchl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_pchl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_pei16@@YAXXZ
; -- Begin  ?jp_pei16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_pei16@@YAXXZ	PROC NEAR PRIVATE
$B250$1:                        ; Preds $B250$0

;;; {

$LN1936:
$LN1937:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2557.2
$LN1938:

;;; 	if (regs.b.f & FLAGS_PF)

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2558.6
$LN1939:
        add       eax, 10                                       ;2557.2
$LN1940:
        test      dl, 4                                         ;2558.17
$LN1941:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2557.2
$LN1942:
        jne       $B250$4       ; Prob 15%                      ;2558.2
                                ; LOE ebx ebp esi edi
$B250$2:                        ; Preds $B250$1
$LN1943:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc+=2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2561.3
        add       eax, 2                                        ;2561.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2561.3
                                ; LOE ebx ebp esi edi
$B250$3:                        ; Preds $B250$2

;;; }

$LN1944:
        ret                                                     ;2562.1
                                ; LOE
$B250$4:                        ; Preds $B250$1                 ; Infreq
$LN1945:
        call      ?get_imm16@@YAGXZ                             ;2559.13
                                ; LOE eax ebx ebp esi edi
$B250$5:                        ; Preds $B250$4                 ; Infreq
$LN1946:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2559.3
        ret                                                     ;2559.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jp_pei16@@YAXXZ ENDP
.LN?jp_pei16@@YAXXZ:
;?jp_pei16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_pei16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_pei16@@YAXXZ
; -- Begin  ?call_pei16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_pei16@@YAXXZ	PROC NEAR PRIVATE
$B251$1:                        ; Preds $B251$0

;;; {

$LN1947:
        push      ebp                                           ;2574.1
        push      esi                                           ;2574.1
$LN1948:

;;; 	if (regs.b.f & FLAGS_PF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2575.6
$LN1949:
        test      al, 4                                         ;2575.17
$LN1950:
        jne       $B251$4       ; Prob 15%                      ;2575.2
                                ; LOE ebx esi edi
$B251$2:                        ; Preds $B251$1
$LN1951:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2585.3
$LN1952:

;;; 		regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2586.3
$LN1953:
        add       eax, 10                                       ;2585.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2585.3
$LN1954:
        add       edx, 2                                        ;2586.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2586.3
                                ; LOE ebx esi edi
$B251$3:                        ; Preds $B251$2
$LN1955:

;;; 	}
;;; }

        pop       ecx                                           ;2588.1
        pop       ebp                                           ;2588.1
        ret                                                     ;2588.1
                                ; LOE
$B251$4:                        ; Preds $B251$1                 ; Infreq
$LN1956:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2578.3
        add       eax, 17                                       ;2578.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2578.3
$LN1957:
        call      ?get_imm16@@YAGXZ                             ;2579.7
                                ; LOE eax ebx esi edi
$B251$9:                        ; Preds $B251$4                 ; Infreq
        mov       ebp, eax                                      ;2579.7
                                ; LOE ebx ebp esi edi
$B251$5:                        ; Preds $B251$9                 ; Infreq
$LN1958:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2580.8
$LN1959:
        call      ?push@@YAXG@Z                                 ;2580.3
                                ; LOE ebx ebp esi edi
$B251$6:                        ; Preds $B251$5                 ; Infreq
$LN1960:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bp          ;2581.3
        pop       ecx                                           ;2581.3
        pop       ebp                                           ;2581.3
        ret                                                     ;2581.3
        ALIGN     4
                                ; LOE ebx esi edi
; mark_end;
?call_pei16@@YAXXZ ENDP
.LN?call_pei16@@YAXXZ:
;?call_pei16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_pei16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pfx_ed@@YAXXZ
; -- Begin  ?pfx_ed@@YAXXZ
; mark_begin;
       ALIGN     4

?pfx_ed@@YAXXZ	PROC NEAR PRIVATE
$B252$1:                        ; Preds $B252$0

;;; {

$LN1961:
        push      ebx                                           ;2591.1
        sub       esp, 12                                       ;2591.1
$LN1962:

;;; 	unsigned char i;
;;; 	unsigned char *r;
;;; 	unsigned short *rr;
;;; 
;;; 	incr();

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;2596.2
        mov       eax, edx                                      ;2596.2
        and       eax, -128                                     ;2596.2
        add       edx, 1                                        ;2596.2
        and       edx, 127                                      ;2596.2
        or        edx, eax                                      ;2596.2
$LN1963:

;;; 
;;; 	i = get_imm8();

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2598.6
$LN1964:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, dl          ;2596.2
$LN1965:
        push      eax                                           ;2598.6
        lea       ecx, DWORD PTR [eax+1]                        ;2598.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, cx          ;2598.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2598.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2598.6
                                ; LOE eax ebp esi edi
$B252$227:                      ; Preds $B252$1
        mov       ebx, eax                                      ;2598.6
                                ; LOE ebx ebp esi edi
$B252$2:                        ; Preds $B252$227
        push      ebx                                           ;2598.6
        push      2                                             ;2598.6
$LN1966:

;;; 
;;; 	do_stats(CS_ED, i);

        call      ?do_stats@@YAXHE@Z                            ;2600.2
                                ; LOE ebx ebp esi edi
$B252$228:                      ; Preds $B252$2
        add       esp, 8                                        ;2600.2
                                ; LOE ebx ebp esi edi
$B252$3:                        ; Preds $B252$228
$LN1967:

;;; 
;;; 	if (i >= 64 && i < 128)

        movzx     ebx, bl                                       ;2602.6
$LN1968:
        cmp       ebx, 64                                       ;2602.2
        jl        $B252$140     ; Prob 50%                      ;2602.2
                                ; LOE ebx ebp esi edi
$B252$4:                        ; Preds $B252$3
        cmp       ebx, 128                                      ;2602.2
        jge       $B252$140     ; Prob 50%                      ;2602.2
                                ; LOE ebx ebp esi edi
$B252$5:                        ; Preds $B252$4
$LN1969:

;;; 	{
;;; 		i-=64;

        add       ebx, -64                                      ;2604.3
        movzx     eax, bl                                       ;2604.3
$LN1970:

;;; 		switch (i&7)

        mov       edx, eax                                      ;2605.13
        and       edx, 7                                        ;2605.13
$LN1971:
        cmp       edx, 7                                        ;2605.3
        ja        $B252$193     ; Prob 50%                      ;2605.3
                                ; LOE eax edx ebp esi edi
$B252$6:                        ; Preds $B252$5
        mov       edx, DWORD PTR $$1$$TPKT$286_4$0$285[0+edx*4] ;2605.3
        jmp       edx                                           ;2605.3
                                ; LOE eax ebp esi edi
$$1$286_4$TAG$7$0$285::
$B252$8:                        ; Preds $B252$6
$LN1972:

;;; 		{
;;; 			case 0:	//in R,(c)
;;; 				{
;;; 				unsigned char zero=0;
;;; 				switch (i>>3)
;;; 				{
;;; 					case 0:	r = &regs.b.b; break;
;;; 					case 1:	r = &regs.b.c; break;
;;; 					case 2:	r = &regs.b.d; break;
;;; 					case 3:	r = &regs.b.e; break;
;;; 					case 4:	r = &regs.b.h; break;
;;; 					case 5:	r = &regs.b.l; break;
;;; 					case 6:	r = &zero; break;
;;; 					case 7:	r = &regs.b.a; break;
;;; 				}
;;; 				cycles_used += 12;
;;; 				tape_cycles_adjust = 8;
;;; 				in(regs.w.bc, r);
;;; 				}
;;; 				break;
;;; 			case 1: //out (c),R
;;; 				{
;;; 				static const unsigned char zero=0;
;;; 				switch (i>>3)
;;; 				{
;;; 					case 0:	r = &regs.b.b; break;
;;; 					case 1:	r = &regs.b.c; break;
;;; 					case 2:	r = &regs.b.d; break;
;;; 					case 3:	r = &regs.b.e; break;
;;; 					case 4:	r = &regs.b.h; break;
;;; 					case 5:	r = &regs.b.l; break;
;;; 					case 6:	r = (unsigned char *)&zero; break;
;;; 					case 7:	r = &regs.b.a; break;
;;; 				}
;;; 				cycles_used += 12;
;;; 				out(regs.w.bc, *r);
;;; 				}
;;; 				break;
;;; 			case 2: //sbc hl,RR
;;; 				switch (i>>3)
;;; 				{
;;; 					case 0:
;;; 					case 1:	rr = &regs.w.bc; break;
;;; 					case 2:
;;; 					case 3:	rr = &regs.w.de; break;
;;; 					case 4:
;;; 					case 5:	rr = &regs.w.hl; break;
;;; 					case 6:
;;; 					case 7:	rr = &regs.sp; break;
;;; 				}
;;; 				cycles_used += 15;
;;; 				if (((i-2)>>3)&1)
;;; 					adc16(&regs.w.hl, rr);
;;; 				else
;;; 					sbc16(&regs.w.hl, rr);
;;; 				break;
;;; 
;;; 			case 3: //ld RR,(i16) or ld (i16),RR
;;; 				
;;; 				switch (i>>3)
;;; 				{
;;; 					case 0:
;;; 					case 1:
;;; 						cycles_used += 20;
;;; 						rr = &regs.w.bc;
;;; 						break;
;;; 					case 2:
;;; 					case 3:
;;; 						cycles_used += 20;
;;; 						rr = &regs.w.de;
;;; 						break;
;;; 					case 4:
;;; 					case 5:
;;; 						cycles_used += 16;
;;; 						rr = &regs.w.hl;
;;; 						break;
;;; 					case 6:
;;; 					case 7:
;;; 						cycles_used += 20;
;;; 						rr = &regs.sp;
;;; 						break;
;;; 				}
;;; 				if (((i-3)>>3)&1)
;;; 				{
;;; 					*rr = peekw(get_imm16());
;;; 				}
;;; 				else
;;; 				{
;;; 					pokew(get_imm16(), *rr);
;;; 				}
;;; 				break;
;;; 
;;; 			case 4: //neg
;;; 				cycles_used += 8;
;;; 				//incremented in neg()
;;; 				if (((i-4)>>3) == 0)
;;; 					neg();
;;; 				else
;;; 				{
;;; 					neg();//undocumented
;;; 				}
;;; 				break;
;;; 
;;; 			case 5: //retX
;;; 				cycles_used += 14;
;;; 				if (((i-5)>>3) == 0)
;;; 					retn();
;;; 				else if (((i-5)>>3) == 1)
;;; 					reti();
;;; 				else
;;; 				{
;;; 					//undocumented
;;; 					//if (((i-5)>>3)&1)
;;; 					//	reti();
;;; 					//else
;;; 						retn();
;;; 				}
;;; 				break;
;;; 
;;; 			case 6: //im N
;;; 				
;;; 				if (((i-6)>>3) == 0)
;;; 				{	im(0); cycles_used += 13;}
;;; 				else if (((i-5)>>3) == 2)
;;; 				{	im(1); cycles_used += 13;}
;;; 				else if (((i-5)>>3) == 3)
;;; 				{	im(2); cycles_used += 19;}
;;; 				else
;;; 				{
;;; 					//crazy people, undocumented
;;; 					switch ((i-6)>>3)
;;; 					{
;;; 						case 1:
;;; 						case 4:
;;; 						case 5:
;;; 							im(0); cycles_used += 13; break;
;;; 						case 6:
;;; 							im(1); cycles_used += 13; break;
;;; 						case 7:
;;; 							im(2); cycles_used += 19; break;
;;; 					}
;;; 				}
;;; 				break;
;;; 
;;; 			case 7: //ld R,R
;;; 				switch ((i-7)>>3)

        add       eax, -7                                       ;2751.16
$LN1973:
        sar       eax, 3                                        ;2751.20
$LN1974:
        test      eax, eax                                      ;2751.5
        je        $B252$200     ; Prob 14%                      ;2751.5
                                ; LOE eax ebp esi edi
$B252$9:                        ; Preds $B252$8
        cmp       eax, 1                                        ;2751.5
        je        $B252$199     ; Prob 16%                      ;2751.5
                                ; LOE eax ebp esi edi
$B252$10:                       ; Preds $B252$9
        cmp       eax, 2                                        ;2751.5
        je        $B252$194     ; Prob 20%                      ;2751.5
                                ; LOE eax ebp esi edi
$B252$11:                       ; Preds $B252$10
        cmp       eax, 3                                        ;2751.5
        je        $B252$30      ; Prob 25%                      ;2751.5
                                ; LOE eax ebp esi edi
$B252$12:                       ; Preds $B252$11
        cmp       eax, 4                                        ;2751.5
        jne       $B252$20      ; Prob 67%                      ;2751.5
                                ; LOE eax ebp esi edi
$B252$13:                       ; Preds $B252$12
$LN1975:

;;; 				{
;;; 					case 0://ld i,a
;;; 						cycles_used += 9;
;;; 						regs.i = regs.b.a;
;;; 						break;
;;; 					case 1://ld r,a
;;; 						cycles_used += 9;
;;; 						setr(regs.b.a);
;;; 						break;
;;; 					case 2://ld a,i
;;; 						cycles_used += 9;
;;; 						regs.b.a = regs.i;
;;; 						regs.b.f &= FLAGS_CF;
;;; 						regs.b.f = regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
;;; 						if (!regs.b.a)
;;; 							regs.b.f |= FLAGS_ZF;
;;; 						if (regs.iff2)
;;; 							regs.b.f |= FLAGS_PF;
;;; 						break;
;;; 					case 3://ld a,r
;;; 						cycles_used += 9;
;;; 						regs.b.a = getr();
;;; 						regs.b.f &= FLAGS_CF;
;;; 						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);
;;; 						if (!regs.b.a)
;;; 							regs.b.f |= FLAGS_ZF;
;;; 						if (regs.iff2)
;;; 							regs.b.f |= FLAGS_PF;
;;; 						break;
;;; 					case 4:
;;; 						//rrd
;;; 						{
;;; 						unsigned char c;
;;; 						unsigned char v;
;;; 
;;; 						cycles_used += 18;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2787.7
$LN1976:

;;; 						regs.b.f &= FLAGS_CF;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2788.7
$LN1977:

;;; 
;;; 						c = machine->peek(regs.w.hl);

        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2790.25
$LN1978:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2790.20
$LN1979:
        add       eax, 18                                       ;2787.7
$LN1980:
        and       edx, 1                                        ;2788.7
$LN1981:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2787.7
$LN1982:
        push      ebx                                           ;2790.25
$LN1983:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2788.7
$LN1984:
        call      ?peek@MACHINE@@QAEEG@Z                        ;2790.20
                                ; LOE eax ebp esi edi
$B252$14:                       ; Preds $B252$13
$LN1985:

;;; 						v = (c>>4)|(regs.b.a<<4);

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2791.19
$LN1986:
        movzx     eax, al                                       ;2791.12
$LN1987:
        mov       ecx, eax                                      ;2791.15
        sar       ecx, 4                                        ;2791.15
$LN1988:
        mov       ebx, edx                                      ;2791.29
        shl       ebx, 4                                        ;2791.29
        or        ecx, ebx                                      ;2791.29
        movzx     ecx, cl                                       ;2791.29
$LN1989:
        push      ecx                                           ;2791.7
$LN1990:

;;; 						regs.b.a = (regs.b.a&0xf0)|(c&0xf);

        and       edx, -16                                      ;2792.28
$LN1991:
        and       eax, 15                                       ;2792.37
$LN1992:

;;; 
;;; 						machine->poke(regs.w.hl, v);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2794.16
$LN1993:
        or        edx, eax                                      ;2792.37
$LN1994:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2794.21
$LN1995:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;2792.7
$LN1996:
        push      eax                                           ;2791.7
$LN1997:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;2794.16
                                ; LOE ebp esi edi
$B252$15:                       ; Preds $B252$14
$LN1998:

;;; 
;;; 						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2796.19
$LN1999:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2796.7
$LN2000:
        mov       eax, ecx                                      ;2796.28
        and       eax, -88                                      ;2796.28
$LN2001:
        or        edx, eax                                      ;2796.7
        movzx     edx, dl                                       ;2796.7
$LN2002:

;;; 						if (!regs.b.a)

        test      ecx, ecx                                      ;2797.7
        jne       $B252$17      ; Prob 50%                      ;2797.7
                                ; LOE edx ebp esi edi
$B252$16:                       ; Preds $B252$15
$LN2003:

;;; 							regs.b.f |= FLAGS_ZF;

        or        edx, 64                                       ;2798.8
                                ; LOE edx ebp esi edi
$B252$17:                       ; Preds $B252$16 $B252$15
$LN2004:

;;; 						if (regs.iff2)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+16         ;2799.11
$LN2005:
        test      eax, eax                                      ;2799.7
        je        $B252$19      ; Prob 50%                      ;2799.7
                                ; LOE edx ebp esi edi
$B252$18:                       ; Preds $B252$17
$LN2006:

;;; 							regs.b.f |= FLAGS_PF;

        or        edx, -252                                     ;2800.8
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2800.8
        add       esp, 12                                       ;2800.8
        pop       ebx                                           ;2800.8
        ret                                                     ;2800.8
                                ; LOE ebp esi edi
$B252$19:                       ; Preds $B252$17
$LN2007:

;;; 						}
;;; 						break;
;;; 					case 5:
;;; 						//rld
;;; 						{
;;; 						unsigned char c;
;;; 						unsigned char v;
;;; 
;;; 						cycles_used += 18;
;;; 						regs.b.f &= FLAGS_CF;

        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2810.7
        add       esp, 12                                       ;2810.7
        pop       ebx                                           ;2810.7
        ret                                                     ;2810.7
                                ; LOE ebp esi edi
$B252$20:                       ; Preds $B252$12
$LN2008:
        cmp       eax, 5                                        ;2751.5
        jne       $B252$28      ; Prob 50%                      ;2751.5
                                ; LOE ebp esi edi
$B252$21:                       ; Preds $B252$20
$LN2009:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2809.7
$LN2010:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2810.7
$LN2011:

;;; 
;;; 						c = machine->peek(regs.w.hl);

        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2812.25
$LN2012:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2812.20
$LN2013:
        add       eax, 18                                       ;2809.7
$LN2014:
        and       edx, 1                                        ;2810.7
$LN2015:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2809.7
$LN2016:
        push      ebx                                           ;2812.25
$LN2017:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2810.7
$LN2018:
        call      ?peek@MACHINE@@QAEEG@Z                        ;2812.20
                                ; LOE eax ebp esi edi
$B252$22:                       ; Preds $B252$21
$LN2019:

;;; 						v = (c<<4)|(regs.b.a &0xf);

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2813.19
$LN2020:
        movzx     eax, al                                       ;2813.12
$LN2021:
        mov       ecx, eax                                      ;2813.15
        shl       ecx, 4                                        ;2813.15
$LN2022:
        mov       ebx, edx                                      ;2813.29
        and       ebx, 15                                       ;2813.29
        or        ecx, ebx                                      ;2813.29
        movzx     ecx, cl                                       ;2813.29
$LN2023:
        push      ecx                                           ;2813.7
$LN2024:

;;; 						regs.b.a = (regs.b.a & 0xf0)|(c>>4);

        and       edx, -16                                      ;2814.30
$LN2025:
        sar       eax, 4                                        ;2814.40
$LN2026:

;;; 
;;; 						machine->poke(regs.w.hl, v);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2816.16
$LN2027:
        or        edx, eax                                      ;2814.40
$LN2028:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2816.21
$LN2029:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;2814.7
$LN2030:
        push      eax                                           ;2813.7
$LN2031:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;2816.16
                                ; LOE ebp esi edi
$B252$23:                       ; Preds $B252$22
$LN2032:

;;; 
;;; 						regs.b.f |= regs.b.a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2818.19
$LN2033:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2818.7
$LN2034:
        mov       eax, ecx                                      ;2818.28
        and       eax, -88                                      ;2818.28
$LN2035:
        or        edx, eax                                      ;2818.7
        movzx     edx, dl                                       ;2818.7
$LN2036:

;;; 						if (!regs.b.a)

        test      ecx, ecx                                      ;2819.7
        jne       $B252$25      ; Prob 50%                      ;2819.7
                                ; LOE edx ebp esi edi
$B252$24:                       ; Preds $B252$23
$LN2037:

;;; 							regs.b.f |= FLAGS_ZF;

        or        edx, 64                                       ;2820.8
                                ; LOE edx ebp esi edi
$B252$25:                       ; Preds $B252$24 $B252$23
$LN2038:

;;; 						if (regs.iff2)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+16         ;2821.11
$LN2039:
        test      eax, eax                                      ;2821.7
        je        $B252$27      ; Prob 50%                      ;2821.7
                                ; LOE edx ebp esi edi
$B252$26:                       ; Preds $B252$25
$LN2040:

;;; 							regs.b.f |= FLAGS_PF;

        or        edx, -252                                     ;2822.8
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2822.8
        add       esp, 12                                       ;2822.8
        pop       ebx                                           ;2822.8
        ret                                                     ;2822.8
                                ; LOE ebp esi edi
$B252$27:                       ; Preds $B252$25
$LN2041:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2810.7
        add       esp, 12                                       ;2810.7
        pop       ebx                                           ;2810.7
        ret                                                     ;2810.7
                                ; LOE ebp esi edi
$B252$28:                       ; Preds $B252$20
$LN2042:

;;; 						}
;;; 						break;
;;; 					default:
;;; 						//possibly 6==ld i,i   7==ld r,r
;;; 						nop();

        call      ?nop@@YAXXZ                                   ;2827.7
                                ; LOE ebp esi edi
$B252$29:                       ; Preds $B252$28
$LN2043:

;;; 						nop();

        call      ?nop@@YAXXZ                                   ;2828.7
        add       esp, 12                                       ;2828.7
        pop       ebx                                           ;2828.7
        ret                                                     ;2828.7
                                ; LOE ebp esi edi
$B252$30:                       ; Preds $B252$11
$LN2044:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2772.7
$LN2045:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;2773.18
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+14         ;2773.18
$LN2046:
        add       eax, 9                                        ;2772.7
$LN2047:
        and       ecx, 127                                      ;2773.18
        or        ecx, edx                                      ;2773.18
$LN2048:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2772.7
$LN2049:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2774.7
$LN2050:
        movzx     ecx, cl                                       ;2773.18
$LN2051:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, cl           ;2773.7
$LN2052:
        and       eax, 1                                        ;2774.7
$LN2053:
        mov       ebx, ecx                                      ;2775.28
        and       ebx, -88                                      ;2775.28
$LN2054:
        or        eax, ebx                                      ;2775.7
        movzx     eax, al                                       ;2775.7
$LN2055:
        test      ecx, ecx                                      ;2776.7
        jne       $B252$32      ; Prob 50%                      ;2776.7
                                ; LOE eax ebp esi edi
$B252$31:                       ; Preds $B252$30
$LN2056:
        or        eax, 64                                       ;2777.8
                                ; LOE eax ebp esi edi
$B252$32:                       ; Preds $B252$31 $B252$30
$LN2057:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+16         ;2778.11
$LN2058:
        test      edx, edx                                      ;2778.7
        je        $B252$34      ; Prob 50%                      ;2778.7
                                ; LOE eax ebp esi edi
$B252$33:                       ; Preds $B252$32
$LN2059:
        or        eax, -252                                     ;2779.8
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;2779.8
        add       esp, 12                                       ;2779.8
        pop       ebx                                           ;2779.8
        ret                                                     ;2779.8
                                ; LOE ebp esi edi
$B252$34:                       ; Preds $B252$32
$LN2060:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;2810.7
        add       esp, 12                                       ;2810.7
        pop       ebx                                           ;2810.7
        ret                                                     ;2810.7
                                ; LOE ebp esi edi
$$1$286_4$TAG$6$0$285::
$B252$36:                       ; Preds $B252$6
$LN2061:
        lea       edx, DWORD PTR [eax-6]                        ;2727.13
$LN2062:
        sar       edx, 3                                        ;2727.17
$LN2063:
        test      edx, edx                                      ;2727.5
        je        $B252$47      ; Prob 22%                      ;2727.5
                                ; LOE eax edx ebp esi edi
$B252$37:                       ; Preds $B252$36
$LN2064:
        add       eax, -5                                       ;2729.18
$LN2065:
        sar       eax, 3                                        ;2729.22
$LN2066:
        cmp       eax, 2                                        ;2729.10
        je        $B252$202     ; Prob 5%                       ;2729.10
                                ; LOE eax edx ebp esi edi
$B252$38:                       ; Preds $B252$37
$LN2067:
        cmp       eax, 3                                        ;2731.10
        je        $B252$201     ; Prob 5%                       ;2731.10
                                ; LOE edx ebp esi edi
$B252$39:                       ; Preds $B252$38
$LN2068:
        cmp       edx, 1                                        ;2736.6
        je        $B252$46      ; Prob 20%                      ;2736.6
                                ; LOE edx ebp esi edi
$B252$40:                       ; Preds $B252$39
        cmp       edx, 4                                        ;2736.6
        jl        $B252$193     ; Prob 75%                      ;2736.6
                                ; LOE edx ebp esi edi
$B252$41:                       ; Preds $B252$40
        cmp       edx, 5                                        ;2736.6
        jle       $B252$46      ; Prob 22%                      ;2736.6
                                ; LOE edx ebp esi edi
$B252$42:                       ; Preds $B252$41
        cmp       edx, 6                                        ;2736.6
        jne       $B252$44      ; Prob 67%                      ;2736.6
                                ; LOE edx ebp esi edi
$B252$43:                       ; Preds $B252$42
$LN2069:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2743.15
$LN2070:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 1           ;2743.8
$LN2071:
        add       eax, 13                                       ;2743.15
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2743.15
        add       esp, 12                                       ;2743.15
        pop       ebx                                           ;2743.15
        ret                                                     ;2743.15
                                ; LOE ebp esi edi
$B252$44:                       ; Preds $B252$42
$LN2072:
        cmp       edx, 7                                        ;2736.6
        jne       $B252$193     ; Prob 50%                      ;2736.6
                                ; LOE ebp esi edi
$B252$45:                       ; Preds $B252$44
$LN2073:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2745.15
$LN2074:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 2           ;2745.8
$LN2075:
        add       eax, 19                                       ;2745.15
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2745.15
        add       esp, 12                                       ;2745.15
        pop       ebx                                           ;2745.15
        ret                                                     ;2745.15
                                ; LOE ebp esi edi
$B252$46:                       ; Preds $B252$39 $B252$41
$LN2076:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2741.15
$LN2077:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 0           ;2741.8
$LN2078:
        add       eax, 13                                       ;2741.15
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2741.15
        add       esp, 12                                       ;2741.15
        pop       ebx                                           ;2741.15
        ret                                                     ;2741.15
                                ; LOE ebp esi edi
$B252$47:                       ; Preds $B252$36
$LN2079:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2728.14
$LN2080:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 0           ;2728.7
$LN2081:
        add       eax, 13                                       ;2728.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2728.14
        add       esp, 12                                       ;2728.14
        pop       ebx                                           ;2728.14
        ret                                                     ;2728.14
                                ; LOE ebp esi edi
$$1$286_4$TAG$5$0$285::
$B252$49:                       ; Preds $B252$6
$LN2082:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2710.5
        add       edx, 14                                       ;2710.5
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2710.5
$LN2083:
        add       eax, -5                                       ;2711.13
$LN2084:
        sar       eax, 3                                        ;2711.17
$LN2085:
        test      eax, eax                                      ;2711.5
        je        $B252$52      ; Prob 22%                      ;2711.5
                                ; LOE eax ebp esi edi
$B252$50:                       ; Preds $B252$49
$LN2086:
        cmp       eax, 1                                        ;2713.10
        je        $B252$203     ; Prob 16%                      ;2713.10
                                ; LOE ebp esi edi
$B252$51:                       ; Preds $B252$50
$LN2087:
        call      ?retn@@YAXXZ                                  ;2721.7
        add       esp, 12                                       ;2721.7
        pop       ebx                                           ;2721.7
        ret                                                     ;2721.7
                                ; LOE ebp esi edi
$B252$52:                       ; Preds $B252$49
$LN2088:
        call      ?retn@@YAXXZ                                  ;2712.6
        add       esp, 12                                       ;2712.6
        pop       ebx                                           ;2712.6
        ret                                                     ;2712.6
                                ; LOE ebp esi edi
$$1$286_4$TAG$4$0$285::
$B252$54:                       ; Preds $B252$6
$LN2089:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2699.5
        add       edx, 8                                        ;2699.5
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2699.5
$LN2090:
        add       eax, -4                                       ;2701.13
$LN2091:
        test      eax, -8                                       ;2701.17
$LN2092:
        jne       $B252$56      ; Prob 50%                      ;2701.5
                                ; LOE ebp esi edi
$B252$55:                       ; Preds $B252$54
$LN2093:
        call      ?neg@@YAXXZ                                   ;2702.6
        add       esp, 12                                       ;2702.6
        pop       ebx                                           ;2702.6
        ret                                                     ;2702.6
                                ; LOE ebp esi edi
$B252$56:                       ; Preds $B252$54
$LN2094:
        call      ?neg@@YAXXZ                                   ;2705.6
        add       esp, 12                                       ;2705.6
        pop       ebx                                           ;2705.6
        ret                                                     ;2705.6
                                ; LOE ebp esi edi
$$1$286_4$TAG$3$0$285::
$B252$58:                       ; Preds $B252$6
$LN2095:
        mov       edx, eax                                      ;2665.16
        sar       edx, 3                                        ;2665.16
$LN2096:
        cmp       edx, 7                                        ;2665.5
        ja        $B252$72      ; Prob 50%                      ;2665.5
                                ; LOE eax edx ebp esi edi
$B252$59:                       ; Preds $B252$58
        mov       edx, DWORD PTR $$1$$TPKT$286_3$0$285[0+edx*4] ;2665.5
        jmp       edx                                           ;2665.5
                                ; LOE eax ebp esi edi
$$1$286_3$TAG$7$0$285::
$$1$286_3$TAG$6$0$285::
$B252$62:                       ; Preds $B252$59 $B252$59
$LN2097:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2684.7
        add       edx, 20                                       ;2684.7
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2684.7
$LN2098:
        mov       ebx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+8      ;2685.13
        jmp       $B252$73      ; Prob 100%                     ;2685.13
                                ; LOE eax ebx ebp esi edi
$$1$286_3$TAG$5$0$285::
$$1$286_3$TAG$4$0$285::
$B252$65:                       ; Preds $B252$59 $B252$59
$LN2099:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2679.7
        add       edx, 16                                       ;2679.7
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2679.7
$LN2100:
        mov       ebx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2680.13
        jmp       $B252$73      ; Prob 100%                     ;2680.13
                                ; LOE eax ebx ebp esi edi
$$1$286_3$TAG$3$0$285::
$$1$286_3$TAG$2$0$285::
$B252$68:                       ; Preds $B252$59 $B252$59
$LN2101:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2674.7
        add       edx, 20                                       ;2674.7
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2674.7
$LN2102:
        mov       ebx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2675.13
        jmp       $B252$73      ; Prob 100%                     ;2675.13
                                ; LOE eax ebx ebp esi edi
$$1$286_3$TAG$1$0$285::
$$1$286_3$TAG$0$0$285::
$B252$71:                       ; Preds $B252$59 $B252$59
$LN2103:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2669.7
        add       edx, 20                                       ;2669.7
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2669.7
$LN2104:
        mov       ebx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2670.13
        jmp       $B252$73      ; Prob 100%                     ;2670.13
                                ; LOE eax ebx ebp esi edi
$B252$72:                       ; Preds $B252$58
        xor       ebx, ebx                                      ;
                                ; LOE eax ebx ebp esi edi
$B252$73:                       ; Preds $B252$62 $B252$65 $B252$68 $B252$71 $B252$72
                                ;      
$LN2105:
        add       eax, -3                                       ;2688.13
$LN2106:
        test      al, 8                                         ;2688.20
$LN2107:
        je        $B252$77      ; Prob 60%                      ;2688.5
                                ; LOE ebx ebp esi edi
$B252$74:                       ; Preds $B252$73
$LN2108:
        call      ?get_imm16@@YAGXZ                             ;2690.18
                                ; LOE eax ebx ebp esi edi
$B252$75:                       ; Preds $B252$74
$LN2109:
        call      ?peekw$@@YAGG@Z                               ;2690.12
                                ; LOE eax ebx ebp esi edi
$B252$76:                       ; Preds $B252$75
$LN2110:
        mov       WORD PTR [ebx], ax                            ;2690.6
        add       esp, 12                                       ;2690.6
        pop       ebx                                           ;2690.6
        ret                                                     ;2690.6
                                ; LOE ebp esi edi
$B252$77:                       ; Preds $B252$73
$LN2111:
        call      ?get_imm16@@YAGXZ                             ;2694.12
                                ; LOE eax ebx ebp esi edi
$B252$78:                       ; Preds $B252$77
$LN2112:
        movzx     edx, WORD PTR [ebx]                           ;2694.26
$LN2113:
        call      ?pokew@@YAXGG@Z                               ;2694.6
        add       esp, 12                                       ;2694.6
        pop       ebx                                           ;2694.6
        ret                                                     ;2694.6
                                ; LOE ebp esi edi
$$1$286_4$TAG$2$0$285::
$B252$80:                       ; Preds $B252$6
$LN2114:
        mov       edx, eax                                      ;2645.16
        sar       edx, 3                                        ;2645.16
$LN2115:
        cmp       edx, 7                                        ;2645.5
        ja        $B252$94      ; Prob 50%                      ;2645.5
                                ; LOE eax edx ebp esi edi
$B252$81:                       ; Preds $B252$80
        mov       edx, DWORD PTR $$1$$TPKT$286_2$0$285[0+edx*4] ;2645.5
        jmp       edx                                           ;2645.5
                                ; LOE eax ebp esi edi
$$1$286_2$TAG$7$0$285::
$$1$286_2$TAG$6$0$285::
$B252$84:                       ; Preds $B252$81 $B252$81
$LN2116:
        mov       ecx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+8      ;2654.20
        jmp       $B252$95      ; Prob 100%                     ;2654.20
                                ; LOE eax ecx ebp esi edi
$$1$286_2$TAG$5$0$285::
$$1$286_2$TAG$4$0$285::
$B252$87:                       ; Preds $B252$81 $B252$81
$LN2117:
        mov       ecx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2652.20
        jmp       $B252$95      ; Prob 100%                     ;2652.20
                                ; LOE eax ecx ebp esi edi
$$1$286_2$TAG$3$0$285::
$$1$286_2$TAG$2$0$285::
$B252$90:                       ; Preds $B252$81 $B252$81
$LN2118:
        mov       ecx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2650.20
        jmp       $B252$95      ; Prob 100%                     ;2650.20
                                ; LOE eax ecx ebp esi edi
$$1$286_2$TAG$1$0$285::
$$1$286_2$TAG$0$0$285::
$B252$93:                       ; Preds $B252$81 $B252$81
$LN2119:
        mov       ecx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2648.20
        jmp       $B252$95      ; Prob 100%                     ;2648.20
                                ; LOE eax ecx ebp esi edi
$B252$94:                       ; Preds $B252$80
        xor       ecx, ecx                                      ;
                                ; LOE eax ecx ebp esi edi
$B252$95:                       ; Preds $B252$84 $B252$87 $B252$90 $B252$93 $B252$94
                                ;      
$LN2120:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2656.5
        add       edx, 15                                       ;2656.5
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2656.5
$LN2121:
        add       eax, -2                                       ;2657.13
$LN2122:
        test      al, 8                                         ;2657.20
$LN2123:
        je        $B252$97      ; Prob 60%                      ;2657.5
                                ; LOE ecx ebp esi edi
$B252$96:                       ; Preds $B252$95
$LN2124:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2658.6
        mov       edx, ecx                                      ;2658.6
        call      ?adc16@@YAXPAG0@Z                             ;2658.6
        add       esp, 12                                       ;2658.6
        pop       ebx                                           ;2658.6
        ret                                                     ;2658.6
                                ; LOE ebp esi edi
$B252$97:                       ; Preds $B252$95
$LN2125:
        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2660.6
        mov       edx, ecx                                      ;2660.6
        call      ?sbc16@@YAXPAG0@Z                             ;2660.6
        add       esp, 12                                       ;2660.6
        pop       ebx                                           ;2660.6
        ret                                                     ;2660.6
                                ; LOE ebp esi edi
$$1$286_4$TAG$1$0$285::
$B252$99:                       ; Preds $B252$6
$LN2126:
        sar       eax, 3                                        ;2629.16
$LN2127:
        cmp       eax, 7                                        ;2629.5
        ja        $B252$117     ; Prob 50%                      ;2629.5
                                ; LOE eax ebp esi edi
$B252$100:                      ; Preds $B252$99
        mov       eax, DWORD PTR $$1$$TPKT$286_1$0$285[0+eax*4] ;2629.5
        jmp       eax                                           ;2629.5
                                ; LOE ebp esi edi
$$1$286_1$TAG$7$0$285::
$B252$102:                      ; Preds $B252$100
$LN2128:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2638.19
        jmp       $B252$118     ; Prob 100%                     ;2638.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$6$0$285::
$B252$104:                      ; Preds $B252$100
$LN2129:
        mov       edx, OFFSET FLAT: zero$9875$0$285             ;2637.18
        jmp       $B252$118     ; Prob 100%                     ;2637.18
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$5$0$285::
$B252$106:                      ; Preds $B252$100
$LN2130:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2636.19
        jmp       $B252$118     ; Prob 100%                     ;2636.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$4$0$285::
$B252$108:                      ; Preds $B252$100
$LN2131:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;2635.19
        jmp       $B252$118     ; Prob 100%                     ;2635.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$3$0$285::
$B252$110:                      ; Preds $B252$100
$LN2132:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2634.19
        jmp       $B252$118     ; Prob 100%                     ;2634.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$2$0$285::
$B252$112:                      ; Preds $B252$100
$LN2133:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;2633.19
        jmp       $B252$118     ; Prob 100%                     ;2633.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$1$0$285::
$B252$114:                      ; Preds $B252$100
$LN2134:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2632.19
        jmp       $B252$118     ; Prob 100%                     ;2632.19
                                ; LOE edx ebp esi edi
$$1$286_1$TAG$0$0$285::
$B252$116:                      ; Preds $B252$100
$LN2135:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;2631.19
        jmp       $B252$118     ; Prob 100%                     ;2631.19
                                ; LOE edx ebp esi edi
$B252$117:                      ; Preds $B252$99
        xor       edx, edx                                      ;
                                ; LOE edx ebp esi edi
$B252$118:                      ; Preds $B252$102 $B252$104 $B252$106 $B252$108 $B252$110
                                ;       $B252$112 $B252$114 $B252$116 $B252$117
$LN2136:
        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;2640.5
$LN2137:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2641.9
$LN2138:
        add       ecx, 12                                       ;2640.5
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;2640.5
$LN2139:
        movzx     edx, BYTE PTR [edx]                           ;2641.21
$LN2140:
        call      ?out$@@YAXGE@Z                                ;2641.5
        add       esp, 12                                       ;2641.5
        pop       ebx                                           ;2641.5
        ret                                                     ;2641.5
                                ; LOE ebp esi edi
$$1$286_4$TAG$0$0$285::
$B252$120:                      ; Preds $B252$6
$LN2141:
        mov       BYTE PTR [esp+8], 0                           ;2609.19
$LN2142:
        sar       eax, 3                                        ;2610.16
$LN2143:
        cmp       eax, 7                                        ;2610.5
        ja        $B252$138     ; Prob 50%                      ;2610.5
                                ; LOE eax ebp esi edi
$B252$121:                      ; Preds $B252$120
        mov       eax, DWORD PTR $$1$$TPKT$286_0$0$285[0+eax*4] ;2610.5
        jmp       eax                                           ;2610.5
                                ; LOE ebp esi edi
$$1$286_0$TAG$7$0$285::
$B252$123:                      ; Preds $B252$121
$LN2144:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2619.19
        jmp       $B252$139     ; Prob 100%                     ;2619.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$6$0$285::
$B252$125:                      ; Preds $B252$121
$LN2145:
        lea       edx, DWORD PTR [esp+8]                        ;2618.18
        jmp       $B252$139     ; Prob 100%                     ;2618.18
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$5$0$285::
$B252$127:                      ; Preds $B252$121
$LN2146:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2617.19
        jmp       $B252$139     ; Prob 100%                     ;2617.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$4$0$285::
$B252$129:                      ; Preds $B252$121
$LN2147:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;2616.19
        jmp       $B252$139     ; Prob 100%                     ;2616.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$3$0$285::
$B252$131:                      ; Preds $B252$121
$LN2148:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2615.19
        jmp       $B252$139     ; Prob 100%                     ;2615.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$2$0$285::
$B252$133:                      ; Preds $B252$121
$LN2149:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;2614.19
        jmp       $B252$139     ; Prob 100%                     ;2614.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$1$0$285::
$B252$135:                      ; Preds $B252$121
$LN2150:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2613.19
        jmp       $B252$139     ; Prob 100%                     ;2613.19
                                ; LOE edx ebp esi edi
$$1$286_0$TAG$0$0$285::
$B252$137:                      ; Preds $B252$121
$LN2151:
        mov       edx, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;2612.19
        jmp       $B252$139     ; Prob 100%                     ;2612.19
                                ; LOE edx ebp esi edi
$B252$138:                      ; Preds $B252$120
        xor       edx, edx                                      ;
                                ; LOE edx ebp esi edi
$B252$139:                      ; Preds $B252$123 $B252$125 $B252$127 $B252$129 $B252$131
                                ;       $B252$133 $B252$135 $B252$137 $B252$138
$LN2152:
        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;2621.5
$LN2153:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2623.8
$LN2154:
        mov       DWORD PTR ?tape_cycles_adjust@@3IA, 8         ;2622.5
$LN2155:
        add       ecx, 12                                       ;2621.5
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;2621.5
$LN2156:
        call      ?in$@@YAEGPAE@Z                               ;2623.5
        add       esp, 12                                       ;2623.5
        pop       ebx                                           ;2623.5
        ret                                                     ;2623.5
                                ; LOE ebp esi edi
$B252$140:                      ; Preds $B252$3 $B252$4
$LN2157:

;;; 				}
;;; 		}
;;; 	}
;;; 	else
;;; 	{
;;; 		switch (i)

        lea       edx, DWORD PTR [ebx-160]                      ;2834.3
        cmp       edx, 27                                       ;2834.3
        ja        $B252$191     ; Prob 50%                      ;2834.3
                                ; LOE ebx ebp esi edi
$B252$141:                      ; Preds $B252$140
        mov       eax, DWORD PTR $$1$$TPKT$286_5$0$285[0+ebx*4-640] ;2834.3
        jmp       eax                                           ;2834.3
                                ; LOE ebp esi edi
$$1$286_5$TAG$bb$0$285::
$B252$143:                      ; Preds $B252$141
$LN2158:

;;; 		{
;;; 			case 160: cycles_used += 16; ldi(); break;
;;; 			case 161: cycles_used += 16; cpi(); break;
;;; 			case 162: cycles_used += 16; ini(); break;
;;; 			case 163: cycles_used += 16; outi();break;
;;; 
;;; 			case 168: cycles_used += 16; ldd(); break;
;;; 			case 169: cycles_used += 16; cpd(); break;
;;; 			case 170: cycles_used += 16; ind(); break;
;;; 			case 171: cycles_used += 16; outd();break;
;;; 
;;; 			case 176: cycles_used += 16; ldi(); if (regs.w.bc) { cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 177: cycles_used += 16; cpi(); if ((regs.b.f&(FLAGS_ZF|FLAGS_PF))==FLAGS_PF) { cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 178: cycles_used += 16; ini(); if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 179: cycles_used += 16; outi();if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
;;; 				    
;;; 			case 184: cycles_used += 16; ldd(); if (regs.w.bc) { incr(); cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 185: cycles_used += 16; cpd(); if ((regs.b.f&(FLAGS_ZF|FLAGS_PF))==FLAGS_PF) { cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 186: cycles_used += 16; ind(); if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;
;;; 			case 187: cycles_used += 16; outd();if (regs.b.b) { cycles_used+=5; regs.pc -= 2;} break;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2854.14
        add       eax, 16                                       ;2854.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2854.14
$LN2159:
        call      ?outd@@YAXXZ                                  ;2854.33
                                ; LOE ebp esi edi
$B252$144:                      ; Preds $B252$143
$LN2160:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;2854.44
$LN2161:
        test      eax, eax                                      ;2854.40
        je        $B252$193     ; Prob 50%                      ;2854.40
                                ; LOE ebp esi edi
$B252$145:                      ; Preds $B252$144
$LN2162:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2854.56
$LN2163:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2854.72
$LN2164:
        add       eax, 5                                        ;2854.56
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2854.56
$LN2165:
        add       edx, -2                                       ;2854.72
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2854.72
        add       esp, 12                                       ;2854.72
        pop       ebx                                           ;2854.72
        ret                                                     ;2854.72
                                ; LOE ebp esi edi
$$1$286_5$TAG$ba$0$285::
$B252$147:                      ; Preds $B252$141
$LN2166:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2853.14
        add       eax, 16                                       ;2853.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2853.14
$LN2167:
        call      ?ind@@YAXXZ                                   ;2853.33
                                ; LOE ebp esi edi
$B252$148:                      ; Preds $B252$147
$LN2168:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;2853.44
$LN2169:
        test      eax, eax                                      ;2853.40
        je        $B252$193     ; Prob 50%                      ;2853.40
                                ; LOE ebp esi edi
$B252$149:                      ; Preds $B252$148
$LN2170:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2853.56
$LN2171:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2853.72
$LN2172:
        add       eax, 5                                        ;2853.56
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2853.56
$LN2173:
        add       edx, -2                                       ;2853.72
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2853.72
        add       esp, 12                                       ;2853.72
        pop       ebx                                           ;2853.72
        ret                                                     ;2853.72
                                ; LOE ebp esi edi
$$1$286_5$TAG$b9$0$285::
$B252$151:                      ; Preds $B252$141
$LN2174:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2852.14
        add       eax, 16                                       ;2852.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2852.14
$LN2175:
        call      ?cpd@@YAXXZ                                   ;2852.33
                                ; LOE ebp esi edi
$B252$152:                      ; Preds $B252$151
$LN2176:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2852.45
$LN2177:
        and       eax, 68                                       ;2852.54
$LN2178:
        cmp       eax, 4                                        ;2852.40
        jne       $B252$193     ; Prob 84%                      ;2852.40
                                ; LOE ebp esi edi
$B252$153:                      ; Preds $B252$152
$LN2179:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2852.88
$LN2180:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2852.104
$LN2181:
        add       eax, 5                                        ;2852.88
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2852.88
$LN2182:
        add       edx, -2                                       ;2852.104
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2852.104
        add       esp, 12                                       ;2852.104
        pop       ebx                                           ;2852.104
        ret                                                     ;2852.104
                                ; LOE ebp esi edi
$$1$286_5$TAG$b8$0$285::
$B252$155:                      ; Preds $B252$141
$LN2183:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2851.14
        add       eax, 16                                       ;2851.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2851.14
$LN2184:
        call      ?ldd@@YAXXZ                                   ;2851.33
                                ; LOE ebp esi edi
$B252$156:                      ; Preds $B252$155
$LN2185:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2851.44
$LN2186:
        test      eax, eax                                      ;2851.40
        je        $B252$193     ; Prob 78%                      ;2851.40
                                ; LOE ebp esi edi
$B252$157:                      ; Preds $B252$156
$LN2187:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;2851.57
$LN2188:
        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;2851.65
$LN2189:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2851.81
$LN2190:
        mov       eax, edx                                      ;2851.57
        and       eax, -128                                     ;2851.57
        add       edx, 1                                        ;2851.57
        and       edx, 127                                      ;2851.57
        or        edx, eax                                      ;2851.57
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, dl          ;2851.57
$LN2191:
        add       ecx, 5                                        ;2851.65
$LN2192:
        add       ebx, -2                                       ;2851.81
$LN2193:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;2851.65
$LN2194:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bx          ;2851.81
        add       esp, 12                                       ;2851.81
        pop       ebx                                           ;2851.81
        ret                                                     ;2851.81
                                ; LOE ebp esi edi
$$1$286_5$TAG$b3$0$285::
$B252$159:                      ; Preds $B252$141
$LN2195:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2849.14
        add       eax, 16                                       ;2849.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2849.14
$LN2196:
        call      ?outi@@YAXXZ                                  ;2849.33
                                ; LOE ebp esi edi
$B252$160:                      ; Preds $B252$159
$LN2197:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;2849.44
$LN2198:
        test      eax, eax                                      ;2849.40
        je        $B252$193     ; Prob 50%                      ;2849.40
                                ; LOE ebp esi edi
$B252$161:                      ; Preds $B252$160
$LN2199:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2849.56
$LN2200:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2849.72
$LN2201:
        add       eax, 5                                        ;2849.56
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2849.56
$LN2202:
        add       edx, -2                                       ;2849.72
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2849.72
        add       esp, 12                                       ;2849.72
        pop       ebx                                           ;2849.72
        ret                                                     ;2849.72
                                ; LOE ebp esi edi
$$1$286_5$TAG$b2$0$285::
$B252$163:                      ; Preds $B252$141
$LN2203:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2848.14
        add       eax, 16                                       ;2848.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2848.14
$LN2204:
        call      ?ini@@YAXXZ                                   ;2848.33
                                ; LOE ebp esi edi
$B252$164:                      ; Preds $B252$163
$LN2205:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;2848.44
$LN2206:
        test      eax, eax                                      ;2848.40
        je        $B252$193     ; Prob 50%                      ;2848.40
                                ; LOE ebp esi edi
$B252$165:                      ; Preds $B252$164
$LN2207:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2848.56
$LN2208:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2848.72
$LN2209:
        add       eax, 5                                        ;2848.56
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2848.56
$LN2210:
        add       edx, -2                                       ;2848.72
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2848.72
        add       esp, 12                                       ;2848.72
        pop       ebx                                           ;2848.72
        ret                                                     ;2848.72
                                ; LOE ebp esi edi
$$1$286_5$TAG$b1$0$285::
$B252$167:                      ; Preds $B252$141
$LN2211:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2847.14
        add       eax, 16                                       ;2847.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2847.14
$LN2212:
        call      ?cpi@@YAXXZ                                   ;2847.33
                                ; LOE ebp esi edi
$B252$168:                      ; Preds $B252$167
$LN2213:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2847.45
$LN2214:
        and       eax, 68                                       ;2847.54
$LN2215:
        cmp       eax, 4                                        ;2847.40
        jne       $B252$193     ; Prob 84%                      ;2847.40
                                ; LOE ebp esi edi
$B252$169:                      ; Preds $B252$168
$LN2216:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2847.88
$LN2217:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2847.104
$LN2218:
        add       eax, 5                                        ;2847.88
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2847.88
$LN2219:
        add       edx, -2                                       ;2847.104
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2847.104
        add       esp, 12                                       ;2847.104
        pop       ebx                                           ;2847.104
        ret                                                     ;2847.104
                                ; LOE ebp esi edi
$$1$286_5$TAG$b0$0$285::
$B252$171:                      ; Preds $B252$141
$LN2220:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2846.14
        add       eax, 16                                       ;2846.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2846.14
$LN2221:
        call      ?ldi@@YAXXZ                                   ;2846.33
                                ; LOE ebp esi edi
$B252$172:                      ; Preds $B252$171
$LN2222:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;2846.44
$LN2223:
        test      eax, eax                                      ;2846.40
        je        $B252$193     ; Prob 50%                      ;2846.40
                                ; LOE ebp esi edi
$B252$173:                      ; Preds $B252$172
$LN2224:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2846.57
$LN2225:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2846.73
$LN2226:
        add       eax, 5                                        ;2846.57
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2846.57
$LN2227:
        add       edx, -2                                       ;2846.73
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2846.73
        add       esp, 12                                       ;2846.73
        pop       ebx                                           ;2846.73
        ret                                                     ;2846.73
                                ; LOE ebp esi edi
$$1$286_5$TAG$ab$0$285::
$B252$175:                      ; Preds $B252$141
$LN2228:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2844.14
        add       eax, 16                                       ;2844.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2844.14
$LN2229:
        call      ?outd@@YAXXZ                                  ;2844.33
        jmp       $B252$193     ; Prob 100%                     ;2844.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$aa$0$285::
$B252$177:                      ; Preds $B252$141
$LN2230:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2843.14
        add       eax, 16                                       ;2843.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2843.14
$LN2231:
        call      ?ind@@YAXXZ                                   ;2843.33
        jmp       $B252$193     ; Prob 100%                     ;2843.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a9$0$285::
$B252$179:                      ; Preds $B252$141
$LN2232:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2842.14
        add       eax, 16                                       ;2842.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2842.14
$LN2233:
        call      ?cpd@@YAXXZ                                   ;2842.33
        jmp       $B252$193     ; Prob 100%                     ;2842.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a8$0$285::
$B252$181:                      ; Preds $B252$141
$LN2234:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2841.14
        add       eax, 16                                       ;2841.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2841.14
$LN2235:
        call      ?ldd@@YAXXZ                                   ;2841.33
        jmp       $B252$193     ; Prob 100%                     ;2841.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a3$0$285::
$B252$184:                      ; Preds $B252$141
$LN2236:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2839.14
        add       eax, 16                                       ;2839.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2839.14
$LN2237:
        call      ?outi@@YAXXZ                                  ;2839.33
        jmp       $B252$193     ; Prob 100%                     ;2839.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a2$0$285::
$B252$186:                      ; Preds $B252$141
$LN2238:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2838.14
        add       eax, 16                                       ;2838.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2838.14
$LN2239:
        call      ?ini@@YAXXZ                                   ;2838.33
        jmp       $B252$193     ; Prob 100%                     ;2838.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a1$0$285::
$B252$188:                      ; Preds $B252$141
$LN2240:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2837.14
        add       eax, 16                                       ;2837.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2837.14
$LN2241:
        call      ?cpi@@YAXXZ                                   ;2837.33
        jmp       $B252$193     ; Prob 100%                     ;2837.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$a0$0$285::
$B252$190:                      ; Preds $B252$141
$LN2242:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2836.14
        add       eax, 16                                       ;2836.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2836.14
$LN2243:
        call      ?ldi@@YAXXZ                                   ;2836.33
        jmp       $B252$193     ; Prob 100%                     ;2836.33
                                ; LOE ebp esi edi
$$1$286_5$TAG$DEFAULT$0$285::
$B252$191:                      ; Preds $B252$141 $B252$140
$LN2244:

;;; 
;;; 			default:
;;; 				nop();

        call      ?nop@@YAXXZ                                   ;2857.5
                                ; LOE ebp esi edi
$B252$192:                      ; Preds $B252$191
$LN2245:

;;; 				nop();

        call      ?nop@@YAXXZ                                   ;2858.5
                                ; LOE ebp esi edi
$B252$193:                      ; Preds $B252$192 $B252$190 $B252$188 $B252$186 $B252$184
                                ;       $B252$181 $B252$179 $B252$177 $B252$175 $B252$40
                                ;       $B252$144 $B252$148 $B252$152 $B252$156 $B252$160
                                ;       $B252$164 $B252$168 $B252$172 $B252$5 $B252$44
                                ;      
$LN2246:

;;; 		}
;;; 	}
;;; }

        add       esp, 12                                       ;2861.1
        pop       ebx                                           ;2861.1
        ret                                                     ;2861.1
                                ; LOE
$B252$194:                      ; Preds $B252$10                ; Infreq
$LN2247:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2762.7
$LN2248:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+12         ;2763.18
$LN2249:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, dl           ;2763.7
$LN2250:
        add       eax, 9                                        ;2762.7
$LN2251:
        mov       ecx, edx                                      ;2765.27
$LN2252:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2762.7
$LN2253:
        and       ecx, 168                                      ;2765.27
$LN2254:
        test      edx, edx                                      ;2766.7
        jne       $B252$196     ; Prob 50%                      ;2766.7
                                ; LOE ecx ebp esi edi
$B252$195:                      ; Preds $B252$194               ; Infreq
$LN2255:
        or        ecx, 64                                       ;2767.8
                                ; LOE ecx ebp esi edi
$B252$196:                      ; Preds $B252$195 $B252$194     ; Infreq
$LN2256:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+16         ;2768.11
$LN2257:
        test      eax, eax                                      ;2768.7
        je        $B252$198     ; Prob 50%                      ;2768.7
                                ; LOE ecx ebp esi edi
$B252$197:                      ; Preds $B252$196               ; Infreq
$LN2258:
        or        ecx, -252                                     ;2769.8
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;2769.8
        add       esp, 12                                       ;2769.8
        pop       ebx                                           ;2769.8
        ret                                                     ;2769.8
                                ; LOE ebp esi edi
$B252$198:                      ; Preds $B252$196               ; Infreq
$LN2259:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;2810.7
        add       esp, 12                                       ;2810.7
        pop       ebx                                           ;2810.7
        ret                                                     ;2810.7
                                ; LOE ebp esi edi
$B252$199:                      ; Preds $B252$9                 ; Infreq
$LN2260:
        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2758.7
$LN2261:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2759.12
$LN2262:
        add       edx, 9                                        ;2758.7
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2758.7
$LN2263:
        call      ?setr$@@YAXE@Z                                ;2759.7
        add       esp, 12                                       ;2759.7
        pop       ebx                                           ;2759.7
        ret                                                     ;2759.7
                                ; LOE ebp esi edi
$B252$200:                      ; Preds $B252$8                 ; Infreq
$LN2264:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2754.7
$LN2265:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;2755.16
$LN2266:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+12, dl          ;2755.7
$LN2267:
        add       eax, 9                                        ;2754.7
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2754.7
        add       esp, 12                                       ;2754.7
        pop       ebx                                           ;2754.7
        ret                                                     ;2754.7
                                ; LOE ebp esi edi
$B252$201:                      ; Preds $B252$38                ; Infreq
$LN2268:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2732.14
$LN2269:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 2           ;2732.7
$LN2270:
        add       eax, 19                                       ;2732.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2732.14
        add       esp, 12                                       ;2732.14
        pop       ebx                                           ;2732.14
        ret                                                     ;2732.14
                                ; LOE ebp esi edi
$B252$202:                      ; Preds $B252$37                ; Infreq
$LN2271:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2730.14
$LN2272:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+17, 1           ;2730.7
$LN2273:
        add       eax, 13                                       ;2730.14
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2730.14
        add       esp, 12                                       ;2730.14
        pop       ebx                                           ;2730.14
        ret                                                     ;2730.14
                                ; LOE ebp esi edi
$B252$203:                      ; Preds $B252$50                ; Infreq
$LN2274:
        call      ?reti@@YAXXZ                                  ;2714.6
        add       esp, 12                                       ;2714.6
        pop       ebx                                           ;2714.6
        ret                                                     ;2714.6
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
?pfx_ed@@YAXXZ ENDP
.LN?pfx_ed@@YAXXZ:
;?pfx_ed@@YAXXZ	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$286_5$0$285	DD	OFFSET FLAT: $$1$286_5$TAG$a0$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$a1$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$a2$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$a3$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$a8$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$a9$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$aa$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$ab$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b0$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b1$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b2$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b3$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$DEFAULT$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b8$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$b9$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$ba$0$285
	DD	OFFSET FLAT: $$1$286_5$TAG$bb$0$285
$$1$$TPKT$286_4$0$285	DD	OFFSET FLAT: $$1$286_4$TAG$0$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$1$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$2$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$3$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$4$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$5$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$6$0$285
	DD	OFFSET FLAT: $$1$286_4$TAG$7$0$285
$$1$$TPKT$286_0$0$285	DD	OFFSET FLAT: $$1$286_0$TAG$0$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$1$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$2$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$3$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$4$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$5$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$6$0$285
	DD	OFFSET FLAT: $$1$286_0$TAG$7$0$285
$$1$$TPKT$286_1$0$285	DD	OFFSET FLAT: $$1$286_1$TAG$0$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$1$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$2$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$3$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$4$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$5$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$6$0$285
	DD	OFFSET FLAT: $$1$286_1$TAG$7$0$285
zero$9875$0$285	DB	0
	DB 3 DUP (0)	; pad
$$1$$TPKT$286_2$0$285	DD	OFFSET FLAT: $$1$286_2$TAG$0$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$1$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$2$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$3$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$4$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$5$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$6$0$285
	DD	OFFSET FLAT: $$1$286_2$TAG$7$0$285
$$1$$TPKT$286_3$0$285	DD	OFFSET FLAT: $$1$286_3$TAG$0$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$1$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$2$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$3$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$4$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$5$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$6$0$285
	DD	OFFSET FLAT: $$1$286_3$TAG$7$0$285
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pfx_ed@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?nop@@YAXXZ
; -- Begin  ?nop@@YAXXZ
; mark_begin;
       ALIGN     4

?nop@@YAXXZ	PROC NEAR PRIVATE
$B253$1:                        ; Preds $B253$0

;;; {

$LN2275:
$LN2276:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;787.2
        add       eax, 4                                        ;787.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;787.2

;;; }

$LN2277:
        ret                                                     ;788.1
        ALIGN     4
                                ; LOE
; mark_end;
?nop@@YAXXZ ENDP
.LN?nop@@YAXXZ:
;?nop@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?nop@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?neg@@YAXXZ
; -- Begin  ?neg@@YAXXZ
; mark_begin;
       ALIGN     4

?neg@@YAXXZ	PROC NEAR PRIVATE
$B254$1:                        ; Preds $B254$0

;;; {

$LN2278:
        push      esi                                           ;397.1
$LN2279:

;;; 	unsigned char c;
;;; 	c = regs.b.a;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;399.6
$LN2280:

;;; 	regs.b.a=0;

        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, 0            ;400.2
$LN2281:

;;; 	sub(c);

        call      ?sub@@YAXE@Z                                  ;401.2
                                ; LOE ebx ebp esi edi
$B254$2:                        ; Preds $B254$1
$LN2282:

;;; }

        pop       ecx                                           ;402.1
        ret                                                     ;402.1
        ALIGN     4
                                ; LOE
; mark_end;
?neg@@YAXXZ ENDP
.LN?neg@@YAXXZ:
;?neg@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?neg@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ldi@@YAXXZ
; -- Begin  ?ldi@@YAXXZ
; mark_begin;
       ALIGN     4

?ldi@@YAXXZ	PROC NEAR PRIVATE
$B255$1:                        ; Preds $B255$0

;;; {

$LN2283:
        push      ebx                                           ;500.1
$LN2284:

;;; 	unsigned char c;
;;; 
;;; 	c = machine->peek(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;503.20
$LN2285:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;503.15
$LN2286:
        push      eax                                           ;503.20
$LN2287:
        call      ?peek@MACHINE@@QAEEG@Z                        ;503.15
                                ; LOE eax ebp esi edi
$B255$10:                       ; Preds $B255$1
        mov       ebx, eax                                      ;503.15
                                ; LOE ebx ebp esi edi
$B255$2:                        ; Preds $B255$10
$LN2288:

;;; 	machine->poke(regs.w.de, c);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;504.16
$LN2289:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;504.11
$LN2290:
        push      ebx                                           ;503.15
        push      edx                                           ;503.15
$LN2291:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;504.11
                                ; LOE ebx ebp esi edi
$B255$3:                        ; Preds $B255$2
$LN2292:

;;; 	regs.w.de++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;505.2
$LN2293:

;;; 	regs.w.hl++;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;506.2
$LN2294:

;;; 	regs.w.bc--;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;507.2
$LN2295:
        add       edx, 1                                        ;505.2
$LN2296:
        add       ecx, 1                                        ;506.2
$LN2297:
        add       eax, -1                                       ;507.2
$LN2298:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, dx           ;505.2
$LN2299:

;;; 
;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_CF;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;509.2
$LN2300:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, cx           ;506.2
$LN2301:

;;; 
;;; 	c += regs.b.a;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;511.7
$LN2302:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, ax           ;507.2
$LN2303:
        and       edx, 193                                      ;509.2
$LN2304:
        add       ecx, ebx                                      ;511.2
        movzx     ecx, cl                                       ;511.2
$LN2305:

;;; 	if (regs.w.bc)

        movzx     ebx, ax                                       ;512.6
$LN2306:
        test      ebx, ebx                                      ;512.2
        je        $B255$5       ; Prob 50%                      ;512.2
                                ; LOE edx ecx ebp esi edi
$B255$4:                        ; Preds $B255$3
$LN2307:

;;; 		regs.b.f |= FLAGS_PF;

        or        edx, 4                                        ;513.3
                                ; LOE edx ecx ebp esi edi
$B255$5:                        ; Preds $B255$4 $B255$3
$LN2308:

;;; 	if (c&2)

        test      cl, 2                                         ;514.8
$LN2309:
        je        $B255$7       ; Prob 60%                      ;514.2
                                ; LOE edx ecx ebp esi edi
$B255$6:                        ; Preds $B255$5
$LN2310:

;;; 		regs.b.f |= FLAGS_YF;

        or        edx, 32                                       ;515.3
                                ; LOE edx ecx ebp esi edi
$B255$7:                        ; Preds $B255$6 $B255$5
$LN2311:

;;; 	regs.b.f |= FLAGS_XF&c;

        and       ecx, 8                                        ;516.23
$LN2312:
        or        edx, ecx                                      ;516.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;516.2

;;; }

$LN2313:
        pop       ebx                                           ;517.1
        ret                                                     ;517.1
        ALIGN     4
                                ; LOE
; mark_end;
?ldi@@YAXXZ ENDP
.LN?ldi@@YAXXZ:
;?ldi@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ldi@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cpi@@YAXXZ
; -- Begin  ?cpi@@YAXXZ
; mark_begin;
       ALIGN     4

?cpi@@YAXXZ	PROC NEAR PRIVATE
$B256$1:                        ; Preds $B256$0

;;; {

$LN2314:
        push      edi                                           ;521.1
        push      esi                                           ;521.1
        push      ebp                                           ;521.1
        push      ebx                                           ;521.1
        push      esi                                           ;521.1
$LN2315:

;;; 	unsigned char c, p;
;;; 	c = (unsigned char)(regs.b.f & FLAGS_CF);

        movzx     ebp, BYTE PTR ?regs@@4UREG_PACK@@A            ;523.22
$LN2316:
        and       ebp, 1                                        ;523.33
$LN2317:

;;; 	p = machine->peek(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;524.20
$LN2318:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;524.15
$LN2319:
        push      eax                                           ;524.20
$LN2320:
        call      ?peek@MACHINE@@QAEEG@Z                        ;524.15
                                ; LOE eax ebp
$B256$10:                       ; Preds $B256$1
        mov       ebx, eax                                      ;524.15
                                ; LOE ebx ebp
$B256$2:                        ; Preds $B256$10
$LN2321:

;;; 	cp(p);

        mov       eax, ebx                                      ;525.2
        call      ?cp@@YAXE@Z                                   ;525.2
                                ; LOE ebx ebp
$B256$3:                        ; Preds $B256$2
$LN2322:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_HF|FLAGS_NF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;526.2
$LN2323:

;;; 
;;; 	regs.w.hl++;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;528.2
$LN2324:

;;; 	regs.w.bc--;
;;; 
;;; 	p = regs.b.a - p - (unsigned char)!!(regs.b.f&FLAGS_HF);

        movzx     edi, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;531.6
$LN2325:
        and       eax, 210                                      ;526.2
$LN2326:
        add       ecx, 1                                        ;528.2
$LN2327:
        mov       esi, eax                                      ;531.48
$LN2328:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, cx           ;528.2
$LN2329:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;529.2
        add       ecx, -1                                       ;529.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, cx           ;529.2
$LN2330:
        and       esi, 16                                       ;531.48
$LN2331:
        xor       edx, edx                                      ;531.2
        test      esi, esi                                      ;531.2
        setne     dl                                            ;531.2
$LN2332:
        sub       edi, edx                                      ;531.17
$LN2333:
        sub       edi, ebx                                      ;531.48
        and       edi, 255                                      ;531.48
$LN2334:

;;; 	regs.b.f |= p&FLAGS_XF;

        mov       ebx, edi                                      ;532.16
        and       ebx, 8                                        ;532.16
$LN2335:
        or        eax, ebx                                      ;532.2
        movzx     eax, al                                       ;532.2
$LN2336:

;;; 	if (p&2)

        test      edi, 2                                        ;533.8
$LN2337:
        je        $B256$5       ; Prob 60%                      ;533.2
                                ; LOE eax ecx ebp
$B256$4:                        ; Preds $B256$3
$LN2338:

;;; 		regs.b.f |= FLAGS_YF;

        or        eax, 32                                       ;534.3
                                ; LOE eax ecx ebp
$B256$5:                        ; Preds $B256$4 $B256$3
$LN2339:

;;; 
;;; 	if (regs.w.bc)

        movzx     edx, cx                                       ;536.6
$LN2340:
        test      edx, edx                                      ;536.2
        je        $B256$7       ; Prob 50%                      ;536.2
                                ; LOE eax ebp
$B256$6:                        ; Preds $B256$5
$LN2341:

;;; 		regs.b.f |= FLAGS_PF;

        or        eax, 4                                        ;537.3
                                ; LOE eax ebp
$B256$7:                        ; Preds $B256$6 $B256$5
$LN2342:

;;; 	regs.b.f |= c;

        or        eax, ebp                                      ;538.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;538.2
$LN2343:

;;; }

        pop       ecx                                           ;539.1
        pop       ebx                                           ;539.1
        pop       ebp                                           ;539.1
        pop       esi                                           ;539.1
        pop       edi                                           ;539.1
        ret                                                     ;539.1
        ALIGN     4
                                ; LOE
; mark_end;
?cpi@@YAXXZ ENDP
.LN?cpi@@YAXXZ:
;?cpi@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cpi@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ini@@YAXXZ
; -- Begin  ?ini@@YAXXZ
; mark_begin;
       ALIGN     4

?ini@@YAXXZ	PROC NEAR PRIVATE
$B257$1:                        ; Preds $B257$0

;;; {

$LN2344:
        push      ebx                                           ;542.1
        sub       esp, 16                                       ;542.1
$LN2345:

;;; 	unsigned char c;
;;; 	in(regs.w.bc, &c);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;544.5
$LN2346:
        lea       edx, DWORD PTR [esp+12]                       ;544.2
        call      ?in$@@YAEGPAE@Z                               ;544.2
                                ; LOE ebp esi edi
$B257$2:                        ; Preds $B257$1
$LN2347:

;;; 	machine->poke(regs.w.hl, c);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;545.16
$LN2348:
        movzx     eax, BYTE PTR [esp+12]                        ;545.27
$LN2349:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;545.11
$LN2350:
        push      eax                                           ;545.27
        push      edx                                           ;545.27
$LN2351:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;545.11
                                ; LOE ebp esi edi
$B257$3:                        ; Preds $B257$2
$LN2352:

;;; 	dec8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;546.2
        call      ?dec8@@YAXPAE@Z                               ;546.2
                                ; LOE ebp esi edi
$B257$4:                        ; Preds $B257$3
$LN2353:

;;; 	regs.w.hl++;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;547.2
$LN2354:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_XF|FLAGS_YF;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;548.2
$LN2355:

;;; 
;;; 	if (((unsigned char)(regs.b.c+1) + (int)c) & 0x100)

        movzx     ecx, BYTE PTR [esp+12]                        ;550.42
$LN2356:
        add       edx, 1                                        ;547.2
$LN2357:
        and       ebx, 232                                      ;548.2
$LN2358:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, dx           ;547.2
$LN2359:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;550.23
$LN2360:
        lea       eax, DWORD PTR [edx+1]                        ;550.32
        movzx     eax, al                                       ;550.32
$LN2361:
        add       eax, ecx                                      ;550.42
$LN2362:
        test      eax, 256                                      ;550.47
$LN2363:
        je        $B257$6       ; Prob 60%                      ;550.2
                                ; LOE edx ecx ebx ebp esi edi
$B257$5:                        ; Preds $B257$4
$LN2364:

;;; 		regs.b.f |= FLAGS_CF|FLAGS_HF;

        or        ebx, 17                                       ;551.3
                                ; LOE edx ecx ebx ebp esi edi
$B257$6:                        ; Preds $B257$5 $B257$4
$LN2365:

;;; 	if (c&0x80)

        test      ecx, 128                                      ;552.8
$LN2366:
        je        $B257$8       ; Prob 60%                      ;552.2
                                ; LOE edx ecx ebx ebp esi edi
$B257$7:                        ; Preds $B257$6
$LN2367:

;;; 		regs.b.f |= FLAGS_NF;

        or        ebx, 2                                        ;553.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;553.3
        jmp       $B257$9       ; Prob 100%                     ;553.3
                                ; LOE edx ecx ebx ebp esi edi
$B257$8:                        ; Preds $B257$6
$LN2368:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;548.2
                                ; LOE edx ecx ebx ebp esi edi
$B257$9:                        ; Preds $B257$7 $B257$8
$LN2369:

;;; 
;;; 	regs.b.f |= get_I_parity(regs.b.b, regs.b.c, c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;555.27
$LN2370:
        call      ?get_I_parity@@YAEEEE@Z                       ;555.14
                                ; LOE eax ebx ebp esi edi
$B257$12:                       ; Preds $B257$9
$LN2371:
        or        ebx, eax                                      ;555.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;555.2
$LN2372:

;;; }

        add       esp, 16                                       ;556.1
        pop       ebx                                           ;556.1
        ret                                                     ;556.1
        ALIGN     4
                                ; LOE
; mark_end;
?ini@@YAXXZ ENDP
.LN?ini@@YAXXZ:
;?ini@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ini@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_I_parity@@YAEEEE@Z
; -- Begin  ?get_I_parity@@YAEEEE@Z
; mark_begin;
       ALIGN     4

?get_I_parity@@YAEEEE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
; parameter 2(c): edx
; parameter 3(v): ecx
$B258$1:                        ; Preds $B258$0

;;; {

$LN2373:
        sub       esp, 16                                       ;490.1
$LN2374:

;;; return get_parity(b,c,v,Iparity);

        mov       DWORD PTR [esp+12], OFFSET FLAT: ?Iparity@@4QBEB ;491.25
$LN2375:
        call      ?get_parity@@YAEEEEPBE@Z                      ;491.8
                                ; LOE eax ebx ebp esi edi
$B258$4:                        ; Preds $B258$1
        add       esp, 16                                       ;491.8
        ret                                                     ;491.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_I_parity@@YAEEEE@Z ENDP
.LN?get_I_parity@@YAEEEE@Z:
;?get_I_parity@@YAEEEE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_I_parity@@YAEEEE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_parity@@YAEEEEPBE@Z
; -- Begin  ?get_parity@@YAEEEEPBE@Z
; mark_begin;
       ALIGN     4

?get_parity@@YAEEEEPBE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
; parameter 2(c): edx
; parameter 3(v): ecx
; parameter 4(table): 52 + esp
$B259$1:                        ; Preds $B259$0

;;; {

$LN2376:
        push      edi                                           ;457.1
        push      esi                                           ;457.1
        push      ebp                                           ;457.1
        push      ebx                                           ;457.1
        sub       esp, 20                                       ;457.1
        mov       esi, ecx                                      ;457.1
        mov       ebx, eax                                      ;457.1
$LN2377:
        mov       ebp, DWORD PTR [esp+52]                       ;456.22
$LN2378:

;;; 	unsigned char i;
;;; 	unsigned char temp1, temp2;
;;; 	unsigned char c2;
;;; 	unsigned char v2;
;;; 	
;;; 	c2 = (unsigned char)!!(c&(1<<2));

        movzx     eax, dl                                       ;463.25
$LN2379:
        mov       edi, eax                                      ;463.27
        and       edi, 4                                        ;463.27
$LN2380:

;;; 	v2 = (unsigned char)!!(v&(1<<2));

        and       esi, 255                                      ;464.25
$LN2381:
        xor       ecx, ecx                                      ;463.2
        test      edi, edi                                      ;463.2
        setne     cl                                            ;463.2
$LN2382:
        mov       edi, esi                                      ;464.27
        and       edi, 4                                        ;464.27
$LN2383:

;;; 
;;; 	i = ((c&3)<<2)|(v&3);

        and       eax, 3                                        ;466.10
$LN2384:
        add       eax, eax                                      ;466.14
        add       eax, eax                                      ;466.14
$LN2385:
        and       esi, 3                                        ;466.20
        or        eax, esi                                      ;466.20
$LN2386:
        xor       edx, edx                                      ;464.2
        test      edi, edi                                      ;464.2
        setne     dl                                            ;464.2
$LN2387:
        movzx     eax, al                                       ;466.20
$LN2388:

;;; 	temp1 = table[i];

        movzx     ebp, BYTE PTR [eax+ebp]                       ;467.10
$LN2389:

;;; 
;;; 	if ((b&0xF)==0)

        movzx     ebx, bl                                       ;469.7
$LN2390:
        test      bl, 15                                        ;469.9
$LN2391:
        jne       $B259$3       ; Prob 50%                      ;469.2
                                ; LOE edx ecx ebx ebp
$B259$2:                        ; Preds $B259$1
        mov       DWORD PTR [esp], ebp                          ;
$LN2392:

;;; 	{
;;; 		unsigned char b4,b5,b6;
;;; 		b4 = (unsigned char)!!(b&(1<<4));

        mov       esi, ebx                                      ;472.28
        and       esi, 16                                       ;472.28
$LN2393:

;;; 		b5 = (unsigned char)!!(b&(1<<5));

        mov       ebp, ebx                                      ;473.28
        and       ebp, 32                                       ;473.28
$LN2394:
        xor       eax, eax                                      ;472.3
        mov       DWORD PTR [esp+4], eax                        ;472.3
        test      esi, esi                                      ;472.3
        setne     al                                            ;472.3
        mov       DWORD PTR [esp+4], eax                        ;472.3
$LN2395:

;;; 		b6 = (unsigned char)!!(b&(1<<6));

        mov       edi, ebx                                      ;474.28
$LN2396:

;;; 		temp2 = ((unsigned char)!!parity[b]) ^ (b4 | (b6 & (!b5)));

        movzx     ebx, BYTE PTR ?parity@@4QBEB[ebx]             ;475.29
$LN2397:
        and       edi, 64                                       ;474.28
$LN2398:
        xor       eax, eax                                      ;474.3
        test      edi, edi                                      ;474.3
        mov       DWORD PTR [esp+8], eax                        ;474.3
        setne     al                                            ;474.3
        mov       DWORD PTR [esp+8], eax                        ;474.3
$LN2399:
        xor       eax, eax                                      ;475.29
        mov       DWORD PTR [esp+12], eax                       ;475.29
        test      ebx, ebx                                      ;475.29
        setne     al                                            ;475.29
        mov       DWORD PTR [esp+12], eax                       ;475.29
$LN2400:
        xor       eax, eax                                      ;475.3
        test      ebp, ebp                                      ;475.3
$LN2401:
        mov       ebp, DWORD PTR [esp]                          ;475.56
$LN2402:
        mov       DWORD PTR [esp+16], eax                       ;475.3
        mov       ebx, eax                                      ;475.3
        sete      bl                                            ;475.3
$LN2403:
        mov       eax, DWORD PTR [esp+8]                        ;475.56
        and       eax, ebx                                      ;475.56
        mov       ebx, DWORD PTR [esp+4]                        ;475.56
        or        ebx, eax                                      ;475.56
        mov       eax, DWORD PTR [esp+12]                       ;475.56
        xor       eax, ebx                                      ;475.56
        movzx     eax, al                                       ;475.56
        jmp       $B259$4       ; Prob 100%                     ;475.56
                                ; LOE eax edx ecx ebp
$B259$3:                        ; Preds $B259$1
        mov       DWORD PTR [esp], ebp                          ;
$LN2404:

;;; 	}
;;; 	else
;;; 	{
;;; 		unsigned char b0,b1,b2;
;;; 		b0 = (unsigned char)!!(b&(1<<0));

        mov       esi, ebx                                      ;480.28
        and       esi, 1                                        ;480.28
        mov       DWORD PTR [esp+16], esi                       ;480.28
$LN2405:

;;; 		b1 = (unsigned char)!!(b&(1<<1));

        mov       ebp, ebx                                      ;481.28
        and       ebp, 2                                        ;481.28
$LN2406:

;;; 		b2 = (unsigned char)!!(b&(1<<2));
;;; 		temp2 = ((unsigned char)!!parity[b]) ^ (b0 | (b2 & (!b1)));

        movzx     esi, BYTE PTR ?parity@@4QBEB[ebx]             ;483.29
$LN2407:
        mov       edi, ebx                                      ;482.28
        and       edi, 4                                        ;482.28
$LN2408:
        xor       eax, eax                                      ;482.3
        test      edi, edi                                      ;482.3
        setne     al                                            ;482.3
$LN2409:
        xor       ebx, ebx                                      ;483.29
        mov       DWORD PTR [esp+12], ebx                       ;483.29
        test      esi, esi                                      ;483.29
        setne     bl                                            ;483.29
        mov       DWORD PTR [esp+12], ebx                       ;483.29
$LN2410:
        xor       ebx, ebx                                      ;483.3
        mov       DWORD PTR [esp+8], ebx                        ;483.3
        test      ebp, ebp                                      ;483.3
        sete      bl                                            ;483.3
$LN2411:
        mov       ebp, DWORD PTR [esp]                          ;483.56
        and       eax, ebx                                      ;483.56
        mov       ebx, DWORD PTR [esp+16]                       ;483.56
        or        ebx, eax                                      ;483.56
        mov       eax, DWORD PTR [esp+12]                       ;483.56
        xor       eax, ebx                                      ;483.56
        movzx     eax, al                                       ;483.56
                                ; LOE eax edx ecx ebp
$B259$4:                        ; Preds $B259$2 $B259$3
$LN2412:

;;; 	}
;;; 
;;; 	return (unsigned char)((temp1 ^ temp2 ^ c2 ^ v2)?FLAGS_HF:0);

        xor       ebp, eax                                      ;486.34
$LN2413:
        xor       ebp, ecx                                      ;486.42
$LN2414:
        cmp       edx, ebp                                      ;486.47
        je        $B259$6       ; Prob 50%                      ;486.47
                                ; LOE
$B259$5:                        ; Preds $B259$4
        mov       eax, 16                                       ;486.47
        add       esp, 20                                       ;486.47
        pop       ebx                                           ;486.47
        pop       ebp                                           ;486.47
        pop       esi                                           ;486.47
        pop       edi                                           ;486.47
        ret                                                     ;486.47
                                ; LOE eax
$B259$6:                        ; Preds $B259$4
        xor       eax, eax                                      ;486.47
                                ; LOE eax
$B259$7:                        ; Preds $B259$6
        add       esp, 20                                       ;486.47
        pop       ebx                                           ;486.47
        pop       ebp                                           ;486.47
        pop       esi                                           ;486.47
        pop       edi                                           ;486.47
        ret                                                     ;486.47
        ALIGN     4
                                ; LOE
; mark_end;
?get_parity@@YAEEEEPBE@Z ENDP
.LN?get_parity@@YAEEEEPBE@Z:
;?get_parity@@YAEEEEPBE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_parity@@YAEEEEPBE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?outi@@YAXXZ
; -- Begin  ?outi@@YAXXZ
; mark_begin;
       ALIGN     4

?outi@@YAXXZ	PROC NEAR PRIVATE
$B260$1:                        ; Preds $B260$0

;;; {

$LN2415:
        push      esi                                           ;559.1
        push      ebx                                           ;559.1
        sub       esp, 12                                       ;559.1
$LN2416:

;;; 	unsigned char c;
;;; 	c = machine->peek(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;561.20
$LN2417:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;561.15
$LN2418:
        push      eax                                           ;561.20
$LN2419:
        call      ?peek@MACHINE@@QAEEG@Z                        ;561.15
                                ; LOE eax ebp edi
$B260$12:                       ; Preds $B260$1
        mov       esi, eax                                      ;561.15
                                ; LOE ebp esi edi
$B260$2:                        ; Preds $B260$12
$LN2420:

;;; 	out(regs.w.bc, c);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;562.6
$LN2421:
        mov       edx, esi                                      ;562.2
        call      ?out$@@YAXGE@Z                                ;562.2
                                ; LOE ebp esi edi
$B260$3:                        ; Preds $B260$2
$LN2422:

;;; 	dec8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;563.2
        call      ?dec8@@YAXPAE@Z                               ;563.2
                                ; LOE ebp esi edi
$B260$4:                        ; Preds $B260$3
$LN2423:

;;; 	regs.w.hl++;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;564.2
$LN2424:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_XF|FLAGS_YF;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;565.2
$LN2425:
        add       eax, 1                                        ;564.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;564.2
        movzx     eax, al                                       ;564.2
$LN2426:
        and       ebx, 232                                      ;565.2
$LN2427:

;;; 	if (((int)c + regs.b.l)&0x100)

        mov       edx, esi                                      ;566.12
        and       edx, 255                                      ;566.12
$LN2428:
        add       eax, edx                                      ;566.16
$LN2429:
        test      eax, 256                                      ;566.26
$LN2430:
        je        $B260$6       ; Prob 60%                      ;566.2
                                ; LOE edx ebx ebp esi edi
$B260$5:                        ; Preds $B260$4
$LN2431:

;;; 		regs.b.f |= FLAGS_CF|FLAGS_HF;

        or        ebx, 17                                       ;567.3
                                ; LOE edx ebx ebp esi edi
$B260$6:                        ; Preds $B260$5 $B260$4
$LN2432:

;;; 	if (c&0x80)

        test      edx, 128                                      ;568.8
$LN2433:
        je        $B260$8       ; Prob 60%                      ;568.2
                                ; LOE ebx ebp esi edi
$B260$7:                        ; Preds $B260$6
$LN2434:

;;; 		regs.b.f |= FLAGS_NF;

        or        ebx, 2                                        ;569.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;569.3
        jmp       $B260$9       ; Prob 100%                     ;569.3
                                ; LOE ebx ebp esi edi
$B260$8:                        ; Preds $B260$6
$LN2435:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;565.2
                                ; LOE ebx ebp esi edi
$B260$9:                        ; Preds $B260$7 $B260$8
$LN2436:

;;; 	
;;; 	regs.b.f |= get_I_parity(regs.b.b, regs.b.c, c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;571.27
$LN2437:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;571.37
$LN2438:
        mov       ecx, esi                                      ;571.14
        call      ?get_I_parity@@YAEEEE@Z                       ;571.14
                                ; LOE eax ebx ebp edi
$B260$13:                       ; Preds $B260$9
$LN2439:
        or        ebx, eax                                      ;571.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;571.2
$LN2440:

;;; }

        add       esp, 12                                       ;572.1
        pop       ebx                                           ;572.1
        pop       esi                                           ;572.1
        ret                                                     ;572.1
        ALIGN     4
                                ; LOE
; mark_end;
?outi@@YAXXZ ENDP
.LN?outi@@YAXXZ:
;?outi@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?outi@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ldd@@YAXXZ
; -- Begin  ?ldd@@YAXXZ
; mark_begin;
       ALIGN     4

?ldd@@YAXXZ	PROC NEAR PRIVATE
$B261$1:                        ; Preds $B261$0

;;; {

$LN2441:
        push      ebx                                           ;575.1
$LN2442:

;;; 	unsigned char c;
;;; 
;;; 	c = machine->peek(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;578.20
$LN2443:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;578.15
$LN2444:
        push      eax                                           ;578.20
$LN2445:
        call      ?peek@MACHINE@@QAEEG@Z                        ;578.15
                                ; LOE eax ebp esi edi
$B261$10:                       ; Preds $B261$1
        mov       ebx, eax                                      ;578.15
                                ; LOE ebx ebp esi edi
$B261$2:                        ; Preds $B261$10
$LN2446:

;;; 	machine->poke(regs.w.de, c);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;579.16
$LN2447:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;579.11
$LN2448:
        push      ebx                                           ;578.15
        push      edx                                           ;578.15
$LN2449:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;579.11
                                ; LOE ebx ebp esi edi
$B261$3:                        ; Preds $B261$2
$LN2450:

;;; 	regs.w.de--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;580.2
$LN2451:

;;; 	regs.w.hl--;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;581.2
$LN2452:

;;; 	regs.w.bc--;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;582.2
$LN2453:
        add       edx, -1                                       ;580.2
$LN2454:
        add       ecx, -1                                       ;581.2
$LN2455:
        add       eax, -1                                       ;582.2
$LN2456:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, dx           ;580.2
$LN2457:

;;; 
;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_CF;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;584.2
$LN2458:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, cx           ;581.2
$LN2459:

;;; 
;;; 	c += regs.b.a;

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;586.7
$LN2460:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, ax           ;582.2
$LN2461:
        and       edx, 193                                      ;584.2
$LN2462:
        add       ecx, ebx                                      ;586.2
        movzx     ecx, cl                                       ;586.2
$LN2463:

;;; 	if (regs.w.bc)

        movzx     ebx, ax                                       ;587.6
$LN2464:
        test      ebx, ebx                                      ;587.2
        je        $B261$5       ; Prob 50%                      ;587.2
                                ; LOE edx ecx ebp esi edi
$B261$4:                        ; Preds $B261$3
$LN2465:

;;; 		regs.b.f |= FLAGS_PF;

        or        edx, 4                                        ;588.3
                                ; LOE edx ecx ebp esi edi
$B261$5:                        ; Preds $B261$4 $B261$3
$LN2466:

;;; 	if (c&2)

        test      cl, 2                                         ;589.8
$LN2467:
        je        $B261$7       ; Prob 60%                      ;589.2
                                ; LOE edx ecx ebp esi edi
$B261$6:                        ; Preds $B261$5
$LN2468:

;;; 		regs.b.f |= FLAGS_YF;

        or        edx, 32                                       ;590.3
                                ; LOE edx ecx ebp esi edi
$B261$7:                        ; Preds $B261$6 $B261$5
$LN2469:

;;; 	regs.b.f |= FLAGS_XF&c;

        and       ecx, 8                                        ;591.23
$LN2470:
        or        edx, ecx                                      ;591.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;591.2

;;; }

$LN2471:
        pop       ebx                                           ;592.1
        ret                                                     ;592.1
        ALIGN     4
                                ; LOE
; mark_end;
?ldd@@YAXXZ ENDP
.LN?ldd@@YAXXZ:
;?ldd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ldd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cpd@@YAXXZ
; -- Begin  ?cpd@@YAXXZ
; mark_begin;
       ALIGN     4

?cpd@@YAXXZ	PROC NEAR PRIVATE
$B262$1:                        ; Preds $B262$0

;;; {

$LN2472:
        push      edi                                           ;595.1
        push      esi                                           ;595.1
        push      ebp                                           ;595.1
        push      ebx                                           ;595.1
        push      esi                                           ;595.1
$LN2473:

;;; 	unsigned char c,p;
;;; 	c = (unsigned char)(regs.b.f & FLAGS_CF);

        movzx     ebp, BYTE PTR ?regs@@4UREG_PACK@@A            ;597.22
$LN2474:
        and       ebp, 1                                        ;597.33
$LN2475:

;;; 	p = machine->peek(regs.w.hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;598.20
$LN2476:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;598.15
$LN2477:
        push      eax                                           ;598.20
$LN2478:
        call      ?peek@MACHINE@@QAEEG@Z                        ;598.15
                                ; LOE eax ebp
$B262$10:                       ; Preds $B262$1
        mov       ebx, eax                                      ;598.15
                                ; LOE ebx ebp
$B262$2:                        ; Preds $B262$10
$LN2479:

;;; 	cp(p);

        mov       eax, ebx                                      ;599.2
        call      ?cp@@YAXE@Z                                   ;599.2
                                ; LOE ebx ebp
$B262$3:                        ; Preds $B262$2
$LN2480:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_HF|FLAGS_NF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;600.2
$LN2481:

;;; 
;;; 	regs.w.hl--;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;602.2
$LN2482:

;;; 	regs.w.bc--;
;;; 
;;; 	p = regs.b.a - p - (unsigned char)!!(regs.b.f&FLAGS_HF);

        movzx     edi, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;605.6
$LN2483:
        and       eax, 210                                      ;600.2
$LN2484:
        add       ecx, -1                                       ;602.2
$LN2485:
        mov       esi, eax                                      ;605.48
$LN2486:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, cx           ;602.2
$LN2487:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;603.2
        add       ecx, -1                                       ;603.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+2, cx           ;603.2
$LN2488:
        and       esi, 16                                       ;605.48
$LN2489:
        xor       edx, edx                                      ;605.2
        test      esi, esi                                      ;605.2
        setne     dl                                            ;605.2
$LN2490:
        sub       edi, edx                                      ;605.17
$LN2491:
        sub       edi, ebx                                      ;605.48
        and       edi, 255                                      ;605.48
$LN2492:

;;; 	regs.b.f |= p&FLAGS_XF;

        mov       ebx, edi                                      ;606.16
        and       ebx, 8                                        ;606.16
$LN2493:
        or        eax, ebx                                      ;606.2
        movzx     eax, al                                       ;606.2
$LN2494:

;;; 	if (p&2)

        test      edi, 2                                        ;607.8
$LN2495:
        je        $B262$5       ; Prob 60%                      ;607.2
                                ; LOE eax ecx ebp
$B262$4:                        ; Preds $B262$3
$LN2496:

;;; 		regs.b.f |= FLAGS_YF;

        or        eax, 32                                       ;608.3
                                ; LOE eax ecx ebp
$B262$5:                        ; Preds $B262$4 $B262$3
$LN2497:

;;; 
;;; 	if (regs.w.bc)

        movzx     edx, cx                                       ;610.6
$LN2498:
        test      edx, edx                                      ;610.2
        je        $B262$7       ; Prob 50%                      ;610.2
                                ; LOE eax ebp
$B262$6:                        ; Preds $B262$5
$LN2499:

;;; 		regs.b.f |= FLAGS_PF;

        or        eax, 4                                        ;611.3
                                ; LOE eax ebp
$B262$7:                        ; Preds $B262$6 $B262$5
$LN2500:

;;; 	regs.b.f |= c;

        or        eax, ebp                                      ;612.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;612.2
$LN2501:

;;; }

        pop       ecx                                           ;613.1
        pop       ebx                                           ;613.1
        pop       ebp                                           ;613.1
        pop       esi                                           ;613.1
        pop       edi                                           ;613.1
        ret                                                     ;613.1
        ALIGN     4
                                ; LOE
; mark_end;
?cpd@@YAXXZ ENDP
.LN?cpd@@YAXXZ:
;?cpd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cpd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ind@@YAXXZ
; -- Begin  ?ind@@YAXXZ
; mark_begin;
       ALIGN     4

?ind@@YAXXZ	PROC NEAR PRIVATE
$B263$1:                        ; Preds $B263$0

;;; {

$LN2502:
        push      ebx                                           ;616.1
        sub       esp, 16                                       ;616.1
$LN2503:

;;; 	unsigned char c;
;;; 	in(regs.w.bc, &c);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;618.5
$LN2504:
        lea       edx, DWORD PTR [esp+12]                       ;618.2
        call      ?in$@@YAEGPAE@Z                               ;618.2
                                ; LOE ebp esi edi
$B263$2:                        ; Preds $B263$1
$LN2505:

;;; 	machine->poke(regs.w.hl, c);

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;619.16
$LN2506:
        movzx     eax, BYTE PTR [esp+12]                        ;619.27
$LN2507:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;619.11
$LN2508:
        push      eax                                           ;619.27
        push      edx                                           ;619.27
$LN2509:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;619.11
                                ; LOE ebp esi edi
$B263$3:                        ; Preds $B263$2
$LN2510:

;;; 	dec8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;620.2
        call      ?dec8@@YAXPAE@Z                               ;620.2
                                ; LOE ebp esi edi
$B263$4:                        ; Preds $B263$3
$LN2511:

;;; 	regs.w.hl--;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;621.2
$LN2512:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_XF|FLAGS_YF;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;622.2
$LN2513:

;;; 
;;; 	if (((unsigned char)(regs.b.c-1) + (int)c) & 0x100)

        movzx     ecx, BYTE PTR [esp+12]                        ;624.42
$LN2514:
        add       edx, -1                                       ;621.2
$LN2515:
        and       ebx, 232                                      ;622.2
$LN2516:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, dx           ;621.2
$LN2517:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;624.23
$LN2518:
        lea       eax, DWORD PTR [edx-1]                        ;624.32
        movzx     eax, al                                       ;624.32
$LN2519:
        add       eax, ecx                                      ;624.42
$LN2520:
        test      eax, 256                                      ;624.47
$LN2521:
        je        $B263$6       ; Prob 60%                      ;624.2
                                ; LOE edx ecx ebx ebp esi edi
$B263$5:                        ; Preds $B263$4
$LN2522:

;;; 		regs.b.f |= FLAGS_CF|FLAGS_HF;

        or        ebx, 17                                       ;625.3
                                ; LOE edx ecx ebx ebp esi edi
$B263$6:                        ; Preds $B263$5 $B263$4
$LN2523:

;;; 	if (c&0x80)

        test      ecx, 128                                      ;626.8
$LN2524:
        je        $B263$8       ; Prob 60%                      ;626.2
                                ; LOE edx ecx ebx ebp esi edi
$B263$7:                        ; Preds $B263$6
$LN2525:

;;; 		regs.b.f |= FLAGS_NF;

        or        ebx, 2                                        ;627.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;627.3
        jmp       $B263$9       ; Prob 100%                     ;627.3
                                ; LOE edx ecx ebx ebp esi edi
$B263$8:                        ; Preds $B263$6
$LN2526:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;622.2
                                ; LOE edx ecx ebx ebp esi edi
$B263$9:                        ; Preds $B263$7 $B263$8
$LN2527:

;;; 
;;; 	regs.b.f |= get_D_parity(regs.b.b, regs.b.c, c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;629.27
$LN2528:
        call      ?get_D_parity@@YAEEEE@Z                       ;629.14
                                ; LOE eax ebx ebp esi edi
$B263$12:                       ; Preds $B263$9
$LN2529:
        or        ebx, eax                                      ;629.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;629.2
$LN2530:

;;; }

        add       esp, 16                                       ;630.1
        pop       ebx                                           ;630.1
        ret                                                     ;630.1
        ALIGN     4
                                ; LOE
; mark_end;
?ind@@YAXXZ ENDP
.LN?ind@@YAXXZ:
;?ind@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ind@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_D_parity@@YAEEEE@Z
; -- Begin  ?get_D_parity@@YAEEEE@Z
; mark_begin;
       ALIGN     4

?get_D_parity@@YAEEEE@Z	PROC NEAR PRIVATE
; parameter 1(b): eax
; parameter 2(c): edx
; parameter 3(v): ecx
$B264$1:                        ; Preds $B264$0

;;; {

$LN2531:
        sub       esp, 16                                       ;495.1
$LN2532:

;;; return get_parity(b,c,v,Dparity);

        mov       DWORD PTR [esp+12], OFFSET FLAT: ?Dparity@@4QBEB ;496.25
$LN2533:
        call      ?get_parity@@YAEEEEPBE@Z                      ;496.8
                                ; LOE eax ebx ebp esi edi
$B264$4:                        ; Preds $B264$1
        add       esp, 16                                       ;496.8
        ret                                                     ;496.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_D_parity@@YAEEEE@Z ENDP
.LN?get_D_parity@@YAEEEE@Z:
;?get_D_parity@@YAEEEE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_D_parity@@YAEEEE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?outd@@YAXXZ
; -- Begin  ?outd@@YAXXZ
; mark_begin;
       ALIGN     4

?outd@@YAXXZ	PROC NEAR PRIVATE
$B265$1:                        ; Preds $B265$0

;;; {

$LN2534:
        push      esi                                           ;633.1
        push      ebx                                           ;633.1
        sub       esp, 12                                       ;633.1
$LN2535:

;;; 	unsigned char c;
;;; 	c = machine->peek(regs.w.hl);	

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;635.20
$LN2536:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;635.15
$LN2537:
        push      eax                                           ;635.20
$LN2538:
        call      ?peek@MACHINE@@QAEEG@Z                        ;635.15
                                ; LOE eax ebp edi
$B265$12:                       ; Preds $B265$1
        mov       esi, eax                                      ;635.15
                                ; LOE ebp esi edi
$B265$2:                        ; Preds $B265$12
$LN2539:

;;; 	out(regs.w.bc, c);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+2          ;636.6
$LN2540:
        mov       edx, esi                                      ;636.2
        call      ?out$@@YAXGE@Z                                ;636.2
                                ; LOE ebp esi edi
$B265$3:                        ; Preds $B265$2
$LN2541:

;;; 	dec8(&regs.b.b);

        mov       eax, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;637.2
        call      ?dec8@@YAXPAE@Z                               ;637.2
                                ; LOE ebp esi edi
$B265$4:                        ; Preds $B265$3
$LN2542:

;;; 	regs.w.hl--;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+6          ;638.2
$LN2543:

;;; 	regs.b.f &= FLAGS_SF|FLAGS_ZF|FLAGS_XF|FLAGS_YF;

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;639.2
$LN2544:
        add       eax, -1                                       ;638.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, ax           ;638.2
        movzx     eax, al                                       ;638.2
$LN2545:
        and       ebx, 232                                      ;639.2
$LN2546:

;;; 	if (((int)c + regs.b.l)&0x100)

        mov       edx, esi                                      ;640.12
        and       edx, 255                                      ;640.12
$LN2547:
        add       eax, edx                                      ;640.16
$LN2548:
        test      eax, 256                                      ;640.26
$LN2549:
        je        $B265$6       ; Prob 60%                      ;640.2
                                ; LOE edx ebx ebp esi edi
$B265$5:                        ; Preds $B265$4
$LN2550:

;;; 		regs.b.f |= FLAGS_CF|FLAGS_HF;

        or        ebx, 17                                       ;641.3
                                ; LOE edx ebx ebp esi edi
$B265$6:                        ; Preds $B265$5 $B265$4
$LN2551:

;;; 	if (c&0x80)

        test      edx, 128                                      ;642.8
$LN2552:
        je        $B265$8       ; Prob 60%                      ;642.2
                                ; LOE ebx ebp esi edi
$B265$7:                        ; Preds $B265$6
$LN2553:

;;; 		regs.b.f |= FLAGS_NF;

        or        ebx, 2                                        ;643.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;643.3
        jmp       $B265$9       ; Prob 100%                     ;643.3
                                ; LOE ebx ebp esi edi
$B265$8:                        ; Preds $B265$6
$LN2554:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;639.2
                                ; LOE ebx ebp esi edi
$B265$9:                        ; Preds $B265$7 $B265$8
$LN2555:

;;; 	
;;; 	regs.b.f |= get_D_parity(regs.b.b, regs.b.c, c);

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;645.27
$LN2556:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;645.37
$LN2557:
        mov       ecx, esi                                      ;645.14
        call      ?get_D_parity@@YAEEEE@Z                       ;645.14
                                ; LOE eax ebx ebp edi
$B265$13:                       ; Preds $B265$9
$LN2558:
        or        ebx, eax                                      ;645.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, bl             ;645.2
$LN2559:

;;; }

        add       esp, 12                                       ;646.1
        pop       ebx                                           ;646.1
        pop       esi                                           ;646.1
        ret                                                     ;646.1
        ALIGN     4
                                ; LOE
; mark_end;
?outd@@YAXXZ ENDP
.LN?outd@@YAXXZ:
;?outd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?outd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc16@@YAXPAG0@Z
; -- Begin  ?sbc16@@YAXPAG0@Z
; mark_begin;
       ALIGN     4

?sbc16@@YAXPAG0@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
; parameter 2(b): edx
$B266$1:                        ; Preds $B266$0

;;; {

$LN2560:
$LN2561:

;;; 	unsigned short c;
;;; 	int v;
;;; 
;;; 	c = (unsigned char)!!(regs.b.f&FLAGS_CF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;725.24
$LN2562:

;;; 	v = (int)*a - *b - c;

        movzx     edx, WORD PTR [edx]                           ;726.17
$LN2563:
        and       ecx, 1                                        ;725.33
$LN2564:
        neg       ecx                                           ;726.21
$LN2565:
        sub       ecx, edx                                      ;726.17
$LN2566:
        movzx     edx, WORD PTR [eax]                           ;726.12
$LN2567:
        add       ecx, edx                                      ;726.21
$LN2568:

;;; 
;;; 	regs.b.f = (unsigned char)((v>>8)&(FLAGS_XF|FLAGS_YF|FLAGS_SF|FLAGS_HF));

        mov       edx, ecx                                      ;728.33
        sar       edx, 8                                        ;728.33
$LN2569:
        and       edx, 184                                      ;728.36
$LN2570:

;;; 	regs.b.f |= FLAGS_NF;

        or        edx, 2                                        ;729.2
$LN2571:

;;; 
;;; //	if ((*a^*b)&(*a^v)&0x8000)
;;; //	if( (c^regs.b.a) & (regs.b.a^b) & 0x80 )
;;; //	if( (c^*a) & (*a^*b) & 0x8000 )
;;; 	if (v < -32768 || v > 32767)

        cmp       ecx, -32768                                   ;734.2
        jl        $B266$3       ; Prob 50%                      ;734.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B266$2:                        ; Preds $B266$1
        cmp       ecx, 32767                                    ;734.2
        jle       $B266$4       ; Prob 50%                      ;734.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B266$3:                        ; Preds $B266$1 $B266$2
$LN2572:

;;; 		regs.b.f |= FLAGS_PF;

        or        edx, -252                                     ;735.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;735.3
        jmp       $B266$5       ; Prob 100%                     ;735.3
                                ; LOE eax ecx ebx ebp esi edi
$B266$4:                        ; Preds $B266$2
$LN2573:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;728.2
                                ; LOE eax ecx ebx ebp esi edi
$B266$5:                        ; Preds $B266$3 $B266$4
$LN2574:

;;; 
;;; 	*a = (unsigned short)v;

        movzx     edx, cx                                       ;737.23
$LN2575:

;;; 
;;; 	if (v&0x10000)

        test      ecx, 65536                                    ;739.8
$LN2576:
        mov       WORD PTR [eax], dx                            ;737.2
$LN2577:
        je        $B266$7       ; Prob 60%                      ;739.2
                                ; LOE eax edx ebx ebp esi edi
$B266$6:                        ; Preds $B266$5
$LN2578:

;;; 		regs.b.f |= FLAGS_CF;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;740.3
        or        edx, -255                                     ;740.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;740.3
$LN2579:

;;; 	if (!*a)

        movzx     edx, WORD PTR [eax]                           ;741.8
                                ; LOE edx ebx ebp esi edi
$B266$7:                        ; Preds $B266$6 $B266$5
$LN2580:
        test      edx, edx                                      ;741.2
        jne       $B266$9       ; Prob 50%                      ;741.2
                                ; LOE ebx ebp esi edi
$B266$8:                        ; Preds $B266$7
$LN2581:

;;; 		regs.b.f |= FLAGS_ZF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;742.3
        or        eax, -192                                     ;742.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;742.3
                                ; LOE ebx ebp esi edi
$B266$9:                        ; Preds $B266$8 $B266$7

;;; 
;;; }

$LN2582:
        ret                                                     ;744.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc16@@YAXPAG0@Z ENDP
.LN?sbc16@@YAXPAG0@Z:
;?sbc16@@YAXPAG0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc16@@YAXPAG0@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc16@@YAXPAG0@Z
; -- Begin  ?adc16@@YAXPAG0@Z
; mark_begin;
       ALIGN     4

?adc16@@YAXPAG0@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
; parameter 2(b): edx
$B267$1:                        ; Preds $B267$0

;;; {

$LN2583:
$LN2584:

;;; 	int v;
;;; 	unsigned char c;
;;; 
;;; 	c = (unsigned char)!!(regs.b.f&FLAGS_CF);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A            ;700.24
$LN2585:

;;; 	v = (int)*a + *b + c;

        movzx     edx, WORD PTR [edx]                           ;701.17
$LN2586:
        and       ecx, 1                                        ;700.33
$LN2587:
        add       edx, ecx                                      ;701.17
$LN2588:
        movzx     ecx, WORD PTR [eax]                           ;701.12
$LN2589:
        add       edx, ecx                                      ;701.21
$LN2590:

;;; 
;;; 	regs.b.f = (unsigned char)((v>>8)&(FLAGS_XF|FLAGS_YF|FLAGS_SF|FLAGS_HF));

        mov       ecx, edx                                      ;703.33
        sar       ecx, 8                                        ;703.33
$LN2591:
        and       ecx, 184                                      ;703.36
$LN2592:

;;; 
;;; //	if (~(*a^*b)&(*a^v)&0x8000)
;;; //	if( (c^regs.b.a^0x80) & (c^b) & 0x80 )
;;; //	if( (c^*a^0x8000) & (c^*b) & 0x8000 )
;;; 	if (v < -32768 || v > 32767)

        cmp       edx, -32768                                   ;708.2
        jl        $B267$3       ; Prob 50%                      ;708.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B267$2:                        ; Preds $B267$1
        cmp       edx, 32767                                    ;708.2
        jle       $B267$4       ; Prob 50%                      ;708.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B267$3:                        ; Preds $B267$1 $B267$2
$LN2593:

;;; 		regs.b.f |= FLAGS_PF;

        or        ecx, -252                                     ;709.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;709.3
        jmp       $B267$5       ; Prob 100%                     ;709.3
                                ; LOE eax edx ebx ebp esi edi
$B267$4:                        ; Preds $B267$2
$LN2594:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, cl             ;703.2
                                ; LOE eax edx ebx ebp esi edi
$B267$5:                        ; Preds $B267$3 $B267$4
$LN2595:

;;; 
;;; 	*a = (unsigned short)v;

        movzx     ecx, dx                                       ;711.23
$LN2596:

;;; 
;;; 	if (v & 0x10000)

        test      edx, 65536                                    ;713.10
$LN2597:
        mov       WORD PTR [eax], cx                            ;711.2
$LN2598:
        je        $B267$7       ; Prob 60%                      ;713.2
                                ; LOE eax ecx ebx ebp esi edi
$B267$6:                        ; Preds $B267$5
$LN2599:

;;; 		regs.b.f |= FLAGS_CF;

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;714.3
        or        edx, -255                                     ;714.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;714.3
$LN2600:

;;; 	if (!*a)

        movzx     ecx, WORD PTR [eax]                           ;715.8
                                ; LOE ecx ebx ebp esi edi
$B267$7:                        ; Preds $B267$6 $B267$5
$LN2601:
        test      ecx, ecx                                      ;715.2
        jne       $B267$9       ; Prob 50%                      ;715.2
                                ; LOE ebx ebp esi edi
$B267$8:                        ; Preds $B267$7
$LN2602:

;;; 		regs.b.f |= FLAGS_ZF;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;716.3
        or        eax, -192                                     ;716.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;716.3
                                ; LOE ebx ebp esi edi
$B267$9:                        ; Preds $B267$8 $B267$7

;;; }

$LN2603:
        ret                                                     ;717.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc16@@YAXPAG0@Z ENDP
.LN?adc16@@YAXPAG0@Z:
;?adc16@@YAXPAG0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc16@@YAXPAG0@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_imm16@@YAGXZ
; -- Begin  ?get_imm16@@YAGXZ
; mark_begin;
       ALIGN     4

?get_imm16@@YAGXZ	PROC NEAR PRIVATE
$B268$1:                        ; Preds $B268$0

;;; {

$LN2604:
        push      esi                                           ;750.1
$LN2605:

;;; 	unsigned short v;
;;; 	v = peekwc(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;752.13
$LN2606:
        call      ?peekwc$@@YAGG@Z                              ;752.6
                                ; LOE eax ebx ebp esi edi
$B268$2:                        ; Preds $B268$1
$LN2607:

;;; 	regs.pc += 2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;753.2
        add       edx, 2                                        ;753.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;753.2
$LN2608:

;;; return v;

        pop       ecx                                           ;754.8
        ret                                                     ;754.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_imm16@@YAGXZ ENDP
.LN?get_imm16@@YAGXZ:
;?get_imm16@@YAGXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_imm16@@YAGXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?peekwc@@YAGG@Z
; -- Begin  ?peekwc@@YAGG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?peekwc@@YAGG@Z

?peekwc@@YAGG@Z	PROC NEAR
; parameter 1(a): eax
$B269$1:                        ; Preds $B269$0

;;; {

$LN2609:
        movzx     eax, WORD PTR [esp+4]                         ;84.1
	PUBLIC   ?peekwc$@@YAGG@Z
?peekwc$@@YAGG@Z::                                              ;
        push      esi                                           ;84.1
        push      ebp                                           ;84.1
        mov       esi, eax                                      ;84.1
        push      esi                                           ;84.1
$LN2610:

;;; 	unsigned short p;
;;; 	p = machine->peekc(a);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;86.15
        call      ?peekc@MACHINE@@QAEEG@Z                       ;86.15
                                ; LOE eax ebx esi edi
$B269$2:                        ; Preds $B269$1
$LN2611:

;;; 	p |= (unsigned short)machine->peekc(a+1)<<8;

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;87.32
$LN2612:
        movzx     ebp, al                                       ;86.15
$LN2613:
        add       esi, 1                                        ;87.40
        movzx     edx, si                                       ;87.40
        push      edx                                           ;87.40
$LN2614:
        call      ?peekc@MACHINE@@QAEEG@Z                       ;87.32
                                ; LOE eax ebx ebp edi
$B269$3:                        ; Preds $B269$2
$LN2615:
        shl       eax, 8                                        ;87.44
$LN2616:
        or        ebp, eax                                      ;87.2
        movzx     eax, bp                                       ;87.2

;;; return p;

$LN2617:
        pop       ebp                                           ;88.8
        pop       esi                                           ;88.8
        ret                                                     ;88.8
        ALIGN     4
                                ; LOE
; mark_end;
?peekwc@@YAGG@Z ENDP
.LN?peekwc@@YAGG@Z:
;?peekwc@@YAGG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?peekwc@@YAGG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reti@@YAXXZ
; -- Begin  ?reti@@YAXXZ
; mark_begin;
       ALIGN     4

?reti@@YAXXZ	PROC NEAR PRIVATE
$B270$1:                        ; Preds $B270$0

;;; {

$LN2618:
$LN2619:

;;; 	regs.pc = pop();

        call      ?pop@@YAGXZ                                   ;441.12
                                ; LOE eax ebx ebp esi edi
$B270$2:                        ; Preds $B270$1
$LN2620:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;441.2

;;; }

$LN2621:
        ret                                                     ;442.1
        ALIGN     4
                                ; LOE
; mark_end;
?reti@@YAXXZ ENDP
.LN?reti@@YAXXZ:
;?reti@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reti@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retn@@YAXXZ
; -- Begin  ?retn@@YAXXZ
; mark_begin;
       ALIGN     4

?retn@@YAXXZ	PROC NEAR PRIVATE
$B271$1:                        ; Preds $B271$0

;;; {

$LN2622:
$LN2623:

;;; 	regs.iff1 = regs.iff2;

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+16         ;435.14
$LN2624:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+15, al          ;435.2
$LN2625:

;;; 	regs.pc = pop();

        call      ?pop@@YAGXZ                                   ;436.12
                                ; LOE eax ebx ebp esi edi
$B271$2:                        ; Preds $B271$1
$LN2626:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;436.2

;;; }

$LN2627:
        ret                                                     ;437.1
        ALIGN     4
                                ; LOE
; mark_end;
?retn@@YAXXZ ENDP
.LN?retn@@YAXXZ:
;?retn@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retn@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?setr@@YAXE@Z
; -- Begin  ?setr@@YAXE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?setr@@YAXE@Z

?setr@@YAXE@Z	PROC NEAR
; parameter 1(r): eax
$B272$1:                        ; Preds $B272$0

;;; {

$LN2628:
        movzx     eax, BYTE PTR [esp+4]                         ;768.1
	PUBLIC   ?setr$@@YAXE@Z
?setr$@@YAXE@Z::                                                ;
$LN2629:

;;; 	regs.r = r;

        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, al          ;769.2
$LN2630:

;;; 	regs.r7 = r&0x80;

        and       eax, -128                                     ;770.14
$LN2631:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+14, al          ;770.2

;;; }

$LN2632:
        ret                                                     ;771.1
        ALIGN     4
                                ; LOE
; mark_end;
?setr@@YAXE@Z ENDP
.LN?setr@@YAXE@Z:
;?setr@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?setr@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_i8@@YAXXZ
; -- Begin  ?xor_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_i8@@YAXXZ	PROC NEAR PRIVATE
$B273$1:                        ; Preds $B273$0

;;; {

$LN2633:
        push      esi                                           ;2864.1
$LN2634:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2865.2
$LN2635:

;;; 	xor(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2866.6
        push      ecx                                           ;2866.6
$LN2636:
        add       eax, 7                                        ;2865.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2865.2
$LN2637:
        lea       edx, DWORD PTR [ecx+1]                        ;2866.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2866.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2866.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2866.6
                                ; LOE eax ebx ebp esi edi
$B273$2:                        ; Preds $B273$1
$LN2638:
        call      ?xor@@YAXE@Z                                  ;2866.2
                                ; LOE ebx ebp esi edi
$B273$3:                        ; Preds $B273$2
$LN2639:

;;; }

        pop       ecx                                           ;2867.1
        ret                                                     ;2867.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_i8@@YAXXZ ENDP
.LN?xor_i8@@YAXXZ:
;?xor_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_28h@@YAXXZ
; -- Begin  ?rst_28h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_28h@@YAXXZ	PROC NEAR PRIVATE
$B274$1:                        ; Preds $B274$0

;;; {

$LN2640:
        push      esi                                           ;2870.1
$LN2641:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2871.2
$LN2642:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2872.7
$LN2643:
        add       edx, 11                                       ;2871.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2871.2
$LN2644:
        call      ?push@@YAXG@Z                                 ;2872.2
                                ; LOE ebx ebp esi edi
$B274$2:                        ; Preds $B274$1
$LN2645:

;;; 	regs.pc = 0x28;

        mov       eax, 40                                       ;2873.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2873.2
$LN2646:

;;; } 

        pop       ecx                                           ;2874.1
        ret                                                     ;2874.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_28h@@YAXXZ ENDP
.LN?rst_28h@@YAXXZ:
;?rst_28h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_28h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retp@@YAXXZ
; -- Begin  ?retp@@YAXXZ
; mark_begin;
       ALIGN     4

?retp@@YAXXZ	PROC NEAR PRIVATE
$B275$1:                        ; Preds $B275$0

;;; {

$LN2647:
$LN2648:

;;; 	if (!(regs.b.f & FLAGS_SF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2878.8
$LN2649:
        test      eax, 128                                      ;2878.19
$LN2650:
        je        $B275$3       ; Prob 29%                      ;2878.2
                                ; LOE ebx ebp esi edi
$B275$2:                        ; Preds $B275$1
$LN2651:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2885.3
        add       eax, 5                                        ;2885.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2885.3
        ret                                                     ;2885.3
                                ; LOE ebx ebp esi edi
$B275$3:                        ; Preds $B275$1
$LN2652:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2880.3
        add       eax, 11                                       ;2880.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2880.3
$LN2653:
        call      ?pop@@YAGXZ                                   ;2881.13
                                ; LOE eax ebx ebp esi edi
$B275$4:                        ; Preds $B275$3
$LN2654:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2881.3
                                ; LOE ebx ebp esi edi
$B275$5:                        ; Preds $B275$4

;;; 	}
;;; }

$LN2655:
        ret                                                     ;2887.1
        ALIGN     4
                                ; LOE
; mark_end;
?retp@@YAXXZ ENDP
.LN?retp@@YAXXZ:
;?retp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop_af@@YAXXZ
; -- Begin  ?pop_af@@YAXXZ
; mark_begin;
       ALIGN     4

?pop_af@@YAXXZ	PROC NEAR PRIVATE
$B276$1:                        ; Preds $B276$0

;;; {

$LN2656:
$LN2657:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2891.2
        add       eax, 10                                       ;2891.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2891.2
$LN2658:

;;; 	regs.w.af = pop();

        call      ?pop@@YAGXZ                                   ;2892.14
                                ; LOE eax ebx ebp esi edi
$B276$2:                        ; Preds $B276$1
$LN2659:
        mov       WORD PTR ?regs@@4UREG_PACK@@A, ax             ;2892.2

;;; }

$LN2660:
        ret                                                     ;2893.1
        ALIGN     4
                                ; LOE
; mark_end;
?pop_af@@YAXXZ ENDP
.LN?pop_af@@YAXXZ:
;?pop_af@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop_af@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_pi16@@YAXXZ
; -- Begin  ?jp_pi16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_pi16@@YAXXZ	PROC NEAR PRIVATE
$B277$1:                        ; Preds $B277$0

;;; {

$LN2661:
$LN2662:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2897.2
$LN2663:

;;; 	if (!(regs.b.f & FLAGS_SF))

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2898.8
$LN2664:
        add       eax, 10                                       ;2897.2
$LN2665:
        test      edx, 128                                      ;2898.19
$LN2666:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2897.2
$LN2667:
        je        $B277$3       ; Prob 29%                      ;2898.2
                                ; LOE ebx ebp esi edi
$B277$2:                        ; Preds $B277$1
$LN2668:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2901.3
        add       eax, 2                                        ;2901.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2901.3
        ret                                                     ;2901.3
                                ; LOE ebx ebp esi edi
$B277$3:                        ; Preds $B277$1
$LN2669:
        call      ?get_imm16@@YAGXZ                             ;2899.13
                                ; LOE eax ebx ebp esi edi
$B277$4:                        ; Preds $B277$3
$LN2670:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2899.3
                                ; LOE ebx ebp esi edi
$B277$5:                        ; Preds $B277$4

;;; }

$LN2671:
        ret                                                     ;2902.1
        ALIGN     4
                                ; LOE
; mark_end;
?jp_pi16@@YAXXZ ENDP
.LN?jp_pi16@@YAXXZ:
;?jp_pi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_pi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?di@@YAXXZ
; -- Begin  ?di@@YAXXZ
; mark_begin;
       ALIGN     4

?di@@YAXXZ	PROC NEAR PRIVATE
$B278$1:                        ; Preds $B278$0

;;; {

$LN2672:
$LN2673:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2906.2
        add       eax, 4                                        ;2906.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2906.2
$LN2674:

;;; 	regs.iff1=regs.iff2=0;

        xor       edx, edx                                      ;2907.12
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+16, dl          ;2907.12
$LN2675:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+15, dl          ;2907.2

;;; }

$LN2676:
        ret                                                     ;2908.1
        ALIGN     4
                                ; LOE
; mark_end;
?di@@YAXXZ ENDP
.LN?di@@YAXXZ:
;?di@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?di@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_pi16@@YAXXZ
; -- Begin  ?call_pi16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_pi16@@YAXXZ	PROC NEAR PRIVATE
$B279$1:                        ; Preds $B279$0

;;; {

$LN2677:
        push      edi                                           ;2911.1
        push      esi                                           ;2911.1
$LN2678:

;;; 	if (!(regs.b.f & FLAGS_SF))

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2912.8
$LN2679:
        test      eax, 128                                      ;2912.19
$LN2680:
        je        $B279$3       ; Prob 29%                      ;2912.2
                                ; LOE ebx ebp esi
$B279$2:                        ; Preds $B279$1
$LN2681:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2922.3
$LN2682:

;;; 		regs.pc+=2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2923.3
$LN2683:
        add       eax, 10                                       ;2922.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2922.3
$LN2684:
        add       edx, 2                                        ;2923.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2923.3
        pop       ecx                                           ;2923.3
        pop       edi                                           ;2923.3
        ret                                                     ;2923.3
                                ; LOE ebx ebp esi
$B279$3:                        ; Preds $B279$1
$LN2685:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2915.3
        add       eax, 17                                       ;2915.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2915.3
$LN2686:
        call      ?get_imm16@@YAGXZ                             ;2916.7
                                ; LOE eax ebx ebp esi
$B279$9:                        ; Preds $B279$3
        mov       edi, eax                                      ;2916.7
                                ; LOE ebx ebp esi edi
$B279$4:                        ; Preds $B279$9
$LN2687:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2917.8
$LN2688:
        call      ?push@@YAXG@Z                                 ;2917.3
                                ; LOE ebx ebp esi edi
$B279$5:                        ; Preds $B279$4
$LN2689:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, di          ;2918.3
                                ; LOE ebx ebp esi
$B279$6:                        ; Preds $B279$5
$LN2690:

;;; 	}
;;; }

        pop       ecx                                           ;2925.1
        pop       edi                                           ;2925.1
        ret                                                     ;2925.1
        ALIGN     4
                                ; LOE
; mark_end;
?call_pi16@@YAXXZ ENDP
.LN?call_pi16@@YAXXZ:
;?call_pi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_pi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push_af@@YAXXZ
; -- Begin  ?push_af@@YAXXZ
; mark_begin;
       ALIGN     4

?push_af@@YAXXZ	PROC NEAR PRIVATE
$B280$1:                        ; Preds $B280$0

;;; {

$LN2691:
        push      esi                                           ;2928.1
$LN2692:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2929.2
$LN2693:

;;; 	push(regs.w.af);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A            ;2930.7
$LN2694:
        add       edx, 11                                       ;2929.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2929.2
$LN2695:
        call      ?push@@YAXG@Z                                 ;2930.2
                                ; LOE ebx ebp esi edi
$B280$2:                        ; Preds $B280$1
$LN2696:

;;; }

        pop       ecx                                           ;2931.1
        ret                                                     ;2931.1
        ALIGN     4
                                ; LOE
; mark_end;
?push_af@@YAXXZ ENDP
.LN?push_af@@YAXXZ:
;?push_af@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push_af@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_i8@@YAXXZ
; -- Begin  ?or_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?or_i8@@YAXXZ	PROC NEAR PRIVATE
$B281$1:                        ; Preds $B281$0

;;; {

$LN2697:
        push      esi                                           ;2934.1
$LN2698:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2935.2
$LN2699:

;;; 	or(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2936.5
        push      ecx                                           ;2936.5
$LN2700:
        add       eax, 7                                        ;2935.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2935.2
$LN2701:
        lea       edx, DWORD PTR [ecx+1]                        ;2936.5
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2936.5
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2936.5
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2936.5
                                ; LOE eax ebx ebp esi edi
$B281$2:                        ; Preds $B281$1
$LN2702:
        call      ?or@@YAXE@Z                                   ;2936.2
                                ; LOE ebx ebp esi edi
$B281$3:                        ; Preds $B281$2
$LN2703:

;;; }

        pop       ecx                                           ;2937.1
        ret                                                     ;2937.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_i8@@YAXXZ ENDP
.LN?or_i8@@YAXXZ:
;?or_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_30h@@YAXXZ
; -- Begin  ?rst_30h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_30h@@YAXXZ	PROC NEAR PRIVATE
$B282$1:                        ; Preds $B282$0

;;; {

$LN2704:
        push      esi                                           ;2940.1
$LN2705:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;2941.2
$LN2706:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2942.7
$LN2707:
        add       edx, 11                                       ;2941.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;2941.2
$LN2708:
        call      ?push@@YAXG@Z                                 ;2942.2
                                ; LOE ebx ebp esi edi
$B282$2:                        ; Preds $B282$1
$LN2709:

;;; 	regs.pc = 0x30;

        mov       eax, 48                                       ;2943.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2943.2
$LN2710:

;;; } 

        pop       ecx                                           ;2944.1
        ret                                                     ;2944.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_30h@@YAXXZ ENDP
.LN?rst_30h@@YAXXZ:
;?rst_30h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_30h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?retm@@YAXXZ
; -- Begin  ?retm@@YAXXZ
; mark_begin;
       ALIGN     4

?retm@@YAXXZ	PROC NEAR PRIVATE
$B283$1:                        ; Preds $B283$0

;;; {

$LN2711:
$LN2712:

;;; 	if (regs.b.f & FLAGS_SF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2948.6
$LN2713:
        test      eax, 128                                      ;2948.17
$LN2714:
        jne       $B283$4       ; Prob 15%                      ;2948.2
                                ; LOE ebx ebp esi edi
$B283$2:                        ; Preds $B283$1
$LN2715:

;;; 	{
;;; 		cycles_used += 11;
;;; 		regs.pc = pop();
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 5;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2955.3
        add       eax, 5                                        ;2955.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2955.3
                                ; LOE ebx ebp esi edi
$B283$3:                        ; Preds $B283$2

;;; 	}
;;; }

$LN2716:
        ret                                                     ;2957.1
                                ; LOE
$B283$4:                        ; Preds $B283$1                 ; Infreq
$LN2717:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2950.3
        add       eax, 11                                       ;2950.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2950.3
$LN2718:
        call      ?pop@@YAGXZ                                   ;2951.13
                                ; LOE eax ebx ebp esi edi
$B283$5:                        ; Preds $B283$4                 ; Infreq
$LN2719:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2951.3
        ret                                                     ;2951.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?retm@@YAXXZ ENDP
.LN?retm@@YAXXZ:
;?retm@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?retm@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_sphl@@YAXXZ
; -- Begin  ?ld_sphl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_sphl@@YAXXZ	PROC NEAR PRIVATE
$B284$1:                        ; Preds $B284$0

;;; {

$LN2720:
$LN2721:

;;; 	cycles_used += 6;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2961.2
$LN2722:

;;; 	regs.sp = regs.w.hl;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2962.12
$LN2723:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, dx           ;2962.2
$LN2724:
        add       eax, 6                                        ;2961.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2961.2

;;; }

$LN2725:
        ret                                                     ;2963.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_sphl@@YAXXZ ENDP
.LN?ld_sphl@@YAXXZ:
;?ld_sphl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_sphl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?jp_mi16@@YAXXZ
; -- Begin  ?jp_mi16@@YAXXZ
; mark_begin;
       ALIGN     4

?jp_mi16@@YAXXZ	PROC NEAR PRIVATE
$B285$1:                        ; Preds $B285$0

;;; {

$LN2726:
$LN2727:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2967.2
$LN2728:

;;; 	if (regs.b.f & FLAGS_SF)

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2968.6
$LN2729:
        add       eax, 10                                       ;2967.2
$LN2730:
        test      edx, 128                                      ;2968.17
$LN2731:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2967.2
$LN2732:
        jne       $B285$4       ; Prob 15%                      ;2968.2
                                ; LOE ebx ebp esi edi
$B285$2:                        ; Preds $B285$1
$LN2733:

;;; 		regs.pc = get_imm16();
;;; 	else
;;; 		regs.pc += 2;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2971.3
        add       eax, 2                                        ;2971.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2971.3
                                ; LOE ebx ebp esi edi
$B285$3:                        ; Preds $B285$2

;;; }

$LN2734:
        ret                                                     ;2972.1
                                ; LOE
$B285$4:                        ; Preds $B285$1                 ; Infreq
$LN2735:
        call      ?get_imm16@@YAGXZ                             ;2969.13
                                ; LOE eax ebx ebp esi edi
$B285$5:                        ; Preds $B285$4                 ; Infreq
$LN2736:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2969.3
        ret                                                     ;2969.3
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?jp_mi16@@YAXXZ ENDP
.LN?jp_mi16@@YAXXZ:
;?jp_mi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?jp_mi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ei@@YAXXZ
; -- Begin  ?ei@@YAXXZ
; mark_begin;
       ALIGN     4

?ei@@YAXXZ	PROC NEAR PRIVATE
$B286$1:                        ; Preds $B286$0

;;; {

$LN2737:
$LN2738:

;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2976.2
$LN2739:

;;; 	regs.iff1=regs.iff2=1;
;;; 	machine->last_was_ei = true;

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2978.2
$LN2740:
        add       eax, 4                                        ;2976.2
$LN2741:
        mov       edx, 1                                        ;2977.12
$LN2742:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2976.2
$LN2743:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+16, dl          ;2977.12
$LN2744:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+15, dl          ;2977.2
$LN2745:
        mov       BYTE PTR [ecx], dl                            ;2978.2

;;; }

$LN2746:
        ret                                                     ;2979.1
        ALIGN     4
                                ; LOE
; mark_end;
?ei@@YAXXZ ENDP
.LN?ei@@YAXXZ:
;?ei@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ei@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?call_mi16@@YAXXZ
; -- Begin  ?call_mi16@@YAXXZ
; mark_begin;
       ALIGN     4

?call_mi16@@YAXXZ	PROC NEAR PRIVATE
$B287$1:                        ; Preds $B287$0

;;; {

$LN2747:
        push      ebp                                           ;2982.1
        push      esi                                           ;2982.1
$LN2748:

;;; 	if (regs.b.f & FLAGS_SF)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A            ;2983.6
$LN2749:
        test      eax, 128                                      ;2983.17
$LN2750:
        jne       $B287$4       ; Prob 15%                      ;2983.2
                                ; LOE ebx esi edi
$B287$2:                        ; Preds $B287$1
$LN2751:

;;; 	{
;;; 		unsigned short t;
;;; 		cycles_used += 17;
;;; 		t = get_imm16();
;;; 		push(regs.pc);
;;; 		regs.pc = t;
;;; 	}
;;; 	else
;;; 	{
;;; 		cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2993.3
$LN2752:

;;; 		regs.pc+=2;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2994.3
$LN2753:
        add       eax, 10                                       ;2993.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2993.3
$LN2754:
        add       edx, 2                                        ;2994.3
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;2994.3
                                ; LOE ebx esi edi
$B287$3:                        ; Preds $B287$2
$LN2755:

;;; 	}
;;; }

        pop       ecx                                           ;2996.1
        pop       ebp                                           ;2996.1
        ret                                                     ;2996.1
                                ; LOE
$B287$4:                        ; Preds $B287$1                 ; Infreq
$LN2756:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2986.3
        add       eax, 17                                       ;2986.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2986.3
$LN2757:
        call      ?get_imm16@@YAGXZ                             ;2987.7
                                ; LOE eax ebx esi edi
$B287$9:                        ; Preds $B287$4                 ; Infreq
        mov       ebp, eax                                      ;2987.7
                                ; LOE ebx ebp esi edi
$B287$5:                        ; Preds $B287$9                 ; Infreq
$LN2758:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2988.8
$LN2759:
        call      ?push@@YAXG@Z                                 ;2988.3
                                ; LOE ebx ebp esi edi
$B287$6:                        ; Preds $B287$5                 ; Infreq
$LN2760:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, bp          ;2989.3
        pop       ecx                                           ;2989.3
        pop       ebp                                           ;2989.3
        ret                                                     ;2989.3
        ALIGN     4
                                ; LOE ebx esi edi
; mark_end;
?call_mi16@@YAXXZ ENDP
.LN?call_mi16@@YAXXZ:
;?call_mi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?call_mi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_i8@@YAXXZ
; -- Begin  ?cp_i8@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_i8@@YAXXZ	PROC NEAR PRIVATE
$B288$1:                        ; Preds $B288$0

;;; {

$LN2761:
        push      esi                                           ;3001.1
$LN2762:

;;; 	cycles_used += 7;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3002.2
$LN2763:

;;; 	cp(get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3003.5
        push      ecx                                           ;3003.5
$LN2764:
        add       eax, 7                                        ;3002.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3002.2
$LN2765:
        lea       edx, DWORD PTR [ecx+1]                        ;3003.5
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3003.5
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3003.5
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3003.5
                                ; LOE eax ebx ebp esi edi
$B288$2:                        ; Preds $B288$1
$LN2766:
        call      ?cp@@YAXE@Z                                   ;3003.2
                                ; LOE ebx ebp esi edi
$B288$3:                        ; Preds $B288$2
$LN2767:

;;; }

        pop       ecx                                           ;3004.1
        ret                                                     ;3004.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_i8@@YAXXZ ENDP
.LN?cp_i8@@YAXXZ:
;?cp_i8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_i8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rst_38h@@YAXXZ
; -- Begin  ?rst_38h@@YAXXZ
; mark_begin;
       ALIGN     4

?rst_38h@@YAXXZ	PROC NEAR PRIVATE
$B289$1:                        ; Preds $B289$0

;;; {

$LN2768:
        push      esi                                           ;3007.1
$LN2769:

;;; 	cycles_used += 11;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3008.2
$LN2770:

;;; 	push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3009.7
$LN2771:
        add       edx, 11                                       ;3008.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3008.2
$LN2772:
        call      ?push@@YAXG@Z                                 ;3009.2
                                ; LOE ebx ebp esi edi
$B289$2:                        ; Preds $B289$1
$LN2773:

;;; 	regs.pc = 0x38;

        mov       eax, 56                                       ;3010.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;3010.2
$LN2774:

;;; } 

        pop       ecx                                           ;3011.1
        ret                                                     ;3011.1
        ALIGN     4
                                ; LOE
; mark_end;
?rst_38h@@YAXXZ ENDP
.LN?rst_38h@@YAXXZ:
;?rst_38h@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rst_38h@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixbc@@YAXXZ
; -- Begin  ?add_ixbc@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixbc@@YAXXZ	PROC NEAR PRIVATE
$B290$1:                        ; Preds $B290$0

;;; {

$LN2775:
        sub       esp, 8                                        ;3019.1
$LN2776:

;;; 	cycles_used += 15;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;3020.2
$LN2777:

;;; 	add16(&regs.ix[ix_iy].i, regs.w.bc);

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3021.22
$LN2778:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[edx+edx+20] ;3021.2
$LN2779:
        add       ecx, 15                                       ;3020.2
$LN2780:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+2          ;3021.27
$LN2781:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;3020.2
$LN2782:
        call      ?add16@@YAXPAGG@Z                             ;3021.2
                                ; LOE ebx ebp esi edi
$B290$2:                        ; Preds $B290$1
$LN2783:

;;; }

        add       esp, 8                                        ;3022.1
        ret                                                     ;3022.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixbc@@YAXXZ ENDP
.LN?add_ixbc@@YAXXZ:
;?add_ixbc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixbc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixde@@YAXXZ
; -- Begin  ?add_ixde@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixde@@YAXXZ	PROC NEAR PRIVATE
$B291$1:                        ; Preds $B291$0

;;; {

$LN2784:
        sub       esp, 8                                        ;3025.1
$LN2785:

;;; 	cycles_used += 15;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;3026.2
$LN2786:

;;; 	add16(&regs.ix[ix_iy].i, regs.w.de);

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3027.22
$LN2787:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[edx+edx+20] ;3027.2
$LN2788:
        add       ecx, 15                                       ;3026.2
$LN2789:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;3027.27
$LN2790:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;3026.2
$LN2791:
        call      ?add16@@YAXPAGG@Z                             ;3027.2
                                ; LOE ebx ebp esi edi
$B291$2:                        ; Preds $B291$1
$LN2792:

;;; }

        add       esp, 8                                        ;3028.1
        ret                                                     ;3028.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixde@@YAXXZ ENDP
.LN?add_ixde@@YAXXZ:
;?add_ixde@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixde@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixi16@@YAXXZ
; -- Begin  ?ld_ixi16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixi16@@YAXXZ	PROC NEAR PRIVATE
$B292$1:                        ; Preds $B292$0

;;; {

$LN2793:
$LN2794:

;;; 	cycles_used += 14;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3032.2
        add       eax, 14                                       ;3032.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3032.2
$LN2795:

;;; 	regs.ix[ix_iy].i = get_imm16();

        call      ?get_imm16@@YAGXZ                             ;3033.21
                                ; LOE eax ebx ebp esi edi
$B292$2:                        ; Preds $B292$1
$LN2796:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3033.15
$LN2797:
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20], ax ;3033.2

;;; }

$LN2798:
        ret                                                     ;3034.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixi16@@YAXXZ ENDP
.LN?ld_ixi16@@YAXXZ:
;?ld_ixi16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixi16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_i16ix@@YAXXZ
; -- Begin  ?ld_i16ix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_i16ix@@YAXXZ	PROC NEAR PRIVATE
$B293$1:                        ; Preds $B293$0

;;; {

$LN2799:
        sub       esp, 8                                        ;3037.1
$LN2800:

;;; 	cycles_used += 20;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3038.2
        add       eax, 20                                       ;3038.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3038.2
$LN2801:

;;; 	pokew(get_imm16(), regs.ix[ix_iy].i);

        call      ?get_imm16@@YAGXZ                             ;3039.8
                                ; LOE eax ebx ebp esi edi
$B293$2:                        ; Preds $B293$1
$LN2802:
        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3039.34
$LN2803:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3039.21
$LN2804:
        call      ?pokew@@YAXGG@Z                               ;3039.2
                                ; LOE ebx ebp esi edi
$B293$3:                        ; Preds $B293$2
$LN2805:

;;; }

        add       esp, 8                                        ;3040.1
        ret                                                     ;3040.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_i16ix@@YAXXZ ENDP
.LN?ld_i16ix@@YAXXZ:
;?ld_i16ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_i16ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_ix@@YAXXZ
; -- Begin  ?inc_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_ix@@YAXXZ	PROC NEAR PRIVATE
$B294$1:                        ; Preds $B294$0

;;; {

$LN2806:
$LN2807:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3044.2
$LN2808:

;;; 	regs.ix[ix_iy].i++;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3045.15
$LN2809:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3045.2
$LN2810:
        add       eax, 10                                       ;3044.2
$LN2811:
        add       edx, 1                                        ;3045.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dx ;3045.2
$LN2812:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3044.2

;;; }

$LN2813:
        ret                                                     ;3046.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_ix@@YAXXZ ENDP
.LN?inc_ix@@YAXXZ:
;?inc_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_ixh@@YAXXZ
; -- Begin  ?inc_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_ixh@@YAXXZ	PROC NEAR PRIVATE
$B295$1:                        ; Preds $B295$0

;;; {

$LN2814:
        push      esi                                           ;3049.1
$LN2815:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3050.2
$LN2816:

;;; 	inc8(&regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3051.21
$LN2817:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[ecx+ecx+21] ;3051.2
$LN2818:
        add       edx, 8                                        ;3050.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3050.2
$LN2819:
        call      ?inc8@@YAXPAE@Z                               ;3051.2
                                ; LOE ebx ebp esi edi
$B295$2:                        ; Preds $B295$1
$LN2820:

;;; }

        pop       ecx                                           ;3052.1
        ret                                                     ;3052.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_ixh@@YAXXZ ENDP
.LN?inc_ixh@@YAXXZ:
;?inc_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_ixh@@YAXXZ
; -- Begin  ?dec_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_ixh@@YAXXZ	PROC NEAR PRIVATE
$B296$1:                        ; Preds $B296$0

;;; {

$LN2821:
        push      esi                                           ;3055.1
$LN2822:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3056.2
$LN2823:

;;; 	dec8(&regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3057.21
$LN2824:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[ecx+ecx+21] ;3057.2
$LN2825:
        add       edx, 8                                        ;3056.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3056.2
$LN2826:
        call      ?dec8@@YAXPAE@Z                               ;3057.2
                                ; LOE ebx ebp esi edi
$B296$2:                        ; Preds $B296$1
$LN2827:

;;; }

        pop       ecx                                           ;3058.1
        ret                                                     ;3058.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_ixh@@YAXXZ ENDP
.LN?dec_ixh@@YAXXZ:
;?dec_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhi8@@YAXXZ
; -- Begin  ?ld_ixhi8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhi8@@YAXXZ	PROC NEAR PRIVATE
$B297$1:                        ; Preds $B297$0

;;; {

$LN2828:
$LN2829:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3062.2
$LN2830:

;;; 	regs.ix[ix_iy].b.h = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3063.23
        push      ecx                                           ;3063.23
$LN2831:
        add       eax, 8                                        ;3062.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3062.2
$LN2832:
        lea       edx, DWORD PTR [ecx+1]                        ;3063.23
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3063.23
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3063.23
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3063.23
                                ; LOE eax ebx ebp esi edi
$B297$2:                        ; Preds $B297$1
$LN2833:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3063.15
$LN2834:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21], al ;3063.2

;;; }

$LN2835:
        ret                                                     ;3064.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhi8@@YAXXZ ENDP
.LN?ld_ixhi8@@YAXXZ:
;?ld_ixhi8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhi8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixix@@YAXXZ
; -- Begin  ?add_ixix@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixix@@YAXXZ	PROC NEAR PRIVATE
$B298$1:                        ; Preds $B298$0

;;; {

$LN2836:
        sub       esp, 8                                        ;3067.1
$LN2837:

;;; 	cycles_used += 15;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;3068.2
$LN2838:

;;; 	add16(&regs.ix[ix_iy].i, regs.ix[ix_iy].i);

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3069.22
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[edx+edx+20] ;
$LN2839:
        movzx     edx, WORD PTR [eax]                           ;3069.27
$LN2840:
        add       ecx, 15                                       ;3068.2
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;3068.2
$LN2841:
        call      ?add16@@YAXPAGG@Z                             ;3069.2
                                ; LOE ebx ebp esi edi
$B298$2:                        ; Preds $B298$1
$LN2842:

;;; }

        add       esp, 8                                        ;3070.1
        ret                                                     ;3070.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixix@@YAXXZ ENDP
.LN?add_ixix@@YAXXZ:
;?add_ixix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixci16@@YAXXZ
; -- Begin  ?ld_ixci16@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixci16@@YAXXZ	PROC NEAR PRIVATE
$B299$1:                        ; Preds $B299$0

;;; {

$LN2843:
        push      esi                                           ;3073.1
$LN2844:

;;; 	cycles_used += 20;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3074.2
        add       eax, 20                                       ;3074.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3074.2
$LN2845:

;;; 	regs.ix[ix_iy].i = peekw(get_imm16());

        call      ?get_imm16@@YAGXZ                             ;3075.27
                                ; LOE eax ebx ebp esi edi
$B299$2:                        ; Preds $B299$1
$LN2846:
        call      ?peekw$@@YAGG@Z                               ;3075.21
                                ; LOE eax ebx ebp esi edi
$B299$3:                        ; Preds $B299$2
$LN2847:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3075.15
$LN2848:
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20], ax ;3075.2
$LN2849:

;;; }

        pop       ecx                                           ;3076.1
        ret                                                     ;3076.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixci16@@YAXXZ ENDP
.LN?ld_ixci16@@YAXXZ:
;?ld_ixci16@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixci16@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_ix@@YAXXZ
; -- Begin  ?dec_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_ix@@YAXXZ	PROC NEAR PRIVATE
$B300$1:                        ; Preds $B300$0

;;; {

$LN2850:
$LN2851:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3080.2
$LN2852:

;;; 	regs.ix[ix_iy].i--;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3081.15
$LN2853:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3081.2
$LN2854:
        add       eax, 10                                       ;3080.2
$LN2855:
        add       edx, -1                                       ;3081.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dx ;3081.2
$LN2856:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3080.2

;;; }

$LN2857:
        ret                                                     ;3082.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_ix@@YAXXZ ENDP
.LN?dec_ix@@YAXXZ:
;?dec_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_ixl@@YAXXZ
; -- Begin  ?inc_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_ixl@@YAXXZ	PROC NEAR PRIVATE
$B301$1:                        ; Preds $B301$0

;;; {

$LN2858:
        push      esi                                           ;3085.1
$LN2859:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3086.2
$LN2860:

;;; 	inc8(&regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3087.21
$LN2861:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[ecx+ecx+20] ;3087.2
$LN2862:
        add       edx, 8                                        ;3086.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3086.2
$LN2863:
        call      ?inc8@@YAXPAE@Z                               ;3087.2
                                ; LOE ebx ebp esi edi
$B301$2:                        ; Preds $B301$1
$LN2864:

;;; }

        pop       ecx                                           ;3088.1
        ret                                                     ;3088.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_ixl@@YAXXZ ENDP
.LN?inc_ixl@@YAXXZ:
;?inc_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_ixl@@YAXXZ
; -- Begin  ?dec_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_ixl@@YAXXZ	PROC NEAR PRIVATE
$B302$1:                        ; Preds $B302$0

;;; {

$LN2865:
        push      esi                                           ;3091.1
$LN2866:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3092.2
$LN2867:

;;; 	dec8(&regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3093.21
$LN2868:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[ecx+ecx+20] ;3093.2
$LN2869:
        add       edx, 8                                        ;3092.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3092.2
$LN2870:
        call      ?dec8@@YAXPAE@Z                               ;3093.2
                                ; LOE ebx ebp esi edi
$B302$2:                        ; Preds $B302$1
$LN2871:

;;; }

        pop       ecx                                           ;3094.1
        ret                                                     ;3094.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_ixl@@YAXXZ ENDP
.LN?dec_ixl@@YAXXZ:
;?dec_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixli8@@YAXXZ
; -- Begin  ?ld_ixli8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixli8@@YAXXZ	PROC NEAR PRIVATE
$B303$1:                        ; Preds $B303$0

;;; {

$LN2872:
$LN2873:

;;; 	cycles_used += 11;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3098.2
$LN2874:

;;; 	regs.ix[ix_iy].b.l = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3099.23
        push      ecx                                           ;3099.23
$LN2875:
        add       eax, 11                                       ;3098.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3098.2
$LN2876:
        lea       edx, DWORD PTR [ecx+1]                        ;3099.23
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3099.23
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3099.23
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3099.23
                                ; LOE eax ebx ebp esi edi
$B303$2:                        ; Preds $B303$1
$LN2877:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3099.15
$LN2878:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20], al ;3099.2

;;; }

$LN2879:
        ret                                                     ;3100.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixli8@@YAXXZ ENDP
.LN?ld_ixli8@@YAXXZ:
;?ld_ixli8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixli8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?inc_cix@@YAXXZ
; -- Begin  ?inc_cix@@YAXXZ
; mark_begin;
       ALIGN     4

?inc_cix@@YAXXZ	PROC NEAR PRIVATE
$B304$1:                        ; Preds $B304$0

;;; {

$LN2880:
        push      esi                                           ;3103.1
$LN2881:

;;; 	cycles_used += 23;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3104.2
$LN2882:

;;; 	inc8(machine->peeka(regs.ix[ix_iy].i + (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3105.54
        push      ecx                                           ;3105.54
$LN2883:
        add       eax, 23                                       ;3104.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3104.2
$LN2884:
        lea       edx, DWORD PTR [ecx+1]                        ;3105.54
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3105.54
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3105.54
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3105.54
                                ; LOE eax ebx ebp esi edi
$B304$2:                        ; Preds $B304$1
$LN2885:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3105.35
$LN2886:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3105.22
$LN2887:
        movsx     eax, al                                       ;3105.54
        add       ecx, eax                                      ;3105.54
        movzx     eax, cx                                       ;3105.54
$LN2888:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3105.16
$LN2889:
        push      eax                                           ;3105.54
$LN2890:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;3105.16
                                ; LOE eax ebx ebp esi edi
$B304$3:                        ; Preds $B304$2
$LN2891:
        call      ?inc8@@YAXPAE@Z                               ;3105.2
                                ; LOE ebx ebp esi edi
$B304$4:                        ; Preds $B304$3
$LN2892:

;;; }

        pop       ecx                                           ;3106.1
        ret                                                     ;3106.1
        ALIGN     4
                                ; LOE
; mark_end;
?inc_cix@@YAXXZ ENDP
.LN?inc_cix@@YAXXZ:
;?inc_cix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?inc_cix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dec_cix@@YAXXZ
; -- Begin  ?dec_cix@@YAXXZ
; mark_begin;
       ALIGN     4

?dec_cix@@YAXXZ	PROC NEAR PRIVATE
$B305$1:                        ; Preds $B305$0

;;; {

$LN2893:
        push      esi                                           ;3109.1
$LN2894:

;;; 	cycles_used += 23;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3110.2
$LN2895:

;;; 	dec8(machine->peeka(regs.ix[ix_iy].i + (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3111.54
        push      ecx                                           ;3111.54
$LN2896:
        add       eax, 23                                       ;3110.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3110.2
$LN2897:
        lea       edx, DWORD PTR [ecx+1]                        ;3111.54
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3111.54
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3111.54
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3111.54
                                ; LOE eax ebx ebp esi edi
$B305$2:                        ; Preds $B305$1
$LN2898:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3111.35
$LN2899:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3111.22
$LN2900:
        movsx     eax, al                                       ;3111.54
        add       ecx, eax                                      ;3111.54
        movzx     eax, cx                                       ;3111.54
$LN2901:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3111.16
$LN2902:
        push      eax                                           ;3111.54
$LN2903:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;3111.16
                                ; LOE eax ebx ebp esi edi
$B305$3:                        ; Preds $B305$2
$LN2904:
        call      ?dec8@@YAXPAE@Z                               ;3111.2
                                ; LOE ebx ebp esi edi
$B305$4:                        ; Preds $B305$3
$LN2905:

;;; }

        pop       ecx                                           ;3112.1
        ret                                                     ;3112.1
        ALIGN     4
                                ; LOE
; mark_end;
?dec_cix@@YAXXZ ENDP
.LN?dec_cix@@YAXXZ:
;?dec_cix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dec_cix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixi8@@YAXXZ
; -- Begin  ?ld_ixi8@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixi8@@YAXXZ	PROC NEAR PRIVATE
$B306$1:                        ; Preds $B306$0

;;; {

$LN2906:
        push      esi                                           ;3115.1
$LN2907:

;;; 	offset_type o;
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3117.2
        add       eax, 19                                       ;3117.2
$LN2908:

;;; 	o = get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3118.6
$LN2909:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3117.2
$LN2910:
        push      ecx                                           ;3118.6
        lea       edx, DWORD PTR [ecx+1]                        ;3118.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3118.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3118.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3118.6
                                ; LOE eax ebx ebp edi
$B306$2:                        ; Preds $B306$1
$LN2911:

;;; 	machine->poke(regs.ix[ix_iy].i + o, get_imm8());

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3119.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3119.38
        push      edx                                           ;3119.38
$LN2912:
        movsx     esi, al                                       ;3118.6
$LN2913:
        lea       eax, DWORD PTR [edx+1]                        ;3119.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;3119.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3119.38
                                ; LOE eax ebx ebp esi edi
$B306$3:                        ; Preds $B306$2
$LN2914:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3119.29
$LN2915:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3119.16
$LN2916:
        push      eax                                           ;3119.38
$LN2917:
        add       ecx, esi                                      ;3119.35
        movzx     esi, cx                                       ;3119.35
$LN2918:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3119.11
$LN2919:
        push      esi                                           ;3119.38
$LN2920:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3119.11
                                ; LOE ebx ebp edi
$B306$4:                        ; Preds $B306$3

;;; }

$LN2921:
        pop       esi                                           ;3120.1
        ret                                                     ;3120.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixi8@@YAXXZ ENDP
.LN?ld_ixi8@@YAXXZ:
;?ld_ixi8@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixi8@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixsp@@YAXXZ
; -- Begin  ?add_ixsp@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixsp@@YAXXZ	PROC NEAR PRIVATE
$B307$1:                        ; Preds $B307$0

;;; {

$LN2922:
        sub       esp, 8                                        ;3123.1
$LN2923:

;;; 	cycles_used += 15;

        mov       ecx, DWORD PTR ?cycles_used@@3IA              ;3124.2
$LN2924:

;;; 	add16(&regs.ix[ix_iy].i, regs.sp);

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3125.22
$LN2925:
        lea       eax, DWORD PTR ?regs@@4UREG_PACK@@A[edx+edx+20] ;3125.2
$LN2926:
        add       ecx, 15                                       ;3124.2
$LN2927:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;3125.27
$LN2928:
        mov       DWORD PTR ?cycles_used@@3IA, ecx              ;3124.2
$LN2929:
        call      ?add16@@YAXPAGG@Z                             ;3125.2
                                ; LOE ebx ebp esi edi
$B307$2:                        ; Preds $B307$1
$LN2930:

;;; }

        add       esp, 8                                        ;3126.1
        ret                                                     ;3126.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixsp@@YAXXZ ENDP
.LN?add_ixsp@@YAXXZ:
;?add_ixsp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixsp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bixh@@YAXXZ
; -- Begin  ?ld_bixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bixh@@YAXXZ	PROC NEAR PRIVATE
$B308$1:                        ; Preds $B308$0

;;; {

$LN2931:
$LN2932:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3130.2
$LN2933:

;;; 	regs.b.b = regs.ix[ix_iy].b.h;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3131.26
$LN2934:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21] ;3131.13
$LN2935:
        add       eax, 8                                        ;3130.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3130.2
$LN2936:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, cl           ;3131.2

;;; }

$LN2937:
        ret                                                     ;3132.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bixh@@YAXXZ ENDP
.LN?ld_bixh@@YAXXZ:
;?ld_bixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bixl@@YAXXZ
; -- Begin  ?ld_bixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bixl@@YAXXZ	PROC NEAR PRIVATE
$B309$1:                        ; Preds $B309$0

;;; {

$LN2938:
$LN2939:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3135.2
$LN2940:

;;; 	regs.b.b = regs.ix[ix_iy].b.l;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3136.26
$LN2941:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3136.13
$LN2942:
        add       eax, 8                                        ;3135.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3135.2
$LN2943:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, cl           ;3136.2

;;; }

$LN2944:
        ret                                                     ;3137.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bixl@@YAXXZ ENDP
.LN?ld_bixl@@YAXXZ:
;?ld_bixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_bix@@YAXXZ
; -- Begin  ?ld_bix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_bix@@YAXXZ	PROC NEAR PRIVATE
$B310$1:                        ; Preds $B310$0

;;; {

$LN2945:
        push      ebx                                           ;3139.1
$LN2946:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3142.2
        add       eax, 19                                       ;3142.2
$LN2947:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3143.38
$LN2948:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3142.2
$LN2949:
        push      ecx                                           ;3143.38
        lea       edx, DWORD PTR [ecx+1]                        ;3143.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3143.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3143.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3143.38
                                ; LOE eax ebp esi edi
$B310$2:                        ; Preds $B310$1
$LN2950:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3143.20
$LN2951:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3143.7
$LN2952:

;;; 	regs.b.b = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3144.22
$LN2953:
        movsx     eax, al                                       ;3143.38
        add       ebx, eax                                      ;3143.38
        movzx     ebx, bx                                       ;3143.38
$LN2954:
        push      ebx                                           ;3143.2
$LN2955:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3144.22
                                ; LOE eax ebx ebp esi edi
$B310$3:                        ; Preds $B310$2
$LN2956:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+3, al           ;3144.2
$LN2957:

;;; 	regs.secret = (unsigned char)(ea>>8);

        sar       ebx, 8                                        ;3145.36
$LN2958:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3145.2

;;; }

$LN2959:
        pop       ebx                                           ;3146.1
        ret                                                     ;3146.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_bix@@YAXXZ ENDP
.LN?ld_bix@@YAXXZ:
;?ld_bix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_bix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cixh@@YAXXZ
; -- Begin  ?ld_cixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cixh@@YAXXZ	PROC NEAR PRIVATE
$B311$1:                        ; Preds $B311$0

;;; {

$LN2960:
$LN2961:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3150.2
$LN2962:

;;; 	regs.b.c = regs.ix[ix_iy].b.h;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3151.26
$LN2963:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21] ;3151.13
$LN2964:
        add       eax, 8                                        ;3150.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3150.2
$LN2965:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, cl           ;3151.2

;;; }

$LN2966:
        ret                                                     ;3152.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cixh@@YAXXZ ENDP
.LN?ld_cixh@@YAXXZ:
;?ld_cixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cixl@@YAXXZ
; -- Begin  ?ld_cixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cixl@@YAXXZ	PROC NEAR PRIVATE
$B312$1:                        ; Preds $B312$0

;;; {

$LN2967:
$LN2968:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3155.2
$LN2969:

;;; 	regs.b.c = regs.ix[ix_iy].b.l;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3156.26
$LN2970:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3156.13
$LN2971:
        add       eax, 8                                        ;3155.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3155.2
$LN2972:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, cl           ;3156.2

;;; }

$LN2973:
        ret                                                     ;3157.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cixl@@YAXXZ ENDP
.LN?ld_cixl@@YAXXZ:
;?ld_cixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_cix@@YAXXZ
; -- Begin  ?ld_cix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_cix@@YAXXZ	PROC NEAR PRIVATE
$B313$1:                        ; Preds $B313$0

;;; {

$LN2974:
        push      ebx                                           ;3159.1
$LN2975:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3162.2
        add       eax, 19                                       ;3162.2
$LN2976:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3163.38
$LN2977:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3162.2
$LN2978:
        push      ecx                                           ;3163.38
        lea       edx, DWORD PTR [ecx+1]                        ;3163.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3163.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3163.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3163.38
                                ; LOE eax ebp esi edi
$B313$2:                        ; Preds $B313$1
$LN2979:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3163.20
$LN2980:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3163.7
$LN2981:

;;; 	regs.b.c = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3164.22
$LN2982:
        movsx     eax, al                                       ;3163.38
        add       ebx, eax                                      ;3163.38
        movzx     ebx, bx                                       ;3163.38
$LN2983:
        push      ebx                                           ;3163.2
$LN2984:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3164.22
                                ; LOE eax ebx ebp esi edi
$B313$3:                        ; Preds $B313$2
$LN2985:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+2, al           ;3164.2
$LN2986:

;;; 	regs.secret = (unsigned char)(ea>>8);

        sar       ebx, 8                                        ;3165.36
$LN2987:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3165.2

;;; }

$LN2988:
        pop       ebx                                           ;3166.1
        ret                                                     ;3166.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_cix@@YAXXZ ENDP
.LN?ld_cix@@YAXXZ:
;?ld_cix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_cix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dixh@@YAXXZ
; -- Begin  ?ld_dixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dixh@@YAXXZ	PROC NEAR PRIVATE
$B314$1:                        ; Preds $B314$0

;;; {

$LN2989:
$LN2990:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3170.2
$LN2991:

;;; 	regs.b.d = regs.ix[ix_iy].b.h;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3171.26
$LN2992:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21] ;3171.13
$LN2993:
        add       eax, 8                                        ;3170.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3170.2
$LN2994:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, cl           ;3171.2

;;; }

$LN2995:
        ret                                                     ;3172.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dixh@@YAXXZ ENDP
.LN?ld_dixh@@YAXXZ:
;?ld_dixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dixl@@YAXXZ
; -- Begin  ?ld_dixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dixl@@YAXXZ	PROC NEAR PRIVATE
$B315$1:                        ; Preds $B315$0

;;; {

$LN2996:
$LN2997:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3175.2
$LN2998:

;;; 	regs.b.d = regs.ix[ix_iy].b.l;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3176.26
$LN2999:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3176.13
$LN3000:
        add       eax, 8                                        ;3175.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3175.2
$LN3001:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, cl           ;3176.2

;;; }

$LN3002:
        ret                                                     ;3177.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dixl@@YAXXZ ENDP
.LN?ld_dixl@@YAXXZ:
;?ld_dixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_dix@@YAXXZ
; -- Begin  ?ld_dix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_dix@@YAXXZ	PROC NEAR PRIVATE
$B316$1:                        ; Preds $B316$0

;;; {

$LN3003:
        push      ebx                                           ;3179.1
$LN3004:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3182.2
        add       eax, 19                                       ;3182.2
$LN3005:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3183.38
$LN3006:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3182.2
$LN3007:
        push      ecx                                           ;3183.38
        lea       edx, DWORD PTR [ecx+1]                        ;3183.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3183.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3183.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3183.38
                                ; LOE eax ebp esi edi
$B316$2:                        ; Preds $B316$1
$LN3008:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3183.20
$LN3009:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3183.7
$LN3010:

;;; 	regs.b.d = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3184.22
$LN3011:
        movsx     eax, al                                       ;3183.38
        add       ebx, eax                                      ;3183.38
        movzx     ebx, bx                                       ;3183.38
$LN3012:
        push      ebx                                           ;3183.2
$LN3013:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3184.22
                                ; LOE eax ebx ebp esi edi
$B316$3:                        ; Preds $B316$2
$LN3014:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+5, al           ;3184.2
$LN3015:

;;; 	regs.secret = (unsigned char)(ea>>8);

        sar       ebx, 8                                        ;3185.36
$LN3016:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3185.2

;;; }

$LN3017:
        pop       ebx                                           ;3186.1
        ret                                                     ;3186.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_dix@@YAXXZ ENDP
.LN?ld_dix@@YAXXZ:
;?ld_dix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_dix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_eixh@@YAXXZ
; -- Begin  ?ld_eixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_eixh@@YAXXZ	PROC NEAR PRIVATE
$B317$1:                        ; Preds $B317$0

;;; {

$LN3018:
$LN3019:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3190.2
$LN3020:

;;; 	regs.b.e = regs.ix[ix_iy].b.h;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3191.26
$LN3021:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21] ;3191.13
$LN3022:
        add       eax, 8                                        ;3190.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3190.2
$LN3023:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, cl           ;3191.2

;;; }

$LN3024:
        ret                                                     ;3192.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_eixh@@YAXXZ ENDP
.LN?ld_eixh@@YAXXZ:
;?ld_eixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_eixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_eixl@@YAXXZ
; -- Begin  ?ld_eixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_eixl@@YAXXZ	PROC NEAR PRIVATE
$B318$1:                        ; Preds $B318$0

;;; {

$LN3025:
$LN3026:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3195.2
$LN3027:

;;; 	regs.b.e = regs.ix[ix_iy].b.l;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3196.26
$LN3028:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3196.13
$LN3029:
        add       eax, 8                                        ;3195.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3195.2
$LN3030:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, cl           ;3196.2

;;; }

$LN3031:
        ret                                                     ;3197.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_eixl@@YAXXZ ENDP
.LN?ld_eixl@@YAXXZ:
;?ld_eixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_eixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_eix@@YAXXZ
; -- Begin  ?ld_eix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_eix@@YAXXZ	PROC NEAR PRIVATE
$B319$1:                        ; Preds $B319$0

;;; {

$LN3032:
        push      ebx                                           ;3199.1
$LN3033:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3202.2
        add       eax, 19                                       ;3202.2
$LN3034:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3203.38
$LN3035:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3202.2
$LN3036:
        push      ecx                                           ;3203.38
        lea       edx, DWORD PTR [ecx+1]                        ;3203.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3203.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3203.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3203.38
                                ; LOE eax ebp esi edi
$B319$2:                        ; Preds $B319$1
$LN3037:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3203.20
$LN3038:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3203.7
$LN3039:

;;; 	regs.b.e = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3204.22
$LN3040:
        movsx     eax, al                                       ;3203.38
        add       ebx, eax                                      ;3203.38
        movzx     ebx, bx                                       ;3203.38
$LN3041:
        push      ebx                                           ;3203.2
$LN3042:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3204.22
                                ; LOE eax ebx ebp esi edi
$B319$3:                        ; Preds $B319$2
$LN3043:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+4, al           ;3204.2
$LN3044:

;;; 	regs.secret = (unsigned char)(ea>>8);

        sar       ebx, 8                                        ;3205.36
$LN3045:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3205.2

;;; }

$LN3046:
        pop       ebx                                           ;3206.1
        ret                                                     ;3206.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_eix@@YAXXZ ENDP
.LN?ld_eix@@YAXXZ:
;?ld_eix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_eix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhb@@YAXXZ
; -- Begin  ?ld_ixhb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhb@@YAXXZ	PROC NEAR PRIVATE
$B320$1:                        ; Preds $B320$0

;;; {

$LN3047:
$LN3048:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3210.2
$LN3049:

;;; 	regs.ix[ix_iy].b.h = regs.b.b;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3211.15
$LN3050:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;3211.23
$LN3051:
        add       eax, 8                                        ;3210.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3210.2
$LN3052:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3211.2

;;; }       

$LN3053:
        ret                                                     ;3212.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhb@@YAXXZ ENDP
.LN?ld_ixhb@@YAXXZ:
;?ld_ixhb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhc@@YAXXZ
; -- Begin  ?ld_ixhc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhc@@YAXXZ	PROC NEAR PRIVATE
$B321$1:                        ; Preds $B321$0

;;; {

$LN3054:
$LN3055:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3215.2
$LN3056:

;;; 	regs.ix[ix_iy].b.h = regs.b.c;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3216.15
$LN3057:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;3216.23
$LN3058:
        add       eax, 8                                        ;3215.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3215.2
$LN3059:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3216.2

;;; }       

$LN3060:
        ret                                                     ;3217.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhc@@YAXXZ ENDP
.LN?ld_ixhc@@YAXXZ:
;?ld_ixhc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhd@@YAXXZ
; -- Begin  ?ld_ixhd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhd@@YAXXZ	PROC NEAR PRIVATE
$B322$1:                        ; Preds $B322$0

;;; {

$LN3061:
$LN3062:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3220.2
$LN3063:

;;; 	regs.ix[ix_iy].b.h = regs.b.d;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3221.15
$LN3064:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;3221.23
$LN3065:
        add       eax, 8                                        ;3220.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3220.2
$LN3066:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3221.2

;;; }       

$LN3067:
        ret                                                     ;3222.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhd@@YAXXZ ENDP
.LN?ld_ixhd@@YAXXZ:
;?ld_ixhd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhe@@YAXXZ
; -- Begin  ?ld_ixhe@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhe@@YAXXZ	PROC NEAR PRIVATE
$B323$1:                        ; Preds $B323$0

;;; {

$LN3068:
$LN3069:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3225.2
$LN3070:

;;; 	regs.ix[ix_iy].b.h = regs.b.e;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3226.15
$LN3071:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;3226.23
$LN3072:
        add       eax, 8                                        ;3225.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3225.2
$LN3073:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3226.2

;;; }       

$LN3074:
        ret                                                     ;3227.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhe@@YAXXZ ENDP
.LN?ld_ixhe@@YAXXZ:
;?ld_ixhe@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhe@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhixh@@YAXXZ
; -- Begin  ?ld_ixhixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhixh@@YAXXZ	PROC NEAR PRIVATE
$B324$1:                        ; Preds $B324$0

;;; {

$LN3075:
$LN3076:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3230.2
        add       eax, 8                                        ;3230.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3230.2

;;; }       

$LN3077:
        ret                                                     ;3231.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhixh@@YAXXZ ENDP
.LN?ld_ixhixh@@YAXXZ:
;?ld_ixhixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixhixl@@YAXXZ
; -- Begin  ?ld_ixhixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixhixl@@YAXXZ	PROC NEAR PRIVATE
$B325$1:                        ; Preds $B325$0

;;; {

$LN3078:
$LN3079:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3234.2
$LN3080:

;;; 	regs.ix[ix_iy].b.h = regs.ix[ix_iy].b.l;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3235.36
$LN3081:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3235.23
$LN3082:
        add       eax, 8                                        ;3234.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3234.2
$LN3083:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3235.2

;;; }       

$LN3084:
        ret                                                     ;3236.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixhixl@@YAXXZ ENDP
.LN?ld_ixhixl@@YAXXZ:
;?ld_ixhixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixhixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_hix@@YAXXZ
; -- Begin  ?ld_hix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_hix@@YAXXZ	PROC NEAR PRIVATE
$B326$1:                        ; Preds $B326$0

;;; {

$LN3085:
        push      ebx                                           ;3238.1
$LN3086:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3241.2
        add       eax, 19                                       ;3241.2
$LN3087:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3242.38
$LN3088:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3241.2
$LN3089:
        push      ecx                                           ;3242.38
        lea       edx, DWORD PTR [ecx+1]                        ;3242.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3242.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3242.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3242.38
                                ; LOE eax ebp esi edi
$B326$2:                        ; Preds $B326$1
$LN3090:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3242.20
$LN3091:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3242.7
$LN3092:

;;; 	regs.b.h = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3243.22
$LN3093:
        movsx     eax, al                                       ;3242.38
        add       ebx, eax                                      ;3242.38
        movzx     ebx, bx                                       ;3242.38
$LN3094:
        push      ebx                                           ;3242.2
$LN3095:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3243.22
                                ; LOE eax ebx ebp esi edi
$B326$3:                        ; Preds $B326$2
$LN3096:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+7, al           ;3243.2
$LN3097:

;;; 	regs.secret = (unsigned char)(ea>>8);

        sar       ebx, 8                                        ;3244.36
$LN3098:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3244.2

;;; }

$LN3099:
        pop       ebx                                           ;3245.1
        ret                                                     ;3245.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_hix@@YAXXZ ENDP
.LN?ld_hix@@YAXXZ:
;?ld_hix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_hix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixha@@YAXXZ
; -- Begin  ?ld_ixha@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixha@@YAXXZ	PROC NEAR PRIVATE
$B327$1:                        ; Preds $B327$0

;;; {

$LN3100:
$LN3101:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3248.2
$LN3102:

;;; 	regs.ix[ix_iy].b.h = regs.b.a;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3249.15
$LN3103:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;3249.23
$LN3104:
        add       eax, 8                                        ;3248.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3248.2
$LN3105:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21], dl ;3249.2

;;; }       

$LN3106:
        ret                                                     ;3250.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixha@@YAXXZ ENDP
.LN?ld_ixha@@YAXXZ:
;?ld_ixha@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixha@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixlb@@YAXXZ
; -- Begin  ?ld_ixlb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixlb@@YAXXZ	PROC NEAR PRIVATE
$B328$1:                        ; Preds $B328$0

;;; {

$LN3107:
$LN3108:

;;; 	cycles_used += 9;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3254.2
$LN3109:

;;; 	regs.ix[ix_iy].b.l = regs.b.b;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3255.15
$LN3110:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;3255.23
$LN3111:
        add       eax, 9                                        ;3254.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3254.2
$LN3112:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3255.2

;;; }       

$LN3113:
        ret                                                     ;3256.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixlb@@YAXXZ ENDP
.LN?ld_ixlb@@YAXXZ:
;?ld_ixlb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixlb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixlc@@YAXXZ
; -- Begin  ?ld_ixlc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixlc@@YAXXZ	PROC NEAR PRIVATE
$B329$1:                        ; Preds $B329$0

;;; {

$LN3114:
$LN3115:

;;; 	cycles_used += 9;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3259.2
$LN3116:

;;; 	regs.ix[ix_iy].b.l = regs.b.c;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3260.15
$LN3117:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;3260.23
$LN3118:
        add       eax, 9                                        ;3259.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3259.2
$LN3119:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3260.2

;;; }       

$LN3120:
        ret                                                     ;3261.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixlc@@YAXXZ ENDP
.LN?ld_ixlc@@YAXXZ:
;?ld_ixlc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixlc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixld@@YAXXZ
; -- Begin  ?ld_ixld@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixld@@YAXXZ	PROC NEAR PRIVATE
$B330$1:                        ; Preds $B330$0

;;; {

$LN3121:
$LN3122:

;;; 	cycles_used += 9;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3264.2
$LN3123:

;;; 	regs.ix[ix_iy].b.l = regs.b.d;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3265.15
$LN3124:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;3265.23
$LN3125:
        add       eax, 9                                        ;3264.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3264.2
$LN3126:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3265.2

;;; }       

$LN3127:
        ret                                                     ;3266.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixld@@YAXXZ ENDP
.LN?ld_ixld@@YAXXZ:
;?ld_ixld@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixld@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixle@@YAXXZ
; -- Begin  ?ld_ixle@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixle@@YAXXZ	PROC NEAR PRIVATE
$B331$1:                        ; Preds $B331$0

;;; {

$LN3128:
$LN3129:

;;; 	cycles_used += 9;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3269.2
$LN3130:

;;; 	regs.ix[ix_iy].b.l = regs.b.e;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3270.15
$LN3131:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;3270.23
$LN3132:
        add       eax, 9                                        ;3269.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3269.2
$LN3133:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3270.2

;;; }       

$LN3134:
        ret                                                     ;3271.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixle@@YAXXZ ENDP
.LN?ld_ixle@@YAXXZ:
;?ld_ixle@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixle@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixlixh@@YAXXZ
; -- Begin  ?ld_ixlixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixlixh@@YAXXZ	PROC NEAR PRIVATE
$B332$1:                        ; Preds $B332$0

;;; {

$LN3135:
$LN3136:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3274.2
$LN3137:

;;; 	regs.ix[ix_iy].b.l = regs.ix[ix_iy].b.h;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3275.36
$LN3138:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3275.23
$LN3139:
        add       eax, 8                                        ;3274.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3274.2
$LN3140:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3275.2

;;; }       

$LN3141:
        ret                                                     ;3276.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixlixh@@YAXXZ ENDP
.LN?ld_ixlixh@@YAXXZ:
;?ld_ixlixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixlixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixlixl@@YAXXZ
; -- Begin  ?ld_ixlixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixlixl@@YAXXZ	PROC NEAR PRIVATE
$B333$1:                        ; Preds $B333$0

;;; {

$LN3142:
$LN3143:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3279.2
        add       eax, 8                                        ;3279.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3279.2

;;; }       

$LN3144:
        ret                                                     ;3280.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixlixl@@YAXXZ ENDP
.LN?ld_ixlixl@@YAXXZ:
;?ld_ixlixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixlixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_lix@@YAXXZ
; -- Begin  ?ld_lix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_lix@@YAXXZ	PROC NEAR PRIVATE
$B334$1:                        ; Preds $B334$0

;;; {

$LN3145:
        push      ebx                                           ;3282.1
$LN3146:

;;; 	unsigned short ea;
;;; 
;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3285.2
        add       eax, 19                                       ;3285.2
$LN3147:

;;; 	ea = regs.ix[ix_iy].i+ (offset_type)get_imm8();

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3286.38
$LN3148:
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3285.2
$LN3149:
        push      ecx                                           ;3286.38
        lea       edx, DWORD PTR [ecx+1]                        ;3286.38
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3286.38
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3286.38
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3286.38
                                ; LOE eax ebp esi edi
$B334$2:                        ; Preds $B334$1
$LN3150:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3286.20
$LN3151:
        movzx     ebx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3286.7
$LN3152:

;;; 	regs.b.l = machine->peek(ea);

        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3287.22
$LN3153:
        movsx     eax, al                                       ;3286.38
        add       ebx, eax                                      ;3286.38
        movzx     ebx, bx                                       ;3286.38
$LN3154:
        push      ebx                                           ;3286.2
$LN3155:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3287.22
                                ; LOE eax ebx ebp esi edi
$B334$3:                        ; Preds $B334$2
$LN3156:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+6, al           ;3287.2
$LN3157:

;;; 	regs.secret = (unsigned char)(ea>> 8);

        sar       ebx, 8                                        ;3288.37
$LN3158:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+32, bl          ;3288.2

;;; }

$LN3159:
        pop       ebx                                           ;3289.1
        ret                                                     ;3289.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_lix@@YAXXZ ENDP
.LN?ld_lix@@YAXXZ:
;?ld_lix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_lix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixla@@YAXXZ
; -- Begin  ?ld_ixla@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixla@@YAXXZ	PROC NEAR PRIVATE
$B335$1:                        ; Preds $B335$0

;;; {

$LN3160:
$LN3161:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3292.2
$LN3162:

;;; 	regs.ix[ix_iy].b.l = regs.b.a;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3293.15
$LN3163:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;3293.23
$LN3164:
        add       eax, 8                                        ;3292.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3292.2
$LN3165:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], dl ;3293.2

;;; }       

$LN3166:
        ret                                                     ;3294.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixla@@YAXXZ ENDP
.LN?ld_ixla@@YAXXZ:
;?ld_ixla@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixla@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixb@@YAXXZ
; -- Begin  ?ld_ixb@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixb@@YAXXZ	PROC NEAR PRIVATE
$B336$1:                        ; Preds $B336$0

;;; {

$LN3167:
$LN3168:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3298.2
$LN3169:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.b);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3299.48
        push      ecx                                           ;3299.48
$LN3170:
        add       eax, 19                                       ;3298.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3298.2
$LN3171:
        lea       edx, DWORD PTR [ecx+1]                        ;3299.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3299.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3299.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3299.48
                                ; LOE eax ebx ebp esi edi
$B336$2:                        ; Preds $B336$1
$LN3172:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3299.29
$LN3173:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3299.16
$LN3174:
        movsx     eax, al                                       ;3299.48
        add       ecx, eax                                      ;3299.48
        movzx     edx, cx                                       ;3299.48
$LN3175:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+3          ;3299.60
$LN3176:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3299.11
$LN3177:
        push      eax                                           ;3299.60
        push      edx                                           ;3299.60
$LN3178:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3299.11
                                ; LOE ebx ebp esi edi
$B336$3:                        ; Preds $B336$2

;;; }    

$LN3179:
        ret                                                     ;3300.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixb@@YAXXZ ENDP
.LN?ld_ixb@@YAXXZ:
;?ld_ixb@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixc@@YAXXZ
; -- Begin  ?ld_ixc@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixc@@YAXXZ	PROC NEAR PRIVATE
$B337$1:                        ; Preds $B337$0

;;; {

$LN3180:
$LN3181:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3303.2
$LN3182:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.c);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3304.48
        push      ecx                                           ;3304.48
$LN3183:
        add       eax, 19                                       ;3303.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3303.2
$LN3184:
        lea       edx, DWORD PTR [ecx+1]                        ;3304.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3304.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3304.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3304.48
                                ; LOE eax ebx ebp esi edi
$B337$2:                        ; Preds $B337$1
$LN3185:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3304.29
$LN3186:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3304.16
$LN3187:
        movsx     eax, al                                       ;3304.48
        add       ecx, eax                                      ;3304.48
        movzx     edx, cx                                       ;3304.48
$LN3188:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+2          ;3304.60
$LN3189:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3304.11
$LN3190:
        push      eax                                           ;3304.60
        push      edx                                           ;3304.60
$LN3191:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3304.11
                                ; LOE ebx ebp esi edi
$B337$3:                        ; Preds $B337$2

;;; }    

$LN3192:
        ret                                                     ;3305.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixc@@YAXXZ ENDP
.LN?ld_ixc@@YAXXZ:
;?ld_ixc@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixc@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixd@@YAXXZ
; -- Begin  ?ld_ixd@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixd@@YAXXZ	PROC NEAR PRIVATE
$B338$1:                        ; Preds $B338$0

;;; {

$LN3193:
$LN3194:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3308.2
$LN3195:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.d);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3309.48
        push      ecx                                           ;3309.48
$LN3196:
        add       eax, 19                                       ;3308.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3308.2
$LN3197:
        lea       edx, DWORD PTR [ecx+1]                        ;3309.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3309.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3309.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3309.48
                                ; LOE eax ebx ebp esi edi
$B338$2:                        ; Preds $B338$1
$LN3198:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3309.29
$LN3199:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3309.16
$LN3200:
        movsx     eax, al                                       ;3309.48
        add       ecx, eax                                      ;3309.48
        movzx     edx, cx                                       ;3309.48
$LN3201:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+5          ;3309.60
$LN3202:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3309.11
$LN3203:
        push      eax                                           ;3309.60
        push      edx                                           ;3309.60
$LN3204:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3309.11
                                ; LOE ebx ebp esi edi
$B338$3:                        ; Preds $B338$2

;;; }    

$LN3205:
        ret                                                     ;3310.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixd@@YAXXZ ENDP
.LN?ld_ixd@@YAXXZ:
;?ld_ixd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixe@@YAXXZ
; -- Begin  ?ld_ixe@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixe@@YAXXZ	PROC NEAR PRIVATE
$B339$1:                        ; Preds $B339$0

;;; {

$LN3206:
$LN3207:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3313.2
$LN3208:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.e);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3314.48
        push      ecx                                           ;3314.48
$LN3209:
        add       eax, 19                                       ;3313.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3313.2
$LN3210:
        lea       edx, DWORD PTR [ecx+1]                        ;3314.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3314.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3314.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3314.48
                                ; LOE eax ebx ebp esi edi
$B339$2:                        ; Preds $B339$1
$LN3211:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3314.29
$LN3212:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3314.16
$LN3213:
        movsx     eax, al                                       ;3314.48
        add       ecx, eax                                      ;3314.48
        movzx     edx, cx                                       ;3314.48
$LN3214:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+4          ;3314.60
$LN3215:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3314.11
$LN3216:
        push      eax                                           ;3314.60
        push      edx                                           ;3314.60
$LN3217:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3314.11
                                ; LOE ebx ebp esi edi
$B339$3:                        ; Preds $B339$2

;;; }    

$LN3218:
        ret                                                     ;3315.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixe@@YAXXZ ENDP
.LN?ld_ixe@@YAXXZ:
;?ld_ixe@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixe@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixh@@YAXXZ
; -- Begin  ?ld_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixh@@YAXXZ	PROC NEAR PRIVATE
$B340$1:                        ; Preds $B340$0

;;; {

$LN3219:
$LN3220:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3318.2
$LN3221:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.h);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3319.48
        push      ecx                                           ;3319.48
$LN3222:
        add       eax, 19                                       ;3318.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3318.2
$LN3223:
        lea       edx, DWORD PTR [ecx+1]                        ;3319.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3319.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3319.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3319.48
                                ; LOE eax ebx ebp esi edi
$B340$2:                        ; Preds $B340$1
$LN3224:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3319.29
$LN3225:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3319.16
$LN3226:
        movsx     eax, al                                       ;3319.48
        add       ecx, eax                                      ;3319.48
        movzx     edx, cx                                       ;3319.48
$LN3227:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+7          ;3319.60
$LN3228:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3319.11
$LN3229:
        push      eax                                           ;3319.60
        push      edx                                           ;3319.60
$LN3230:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3319.11
                                ; LOE ebx ebp esi edi
$B340$3:                        ; Preds $B340$2

;;; }    

$LN3231:
        ret                                                     ;3320.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixh@@YAXXZ ENDP
.LN?ld_ixh@@YAXXZ:
;?ld_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixl@@YAXXZ
; -- Begin  ?ld_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixl@@YAXXZ	PROC NEAR PRIVATE
$B341$1:                        ; Preds $B341$0

;;; {

$LN3232:
$LN3233:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3323.2
$LN3234:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.l);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3324.48
        push      ecx                                           ;3324.48
$LN3235:
        add       eax, 19                                       ;3323.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3323.2
$LN3236:
        lea       edx, DWORD PTR [ecx+1]                        ;3324.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3324.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3324.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3324.48
                                ; LOE eax ebx ebp esi edi
$B341$2:                        ; Preds $B341$1
$LN3237:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3324.29
$LN3238:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3324.16
$LN3239:
        movsx     eax, al                                       ;3324.48
        add       ecx, eax                                      ;3324.48
        movzx     edx, cx                                       ;3324.48
$LN3240:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+6          ;3324.60
$LN3241:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3324.11
$LN3242:
        push      eax                                           ;3324.60
        push      edx                                           ;3324.60
$LN3243:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3324.11
                                ; LOE ebx ebp esi edi
$B341$3:                        ; Preds $B341$2

;;; }    

$LN3244:
        ret                                                     ;3325.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixl@@YAXXZ ENDP
.LN?ld_ixl@@YAXXZ:
;?ld_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_ixa@@YAXXZ
; -- Begin  ?ld_ixa@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_ixa@@YAXXZ	PROC NEAR PRIVATE
$B342$1:                        ; Preds $B342$0

;;; {

$LN3245:
$LN3246:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3328.2
$LN3247:

;;; 	machine->poke(regs.ix[ix_iy].i + (offset_type)get_imm8(), regs.b.a);

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3329.48
        push      ecx                                           ;3329.48
$LN3248:
        add       eax, 19                                       ;3328.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3328.2
$LN3249:
        lea       edx, DWORD PTR [ecx+1]                        ;3329.48
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3329.48
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3329.48
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3329.48
                                ; LOE eax ebx ebp esi edi
$B342$2:                        ; Preds $B342$1
$LN3250:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3329.29
$LN3251:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3329.16
$LN3252:
        movsx     eax, al                                       ;3329.48
        add       ecx, eax                                      ;3329.48
        movzx     edx, cx                                       ;3329.48
$LN3253:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+1          ;3329.60
$LN3254:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3329.11
$LN3255:
        push      eax                                           ;3329.60
        push      edx                                           ;3329.60
$LN3256:
        call      ?poke@MACHINE@@QAEXGE@Z                       ;3329.11
                                ; LOE ebx ebp esi edi
$B342$3:                        ; Preds $B342$2

;;; }

$LN3257:
        ret                                                     ;3330.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_ixa@@YAXXZ ENDP
.LN?ld_ixa@@YAXXZ:
;?ld_ixa@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_ixa@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_aixh@@YAXXZ
; -- Begin  ?ld_aixh@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_aixh@@YAXXZ	PROC NEAR PRIVATE
$B343$1:                        ; Preds $B343$0

;;; {

$LN3258:
$LN3259:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3334.2
$LN3260:

;;; 	regs.b.a = regs.ix[ix_iy].b.h;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3335.26
$LN3261:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+21] ;3335.13
$LN3262:
        add       eax, 8                                        ;3334.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3334.2
$LN3263:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, cl           ;3335.2

;;; }

$LN3264:
        ret                                                     ;3336.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_aixh@@YAXXZ ENDP
.LN?ld_aixh@@YAXXZ:
;?ld_aixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_aixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_aixl@@YAXXZ
; -- Begin  ?ld_aixl@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_aixl@@YAXXZ	PROC NEAR PRIVATE
$B344$1:                        ; Preds $B344$0

;;; {

$LN3265:
$LN3266:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3339.2
$LN3267:

;;; 	regs.b.a = regs.ix[ix_iy].b.l;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3340.26
$LN3268:
        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3340.13
$LN3269:
        add       eax, 8                                        ;3339.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3339.2
$LN3270:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, cl           ;3340.2

;;; }

$LN3271:
        ret                                                     ;3341.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_aixl@@YAXXZ ENDP
.LN?ld_aixl@@YAXXZ:
;?ld_aixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_aixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_aix@@YAXXZ
; -- Begin  ?ld_aix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_aix@@YAXXZ	PROC NEAR PRIVATE
$B345$1:                        ; Preds $B345$0

;;; {

$LN3272:
$LN3273:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3344.2
$LN3274:

;;; 	regs.b.a = machine->peek(regs.ix[ix_iy].i + (offset_type)get_imm8());

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3345.59
        push      ecx                                           ;3345.59
$LN3275:
        add       eax, 19                                       ;3344.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3344.2
$LN3276:
        lea       edx, DWORD PTR [ecx+1]                        ;3345.59
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3345.59
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3345.59
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3345.59
                                ; LOE eax ebx ebp esi edi
$B345$2:                        ; Preds $B345$1
$LN3277:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3345.40
$LN3278:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3345.27
$LN3279:
        movsx     eax, al                                       ;3345.59
        add       ecx, eax                                      ;3345.59
        movzx     eax, cx                                       ;3345.59
$LN3280:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3345.22
$LN3281:
        push      eax                                           ;3345.59
$LN3282:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3345.22
                                ; LOE eax ebx ebp esi edi
$B345$3:                        ; Preds $B345$2
$LN3283:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+1, al           ;3345.2

;;; }

$LN3284:
        ret                                                     ;3346.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_aix@@YAXXZ ENDP
.LN?ld_aix@@YAXXZ:
;?ld_aix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_aix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ix@@YAXXZ
; -- Begin  ?add_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ix@@YAXXZ	PROC NEAR PRIVATE
$B346$1:                        ; Preds $B346$0

;;; {

$LN3285:
        push      esi                                           ;3349.1
$LN3286:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3350.2
$LN3287:

;;; 	add(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3351.51
        push      ecx                                           ;3351.51
$LN3288:
        add       eax, 19                                       ;3350.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3350.2
$LN3289:
        lea       edx, DWORD PTR [ecx+1]                        ;3351.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3351.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3351.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3351.51
                                ; LOE eax ebx ebp esi edi
$B346$2:                        ; Preds $B346$1
$LN3290:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3351.33
$LN3291:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3351.20
$LN3292:
        movsx     eax, al                                       ;3351.51
        add       ecx, eax                                      ;3351.51
        movzx     eax, cx                                       ;3351.51
$LN3293:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3351.15
$LN3294:
        push      eax                                           ;3351.51
$LN3295:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3351.15
                                ; LOE eax ebx ebp esi edi
$B346$3:                        ; Preds $B346$2
$LN3296:
        call      ?add@@YAXE@Z                                  ;3351.2
                                ; LOE ebx ebp esi edi
$B346$4:                        ; Preds $B346$3
$LN3297:

;;; }

        pop       ecx                                           ;3352.1
        ret                                                     ;3352.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ix@@YAXXZ ENDP
.LN?add_ix@@YAXXZ:
;?add_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixl@@YAXXZ
; -- Begin  ?add_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixl@@YAXXZ	PROC NEAR PRIVATE
$B347$1:                        ; Preds $B347$0

;;; {

$LN3298:
        push      esi                                           ;3354.1
$LN3299:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3355.2
$LN3300:

;;; 	add(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3356.19
$LN3301:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3356.6
$LN3302:
        add       edx, 8                                        ;3355.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3355.2
$LN3303:
        call      ?add@@YAXE@Z                                  ;3356.2
                                ; LOE ebx ebp esi edi
$B347$2:                        ; Preds $B347$1
$LN3304:

;;; }

        pop       ecx                                           ;3357.1
        ret                                                     ;3357.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixl@@YAXXZ ENDP
.LN?add_ixl@@YAXXZ:
;?add_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_ixh@@YAXXZ
; -- Begin  ?add_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?add_ixh@@YAXXZ	PROC NEAR PRIVATE
$B348$1:                        ; Preds $B348$0

;;; {

$LN3305:
        push      esi                                           ;3359.1
$LN3306:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3360.2
$LN3307:

;;; 	add(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3361.19
$LN3308:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3361.6
$LN3309:
        add       edx, 8                                        ;3360.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3360.2
$LN3310:
        call      ?add@@YAXE@Z                                  ;3361.2
                                ; LOE ebx ebp esi edi
$B348$2:                        ; Preds $B348$1
$LN3311:

;;; }

        pop       ecx                                           ;3362.1
        ret                                                     ;3362.1
        ALIGN     4
                                ; LOE
; mark_end;
?add_ixh@@YAXXZ ENDP
.LN?add_ixh@@YAXXZ:
;?add_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_ix@@YAXXZ
; -- Begin  ?adc_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_ix@@YAXXZ	PROC NEAR PRIVATE
$B349$1:                        ; Preds $B349$0

;;; {

$LN3312:
        push      esi                                           ;3365.1
$LN3313:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3366.2
$LN3314:

;;; 	adc(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3367.51
        push      ecx                                           ;3367.51
$LN3315:
        add       eax, 19                                       ;3366.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3366.2
$LN3316:
        lea       edx, DWORD PTR [ecx+1]                        ;3367.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3367.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3367.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3367.51
                                ; LOE eax ebx ebp esi edi
$B349$2:                        ; Preds $B349$1
$LN3317:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3367.33
$LN3318:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3367.20
$LN3319:
        movsx     eax, al                                       ;3367.51
        add       ecx, eax                                      ;3367.51
        movzx     eax, cx                                       ;3367.51
$LN3320:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3367.15
$LN3321:
        push      eax                                           ;3367.51
$LN3322:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3367.15
                                ; LOE eax ebx ebp esi edi
$B349$3:                        ; Preds $B349$2
$LN3323:
        call      ?adc@@YAXE@Z                                  ;3367.2
                                ; LOE ebx ebp esi edi
$B349$4:                        ; Preds $B349$3
$LN3324:

;;; }

        pop       ecx                                           ;3368.1
        ret                                                     ;3368.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_ix@@YAXXZ ENDP
.LN?adc_ix@@YAXXZ:
;?adc_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_ixl@@YAXXZ
; -- Begin  ?adc_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_ixl@@YAXXZ	PROC NEAR PRIVATE
$B350$1:                        ; Preds $B350$0

;;; {

$LN3325:
        push      esi                                           ;3370.1
$LN3326:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3371.2
$LN3327:

;;; 	adc(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3372.19
$LN3328:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3372.6
$LN3329:
        add       edx, 8                                        ;3371.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3371.2
$LN3330:
        call      ?adc@@YAXE@Z                                  ;3372.2
                                ; LOE ebx ebp esi edi
$B350$2:                        ; Preds $B350$1
$LN3331:

;;; }

        pop       ecx                                           ;3373.1
        ret                                                     ;3373.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_ixl@@YAXXZ ENDP
.LN?adc_ixl@@YAXXZ:
;?adc_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?adc_ixh@@YAXXZ
; -- Begin  ?adc_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?adc_ixh@@YAXXZ	PROC NEAR PRIVATE
$B351$1:                        ; Preds $B351$0

;;; {

$LN3332:
        push      esi                                           ;3375.1
$LN3333:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3376.2
$LN3334:

;;; 	adc(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3377.19
$LN3335:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3377.6
$LN3336:
        add       edx, 8                                        ;3376.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3376.2
$LN3337:
        call      ?adc@@YAXE@Z                                  ;3377.2
                                ; LOE ebx ebp esi edi
$B351$2:                        ; Preds $B351$1
$LN3338:

;;; }

        pop       ecx                                           ;3378.1
        ret                                                     ;3378.1
        ALIGN     4
                                ; LOE
; mark_end;
?adc_ixh@@YAXXZ ENDP
.LN?adc_ixh@@YAXXZ:
;?adc_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?adc_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_ix@@YAXXZ
; -- Begin  ?sub_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_ix@@YAXXZ	PROC NEAR PRIVATE
$B352$1:                        ; Preds $B352$0

;;; {

$LN3339:
        push      esi                                           ;3381.1
$LN3340:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3382.2
$LN3341:

;;; 	sub(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3383.51
        push      ecx                                           ;3383.51
$LN3342:
        add       eax, 19                                       ;3382.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3382.2
$LN3343:
        lea       edx, DWORD PTR [ecx+1]                        ;3383.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3383.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3383.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3383.51
                                ; LOE eax ebx ebp esi edi
$B352$2:                        ; Preds $B352$1
$LN3344:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3383.33
$LN3345:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3383.20
$LN3346:
        movsx     eax, al                                       ;3383.51
        add       ecx, eax                                      ;3383.51
        movzx     eax, cx                                       ;3383.51
$LN3347:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3383.15
$LN3348:
        push      eax                                           ;3383.51
$LN3349:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3383.15
                                ; LOE eax ebx ebp esi edi
$B352$3:                        ; Preds $B352$2
$LN3350:
        call      ?sub@@YAXE@Z                                  ;3383.2
                                ; LOE ebx ebp esi edi
$B352$4:                        ; Preds $B352$3
$LN3351:

;;; }

        pop       ecx                                           ;3384.1
        ret                                                     ;3384.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_ix@@YAXXZ ENDP
.LN?sub_ix@@YAXXZ:
;?sub_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_ixl@@YAXXZ
; -- Begin  ?sub_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_ixl@@YAXXZ	PROC NEAR PRIVATE
$B353$1:                        ; Preds $B353$0

;;; {

$LN3352:
        push      esi                                           ;3386.1
$LN3353:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3387.2
$LN3354:

;;; 	sub(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3388.19
$LN3355:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3388.6
$LN3356:
        add       edx, 8                                        ;3387.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3387.2
$LN3357:
        call      ?sub@@YAXE@Z                                  ;3388.2
                                ; LOE ebx ebp esi edi
$B353$2:                        ; Preds $B353$1
$LN3358:

;;; }

        pop       ecx                                           ;3389.1
        ret                                                     ;3389.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_ixl@@YAXXZ ENDP
.LN?sub_ixl@@YAXXZ:
;?sub_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sub_ixh@@YAXXZ
; -- Begin  ?sub_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?sub_ixh@@YAXXZ	PROC NEAR PRIVATE
$B354$1:                        ; Preds $B354$0

;;; {

$LN3359:
        push      esi                                           ;3391.1
$LN3360:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3392.2
$LN3361:

;;; 	sub(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3393.19
$LN3362:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3393.6
$LN3363:
        add       edx, 8                                        ;3392.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3392.2
$LN3364:
        call      ?sub@@YAXE@Z                                  ;3393.2
                                ; LOE ebx ebp esi edi
$B354$2:                        ; Preds $B354$1
$LN3365:

;;; }

        pop       ecx                                           ;3394.1
        ret                                                     ;3394.1
        ALIGN     4
                                ; LOE
; mark_end;
?sub_ixh@@YAXXZ ENDP
.LN?sub_ixh@@YAXXZ:
;?sub_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sub_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_ix@@YAXXZ
; -- Begin  ?sbc_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_ix@@YAXXZ	PROC NEAR PRIVATE
$B355$1:                        ; Preds $B355$0

;;; {

$LN3366:
        push      esi                                           ;3397.1
$LN3367:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3398.2
$LN3368:

;;; 	sbc(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3399.51
        push      ecx                                           ;3399.51
$LN3369:
        add       eax, 19                                       ;3398.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3398.2
$LN3370:
        lea       edx, DWORD PTR [ecx+1]                        ;3399.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3399.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3399.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3399.51
                                ; LOE eax ebx ebp esi edi
$B355$2:                        ; Preds $B355$1
$LN3371:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3399.33
$LN3372:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3399.20
$LN3373:
        movsx     eax, al                                       ;3399.51
        add       ecx, eax                                      ;3399.51
        movzx     eax, cx                                       ;3399.51
$LN3374:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3399.15
$LN3375:
        push      eax                                           ;3399.51
$LN3376:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3399.15
                                ; LOE eax ebx ebp esi edi
$B355$3:                        ; Preds $B355$2
$LN3377:
        call      ?sbc@@YAXE@Z                                  ;3399.2
                                ; LOE ebx ebp esi edi
$B355$4:                        ; Preds $B355$3
$LN3378:

;;; }

        pop       ecx                                           ;3400.1
        ret                                                     ;3400.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_ix@@YAXXZ ENDP
.LN?sbc_ix@@YAXXZ:
;?sbc_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_ixl@@YAXXZ
; -- Begin  ?sbc_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_ixl@@YAXXZ	PROC NEAR PRIVATE
$B356$1:                        ; Preds $B356$0

;;; {

$LN3379:
        push      esi                                           ;3402.1
$LN3380:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3403.2
$LN3381:

;;; 	sbc(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3404.19
$LN3382:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3404.6
$LN3383:
        add       edx, 8                                        ;3403.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3403.2
$LN3384:
        call      ?sbc@@YAXE@Z                                  ;3404.2
                                ; LOE ebx ebp esi edi
$B356$2:                        ; Preds $B356$1
$LN3385:

;;; }

        pop       ecx                                           ;3405.1
        ret                                                     ;3405.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_ixl@@YAXXZ ENDP
.LN?sbc_ixl@@YAXXZ:
;?sbc_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sbc_ixh@@YAXXZ
; -- Begin  ?sbc_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?sbc_ixh@@YAXXZ	PROC NEAR PRIVATE
$B357$1:                        ; Preds $B357$0

;;; {

$LN3386:
        push      esi                                           ;3407.1
$LN3387:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3408.2
$LN3388:

;;; 	sbc(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3409.19
$LN3389:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3409.6
$LN3390:
        add       edx, 8                                        ;3408.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3408.2
$LN3391:
        call      ?sbc@@YAXE@Z                                  ;3409.2
                                ; LOE ebx ebp esi edi
$B357$2:                        ; Preds $B357$1
$LN3392:

;;; }

        pop       ecx                                           ;3410.1
        ret                                                     ;3410.1
        ALIGN     4
                                ; LOE
; mark_end;
?sbc_ixh@@YAXXZ ENDP
.LN?sbc_ixh@@YAXXZ:
;?sbc_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sbc_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_ix@@YAXXZ
; -- Begin  ?and_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?and_ix@@YAXXZ	PROC NEAR PRIVATE
$B358$1:                        ; Preds $B358$0

;;; {

$LN3393:
        push      esi                                           ;3413.1
$LN3394:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3414.2
$LN3395:

;;; 	and(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3415.51
        push      ecx                                           ;3415.51
$LN3396:
        add       eax, 19                                       ;3414.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3414.2
$LN3397:
        lea       edx, DWORD PTR [ecx+1]                        ;3415.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3415.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3415.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3415.51
                                ; LOE eax ebx ebp esi edi
$B358$2:                        ; Preds $B358$1
$LN3398:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3415.33
$LN3399:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3415.20
$LN3400:
        movsx     eax, al                                       ;3415.51
        add       ecx, eax                                      ;3415.51
        movzx     eax, cx                                       ;3415.51
$LN3401:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3415.15
$LN3402:
        push      eax                                           ;3415.51
$LN3403:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3415.15
                                ; LOE eax ebx ebp esi edi
$B358$3:                        ; Preds $B358$2
$LN3404:
        call      ?and@@YAXE@Z                                  ;3415.2
                                ; LOE ebx ebp esi edi
$B358$4:                        ; Preds $B358$3
$LN3405:

;;; }

        pop       ecx                                           ;3416.1
        ret                                                     ;3416.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_ix@@YAXXZ ENDP
.LN?and_ix@@YAXXZ:
;?and_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_ixl@@YAXXZ
; -- Begin  ?and_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?and_ixl@@YAXXZ	PROC NEAR PRIVATE
$B359$1:                        ; Preds $B359$0

;;; {

$LN3406:
        push      esi                                           ;3418.1
$LN3407:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3419.2
$LN3408:

;;; 	and(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3420.19
$LN3409:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3420.6
$LN3410:
        add       edx, 8                                        ;3419.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3419.2
$LN3411:
        call      ?and@@YAXE@Z                                  ;3420.2
                                ; LOE ebx ebp esi edi
$B359$2:                        ; Preds $B359$1
$LN3412:

;;; }

        pop       ecx                                           ;3421.1
        ret                                                     ;3421.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_ixl@@YAXXZ ENDP
.LN?and_ixl@@YAXXZ:
;?and_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?and_ixh@@YAXXZ
; -- Begin  ?and_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?and_ixh@@YAXXZ	PROC NEAR PRIVATE
$B360$1:                        ; Preds $B360$0

;;; {

$LN3413:
        push      esi                                           ;3423.1
$LN3414:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3424.2
$LN3415:

;;; 	and(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3425.19
$LN3416:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3425.6
$LN3417:
        add       edx, 8                                        ;3424.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3424.2
$LN3418:
        call      ?and@@YAXE@Z                                  ;3425.2
                                ; LOE ebx ebp esi edi
$B360$2:                        ; Preds $B360$1
$LN3419:

;;; }

        pop       ecx                                           ;3426.1
        ret                                                     ;3426.1
        ALIGN     4
                                ; LOE
; mark_end;
?and_ixh@@YAXXZ ENDP
.LN?and_ixh@@YAXXZ:
;?and_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?and_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_ix@@YAXXZ
; -- Begin  ?xor_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_ix@@YAXXZ	PROC NEAR PRIVATE
$B361$1:                        ; Preds $B361$0

;;; {

$LN3420:
        push      esi                                           ;3429.1
$LN3421:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3430.2
$LN3422:

;;; 	xor(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3431.51
        push      ecx                                           ;3431.51
$LN3423:
        add       eax, 19                                       ;3430.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3430.2
$LN3424:
        lea       edx, DWORD PTR [ecx+1]                        ;3431.51
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3431.51
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3431.51
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3431.51
                                ; LOE eax ebx ebp esi edi
$B361$2:                        ; Preds $B361$1
$LN3425:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3431.33
$LN3426:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3431.20
$LN3427:
        movsx     eax, al                                       ;3431.51
        add       ecx, eax                                      ;3431.51
        movzx     eax, cx                                       ;3431.51
$LN3428:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3431.15
$LN3429:
        push      eax                                           ;3431.51
$LN3430:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3431.15
                                ; LOE eax ebx ebp esi edi
$B361$3:                        ; Preds $B361$2
$LN3431:
        call      ?xor@@YAXE@Z                                  ;3431.2
                                ; LOE ebx ebp esi edi
$B361$4:                        ; Preds $B361$3
$LN3432:

;;; }

        pop       ecx                                           ;3432.1
        ret                                                     ;3432.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_ix@@YAXXZ ENDP
.LN?xor_ix@@YAXXZ:
;?xor_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_ixl@@YAXXZ
; -- Begin  ?xor_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_ixl@@YAXXZ	PROC NEAR PRIVATE
$B362$1:                        ; Preds $B362$0

;;; {

$LN3433:
        push      esi                                           ;3434.1
$LN3434:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3435.2
$LN3435:

;;; 	xor(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3436.19
$LN3436:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3436.6
$LN3437:
        add       edx, 8                                        ;3435.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3435.2
$LN3438:
        call      ?xor@@YAXE@Z                                  ;3436.2
                                ; LOE ebx ebp esi edi
$B362$2:                        ; Preds $B362$1
$LN3439:

;;; }

        pop       ecx                                           ;3437.1
        ret                                                     ;3437.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_ixl@@YAXXZ ENDP
.LN?xor_ixl@@YAXXZ:
;?xor_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?xor_ixh@@YAXXZ
; -- Begin  ?xor_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?xor_ixh@@YAXXZ	PROC NEAR PRIVATE
$B363$1:                        ; Preds $B363$0

;;; {

$LN3440:
        push      esi                                           ;3439.1
$LN3441:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3440.2
$LN3442:

;;; 	xor(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3441.19
$LN3443:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3441.6
$LN3444:
        add       edx, 8                                        ;3440.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3440.2
$LN3445:
        call      ?xor@@YAXE@Z                                  ;3441.2
                                ; LOE ebx ebp esi edi
$B363$2:                        ; Preds $B363$1
$LN3446:

;;; }

        pop       ecx                                           ;3442.1
        ret                                                     ;3442.1
        ALIGN     4
                                ; LOE
; mark_end;
?xor_ixh@@YAXXZ ENDP
.LN?xor_ixh@@YAXXZ:
;?xor_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?xor_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_ix@@YAXXZ
; -- Begin  ?or_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?or_ix@@YAXXZ	PROC NEAR PRIVATE
$B364$1:                        ; Preds $B364$0

;;; {

$LN3447:
        push      esi                                           ;3445.1
$LN3448:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3446.2
$LN3449:

;;; 	or(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3447.50
        push      ecx                                           ;3447.50
$LN3450:
        add       eax, 19                                       ;3446.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3446.2
$LN3451:
        lea       edx, DWORD PTR [ecx+1]                        ;3447.50
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3447.50
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3447.50
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3447.50
                                ; LOE eax ebx ebp esi edi
$B364$2:                        ; Preds $B364$1
$LN3452:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3447.32
$LN3453:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3447.19
$LN3454:
        movsx     eax, al                                       ;3447.50
        add       ecx, eax                                      ;3447.50
        movzx     eax, cx                                       ;3447.50
$LN3455:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3447.14
$LN3456:
        push      eax                                           ;3447.50
$LN3457:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3447.14
                                ; LOE eax ebx ebp esi edi
$B364$3:                        ; Preds $B364$2
$LN3458:
        call      ?or@@YAXE@Z                                   ;3447.2
                                ; LOE ebx ebp esi edi
$B364$4:                        ; Preds $B364$3
$LN3459:

;;; }

        pop       ecx                                           ;3448.1
        ret                                                     ;3448.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_ix@@YAXXZ ENDP
.LN?or_ix@@YAXXZ:
;?or_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_ixl@@YAXXZ
; -- Begin  ?or_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?or_ixl@@YAXXZ	PROC NEAR PRIVATE
$B365$1:                        ; Preds $B365$0

;;; {

$LN3460:
        push      esi                                           ;3450.1
$LN3461:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3451.2
$LN3462:

;;; 	or(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3452.18
$LN3463:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3452.5
$LN3464:
        add       edx, 8                                        ;3451.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3451.2
$LN3465:
        call      ?or@@YAXE@Z                                   ;3452.2
                                ; LOE ebx ebp esi edi
$B365$2:                        ; Preds $B365$1
$LN3466:

;;; }

        pop       ecx                                           ;3453.1
        ret                                                     ;3453.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_ixl@@YAXXZ ENDP
.LN?or_ixl@@YAXXZ:
;?or_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?or_ixh@@YAXXZ
; -- Begin  ?or_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?or_ixh@@YAXXZ	PROC NEAR PRIVATE
$B366$1:                        ; Preds $B366$0

;;; {

$LN3467:
        push      esi                                           ;3455.1
$LN3468:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3456.2
$LN3469:

;;; 	or(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3457.18
$LN3470:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3457.5
$LN3471:
        add       edx, 8                                        ;3456.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3456.2
$LN3472:
        call      ?or@@YAXE@Z                                   ;3457.2
                                ; LOE ebx ebp esi edi
$B366$2:                        ; Preds $B366$1
$LN3473:

;;; }

        pop       ecx                                           ;3458.1
        ret                                                     ;3458.1
        ALIGN     4
                                ; LOE
; mark_end;
?or_ixh@@YAXXZ ENDP
.LN?or_ixh@@YAXXZ:
;?or_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?or_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_ix@@YAXXZ
; -- Begin  ?cp_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_ix@@YAXXZ	PROC NEAR PRIVATE
$B367$1:                        ; Preds $B367$0

;;; {

$LN3474:
        push      esi                                           ;3461.1
$LN3475:

;;; 	cycles_used += 19;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3462.2
$LN3476:

;;; 	cp(machine->peek(regs.ix[ix_iy].i+ (offset_type)get_imm8()));

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3463.50
        push      ecx                                           ;3463.50
$LN3477:
        add       eax, 19                                       ;3462.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3462.2
$LN3478:
        lea       edx, DWORD PTR [ecx+1]                        ;3463.50
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3463.50
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3463.50
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3463.50
                                ; LOE eax ebx ebp esi edi
$B367$2:                        ; Preds $B367$1
$LN3479:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3463.32
$LN3480:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3463.19
$LN3481:
        movsx     eax, al                                       ;3463.50
        add       ecx, eax                                      ;3463.50
        movzx     eax, cx                                       ;3463.50
$LN3482:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3463.14
$LN3483:
        push      eax                                           ;3463.50
$LN3484:
        call      ?peek@MACHINE@@QAEEG@Z                        ;3463.14
                                ; LOE eax ebx ebp esi edi
$B367$3:                        ; Preds $B367$2
$LN3485:
        call      ?cp@@YAXE@Z                                   ;3463.2
                                ; LOE ebx ebp esi edi
$B367$4:                        ; Preds $B367$3
$LN3486:

;;; }

        pop       ecx                                           ;3464.1
        ret                                                     ;3464.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_ix@@YAXXZ ENDP
.LN?cp_ix@@YAXXZ:
;?cp_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_ixl@@YAXXZ
; -- Begin  ?cp_ixl@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_ixl@@YAXXZ	PROC NEAR PRIVATE
$B368$1:                        ; Preds $B368$0

;;; {

$LN3487:
        push      esi                                           ;3466.1
$LN3488:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3467.2
$LN3489:

;;; 	cp(regs.ix[ix_iy].b.l);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3468.18
$LN3490:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3468.5
$LN3491:
        add       edx, 8                                        ;3467.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3467.2
$LN3492:
        call      ?cp@@YAXE@Z                                   ;3468.2
                                ; LOE ebx ebp esi edi
$B368$2:                        ; Preds $B368$1
$LN3493:

;;; }

        pop       ecx                                           ;3469.1
        ret                                                     ;3469.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_ixl@@YAXXZ ENDP
.LN?cp_ixl@@YAXXZ:
;?cp_ixl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_ixl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?cp_ixh@@YAXXZ
; -- Begin  ?cp_ixh@@YAXXZ
; mark_begin;
       ALIGN     4

?cp_ixh@@YAXXZ	PROC NEAR PRIVATE
$B369$1:                        ; Preds $B369$0

;;; {

$LN3494:
        push      esi                                           ;3471.1
$LN3495:

;;; 	cycles_used += 8;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3472.2
$LN3496:

;;; 	cp(regs.ix[ix_iy].b.h);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3473.18
$LN3497:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A[0+ecx*2+21] ;3473.5
$LN3498:
        add       edx, 8                                        ;3472.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3472.2
$LN3499:
        call      ?cp@@YAXE@Z                                   ;3473.2
                                ; LOE ebx ebp esi edi
$B369$2:                        ; Preds $B369$1
$LN3500:

;;; }

        pop       ecx                                           ;3474.1
        ret                                                     ;3474.1
        ALIGN     4
                                ; LOE
; mark_end;
?cp_ixh@@YAXXZ ENDP
.LN?cp_ixh@@YAXXZ:
;?cp_ixh@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?cp_ixh@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pop_ix@@YAXXZ
; -- Begin  ?pop_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?pop_ix@@YAXXZ	PROC NEAR PRIVATE
$B370$1:                        ; Preds $B370$0

;;; {

$LN3501:
$LN3502:

;;; 	cycles_used += 14;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3478.2
        add       eax, 14                                       ;3478.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3478.2
$LN3503:

;;; 	regs.ix[ix_iy].i = pop();

        call      ?pop@@YAGXZ                                   ;3479.21
                                ; LOE eax ebx ebp esi edi
$B370$2:                        ; Preds $B370$1
$LN3504:
        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3479.15
$LN3505:
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20], ax ;3479.2

;;; }

$LN3506:
        ret                                                     ;3480.1
        ALIGN     4
                                ; LOE
; mark_end;
?pop_ix@@YAXXZ ENDP
.LN?pop_ix@@YAXXZ:
;?pop_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pop_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ex_ixsp@@YAXXZ
; -- Begin  ?ex_ixsp@@YAXXZ
; mark_begin;
       ALIGN     4

?ex_ixsp@@YAXXZ	PROC NEAR PRIVATE
$B371$1:                        ; Preds $B371$0

;;; {

$LN3507:
        push      esi                                           ;3483.1
        sub       esp, 8                                        ;3483.1
$LN3508:

;;; 	unsigned short hl;
;;; 	cycles_used += 23;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3485.2
        add       edx, 23                                       ;3485.2
$LN3509:

;;; 	hl = regs.ix[ix_iy].i;

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3486.20
$LN3510:
        movzx     esi, WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3486.7
$LN3511:

;;; 	regs.ix[ix_iy].i = peekw(regs.sp);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+8          ;3487.27
$LN3512:
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3485.2
$LN3513:
        call      ?peekw$@@YAGG@Z                               ;3487.21
                                ; LOE eax ebx ebp esi edi
$B371$2:                        ; Preds $B371$1
$LN3514:
        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3487.15
$LN3515:
        mov       WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20], ax ;3487.2
$LN3516:

;;; 	pokew(regs.sp, hl);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+8          ;3488.8
$LN3517:
        mov       edx, esi                                      ;3488.2
        call      ?pokew@@YAXGG@Z                               ;3488.2
                                ; LOE ebx ebp edi
$B371$3:                        ; Preds $B371$2
$LN3518:

;;; }

        add       esp, 8                                        ;3489.1
        pop       esi                                           ;3489.1
        ret                                                     ;3489.1
        ALIGN     4
                                ; LOE
; mark_end;
?ex_ixsp@@YAXXZ ENDP
.LN?ex_ixsp@@YAXXZ:
;?ex_ixsp@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ex_ixsp@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push_ix@@YAXXZ
; -- Begin  ?push_ix@@YAXXZ
; mark_begin;
       ALIGN     4

?push_ix@@YAXXZ	PROC NEAR PRIVATE
$B372$1:                        ; Preds $B372$0

;;; {

$LN3519:
        push      esi                                           ;3492.1
$LN3520:

;;; 	cycles_used += 15;

        mov       edx, DWORD PTR ?cycles_used@@3IA              ;3493.2
$LN3521:

;;; 	push(regs.ix[ix_iy].i);

        movzx     ecx, BYTE PTR ?ix_iy@@4EA                     ;3494.20
$LN3522:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A[0+ecx*2+20] ;3494.7
$LN3523:
        add       edx, 15                                       ;3493.2
        mov       DWORD PTR ?cycles_used@@3IA, edx              ;3493.2
$LN3524:
        call      ?push@@YAXG@Z                                 ;3494.2
                                ; LOE ebx ebp esi edi
$B372$2:                        ; Preds $B372$1
$LN3525:

;;; }

        pop       ecx                                           ;3495.1
        ret                                                     ;3495.1
        ALIGN     4
                                ; LOE
; mark_end;
?push_ix@@YAXXZ ENDP
.LN?push_ix@@YAXXZ:
;?push_ix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push_ix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_pcix@@YAXXZ
; -- Begin  ?ld_pcix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_pcix@@YAXXZ	PROC NEAR PRIVATE
$B373$1:                        ; Preds $B373$0

;;; {

$LN3526:
$LN3527:

;;; 	cycles_used += 8;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3499.2
$LN3528:

;;; 	regs.pc = regs.ix[ix_iy].i;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3500.25
$LN3529:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3500.12
$LN3530:
        add       eax, 8                                        ;3499.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3499.2
$LN3531:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, cx          ;3500.2

;;; }

$LN3532:
        ret                                                     ;3501.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_pcix@@YAXXZ ENDP
.LN?ld_pcix@@YAXXZ:
;?ld_pcix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_pcix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ex_deix@@YAXXZ
; -- Begin  ?ex_deix@@YAXXZ
; mark_begin;
       ALIGN     4

?ex_deix@@YAXXZ	PROC NEAR PRIVATE
$B374$1:                        ; Preds $B374$0

;;; {

$LN3533:
$LN3534:

;;; 	exdehl();

        call      ?exdehl@@YAXXZ                                ;3505.2
                                ; LOE ebx ebp esi edi
$B374$2:                        ; Preds $B374$1

;;; 	/*
;;; 	unsigned short t;
;;; 	cycles_used += 8;//guessed
;;; 	t = regs.w.de;
;;; 	regs.w.de = regs.ix[ix_iy].i;
;;; 	regs.ix[ix_iy].i=t;
;;; 	*/
;;; }

$LN3535:
        ret                                                     ;3513.1
        ALIGN     4
                                ; LOE
; mark_end;
?ex_deix@@YAXXZ ENDP
.LN?ex_deix@@YAXXZ:
;?ex_deix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ex_deix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?exdehl@@YAXXZ
; -- Begin  ?exdehl@@YAXXZ
; mark_begin;
       ALIGN     4

?exdehl@@YAXXZ	PROC NEAR PRIVATE
$B375$1:                        ; Preds $B375$0

;;; {

$LN3536:
$LN3537:

;;; 	unsigned short t;
;;; 	cycles_used += 4;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2567.2
$LN3538:

;;; 	t = regs.w.de;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+4          ;2568.6
$LN3539:

;;; 	regs.w.de = regs.w.hl;

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2569.14
$LN3540:
        add       eax, 4                                        ;2567.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2567.2
$LN3541:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+4, dx           ;2569.2
$LN3542:

;;; 	regs.w.hl = t;

        mov       WORD PTR ?regs@@4UREG_PACK@@A+6, cx           ;2570.2

;;; }

$LN3543:
        ret                                                     ;2571.1
        ALIGN     4
                                ; LOE
; mark_end;
?exdehl@@YAXXZ ENDP
.LN?exdehl@@YAXXZ:
;?exdehl@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?exdehl@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ld_spix@@YAXXZ
; -- Begin  ?ld_spix@@YAXXZ
; mark_begin;
       ALIGN     4

?ld_spix@@YAXXZ	PROC NEAR PRIVATE
$B376$1:                        ; Preds $B376$0

;;; {

$LN3544:
$LN3545:

;;; 	cycles_used += 10;

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;3517.2
$LN3546:

;;; 	regs.sp = regs.ix[ix_iy].i;

        movzx     edx, BYTE PTR ?ix_iy@@4EA                     ;3518.25
$LN3547:
        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A[0+edx*2+20] ;3518.12
$LN3548:
        add       eax, 10                                       ;3517.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;3517.2
$LN3549:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, cx           ;3518.2

;;; }

$LN3550:
        ret                                                     ;3519.1
        ALIGN     4
                                ; LOE
; mark_end;
?ld_spix@@YAXXZ ENDP
.LN?ld_spix@@YAXXZ:
;?ld_spix@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ld_spix@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pfx_dd@@YAXXZ
; -- Begin  ?pfx_dd@@YAXXZ
; mark_begin;
       ALIGN     4

?pfx_dd@@YAXXZ	PROC NEAR PRIVATE
$B377$1:                        ; Preds $B377$0

;;; {

$LN3551:
        push      ebx                                           ;3533.1
$LN3552:

;;; 	unsigned char i;
;;; 
;;; 	i = get_imm8();

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3536.6
        lea       eax, DWORD PTR [edx+1]                        ;3536.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3536.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;3536.6
        push      edx                                           ;3536.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3536.6
                                ; LOE eax ebp esi edi
$B377$2:                        ; Preds $B377$1
$LN3553:

;;; 	if (i != 0xcb)

        movzx     ebx, al                                       ;3537.6
$LN3554:
        cmp       ebx, 203                                      ;3537.2
        je        $B377$6       ; Prob 16%                      ;3537.2
                                ; LOE eax ebx ebp esi edi
$B377$3:                        ; Preds $B377$2
$LN3555:

;;; 	{
;;; 		incr();

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;3539.3
$LN3556:

;;; 		//IX
;;; 		ix_iy = R_IX;

        mov       BYTE PTR ?ix_iy@@4EA, 0                       ;3541.3
$LN3557:
        mov       edx, ecx                                      ;3539.3
        and       edx, -128                                     ;3539.3
$LN3558:
        push      eax                                           ;3536.6
        push      4                                             ;3536.6
$LN3559:
        add       ecx, 1                                        ;3539.3
        and       ecx, 127                                      ;3539.3
        or        ecx, edx                                      ;3539.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, cl          ;3539.3
$LN3560:

;;; 		do_stats(CS_DD, i);

        call      ?do_stats@@YAXHE@Z                            ;3542.3
                                ; LOE ebx ebp esi edi
$B377$12:                       ; Preds $B377$3
        add       esp, 8                                        ;3542.3
                                ; LOE ebx ebp esi edi
$B377$4:                        ; Preds $B377$12
$LN3561:

;;; 		ixiyjump_tab[i]();

        call      DWORD PTR ?ixiyjump_tab@@4QBQ6AXXZB[0+ebx*4]  ;3543.3
                                ; LOE ebp esi edi
$B377$5:                        ; Preds $B377$4

;;; 	}
;;; 	else
;;; 	{
;;; 		//r gets incremented in pfx_cb
;;; 		ix_iy=R_CBIX;
;;; 		pfx_cb();
;;; 		ix_iy=R_IX;
;;; 	}
;;; }

$LN3562:
        pop       ebx                                           ;3552.1
        ret                                                     ;3552.1
                                ; LOE
$B377$6:                        ; Preds $B377$2                 ; Infreq
$LN3563:
        mov       BYTE PTR ?ix_iy@@4EA, 3                       ;3548.3
$LN3564:
        call      ?pfx_cb@@YAXXZ                                ;3549.3
                                ; LOE ebp esi edi
$B377$7:                        ; Preds $B377$6                 ; Infreq
$LN3565:
        mov       BYTE PTR ?ix_iy@@4EA, 0                       ;3550.3
        pop       ebx                                           ;3550.3
        ret                                                     ;3550.3
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
?pfx_dd@@YAXXZ ENDP
.LN?pfx_dd@@YAXXZ:
;?pfx_dd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pfx_dd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pfx_cb@@YAXXZ
; -- Begin  ?pfx_cb@@YAXXZ
; mark_begin;
       ALIGN     4

?pfx_cb@@YAXXZ	PROC NEAR PRIVATE
$B378$1:                        ; Preds $B378$0

;;; {

$LN3566:
        push      edi                                           ;2110.1
        push      esi                                           ;2110.1
        push      ebp                                           ;2110.1
        push      ebx                                           ;2110.1
        sub       esp, 8                                        ;2110.1
$LN3567:

;;; 	unsigned char i;
;;; 	unsigned char *r, *r2;
;;; 	unsigned char v;
;;; 	signed char o;
;;; 	unsigned char mask;
;;; 
;;; 	incr();

        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;2117.2
        mov       eax, edx                                      ;2117.2
        and       eax, -128                                     ;2117.2
        add       edx, 1                                        ;2117.2
        and       edx, 127                                      ;2117.2
        or        edx, eax                                      ;2117.2
$LN3568:

;;; 
;;; 	if (ix_iy == R_CBIX || ix_iy == R_CBIY)

        movzx     eax, BYTE PTR ?ix_iy@@4EA                     ;2119.22
$LN3569:
        cmp       eax, 3                                        ;2119.2
$LN3570:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, dl          ;2117.2
$LN3571:
        je        $B378$146     ; Prob 16%                      ;2119.2
                                ; LOE eax
$B378$2:                        ; Preds $B378$1
        cmp       eax, 2                                        ;2119.2
        je        $B378$146     ; Prob 5%                       ;2119.2
                                ; LOE
$B378$3:                        ; Preds $B378$2
        xor       esi, esi                                      ;
                                ; LOE esi
$B378$4:                        ; Preds $B378$147 $B378$3
$LN3572:

;;; 	{
;;; 		o = get_imm8();
;;; 		cycles_used += 8;
;;; 	}
;;; 
;;; 	i = get_imm8();

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2125.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2125.6
        push      edx                                           ;2125.6
        lea       eax, DWORD PTR [edx+1]                        ;2125.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2125.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2125.6
                                ; LOE eax esi
$B378$150:                      ; Preds $B378$4
        mov       ebx, eax                                      ;2125.6
                                ; LOE ebx esi
$B378$5:                        ; Preds $B378$150
$LN3573:

;;; 
;;; 	if (ix_iy != R_CBIX && ix_iy != R_CBIY)

        movzx     ebp, BYTE PTR ?ix_iy@@4EA                     ;2127.22
$LN3574:
        cmp       ebp, 3                                        ;2127.2
        je        $B378$9       ; Prob 16%                      ;2127.2
                                ; LOE ebx ebp esi
$B378$6:                        ; Preds $B378$5
        cmp       ebp, 2                                        ;2127.2
        je        $B378$9       ; Prob 41%                      ;2127.2
                                ; LOE ebx ebp esi
$B378$7:                        ; Preds $B378$6
$LN3575:
        push      ebx                                           ;2125.6
        push      1                                             ;2125.6
$LN3576:

;;; 	{
;;; 		do_stats(CS_CB, i);

        call      ?do_stats@@YAXHE@Z                            ;2129.3
                                ; LOE ebx esi
$B378$151:                      ; Preds $B378$7
        add       esp, 8                                        ;2129.3
                                ; LOE ebx esi
$B378$8:                        ; Preds $B378$151
$LN3577:

;;; 	}
;;; 
;;; 	if (ix_iy == R_CBIX)

        movzx     ebp, BYTE PTR ?ix_iy@@4EA                     ;2132.21
                                ; LOE ebx ebp esi
$B378$9:                        ; Preds $B378$8 $B378$6 $B378$5
$LN3578:
        cmp       ebp, 3                                        ;2132.2
        je        $B378$126     ; Prob 5%                       ;2132.2
                                ; LOE ebx ebp esi
$B378$10:                       ; Preds $B378$9
$LN3579:

;;; 	{
;;; 		r = machine->peeka(regs.ix[R_IX].i + o);
;;; 		//undocumented
;;; 		switch (i&7)
;;; 		{
;;; 			case 0: r2 = &regs.b.b; break;
;;; 			case 1: r2 = &regs.b.c; break;
;;; 			case 2: r2 = &regs.b.d; break;
;;; 			case 3: r2 = &regs.b.e; break;
;;; 			case 4: r2 = &regs.b.h; break;
;;; 			case 5: r2 = &regs.b.l; break;
;;; 			case 6:	r2 = NULL; break;
;;; 			case 7: r2 = &regs.b.a; break;
;;; 		}
;;; 	}
;;; 	else if (ix_iy == R_CBIY)

        cmp       ebp, 2                                        ;2148.7
        je        $B378$106     ; Prob 5%                       ;2148.7
                                ; LOE ebx esi
$B378$11:                       ; Preds $B378$10
$LN3580:

;;; 	{
;;; 		r = machine->peeka(regs.ix[R_IY].i + o);
;;; 		//undocumented
;;; 		switch (i&7)
;;; 		{
;;; 			case 0: r2 = &regs.b.b; break;
;;; 			case 1: r2 = &regs.b.c; break;
;;; 			case 2: r2 = &regs.b.d; break;
;;; 			case 3: r2 = &regs.b.e; break;
;;; 			case 4: r2 = &regs.b.h; break;
;;; 			case 5: r2 = &regs.b.l; break;
;;; 			case 6:	r2 = NULL; break;
;;; 			case 7: r2 = &regs.b.a; break;
;;; 		}
;;; 	}
;;; 	else
;;; 	{
;;; 		switch (i&7)

        movzx     edx, bl                                       ;2166.11
$LN3581:
        mov       ebx, edx                                      ;2166.13
        and       ebx, 7                                        ;2166.13
$LN3582:
        cmp       ebx, 7                                        ;2166.3
        ja        $B378$30      ; Prob 50%                      ;2166.3
                                ; LOE edx ebx esi
$B378$12:                       ; Preds $B378$11
        mov       ebp, DWORD PTR $$1$$TPKT$253_2$0$252[0+ebx*4] ;2166.3
        jmp       ebp                                           ;2166.3
                                ; LOE edx ebx esi
$$1$253_2$TAG$7$0$252::
$B378$14:                       ; Preds $B378$12
$LN3583:

;;; 		{
;;; 			case 0: r = &regs.b.b; break;
;;; 			case 1: r = &regs.b.c; break;
;;; 			case 2: r = &regs.b.d; break;
;;; 			case 3: r = &regs.b.e; break;
;;; 			case 4: r = &regs.b.h; break;
;;; 			case 5: r = &regs.b.l; break;
;;; 			case 6:	r = machine->peeka(regs.w.hl);break;
;;; 			case 7: r = &regs.b.a; break;

        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2175.17
        jmp       $B378$31      ; Prob 100%                     ;2175.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$6$0$252::
$B378$16:                       ; Preds $B378$12
$LN3584:
        movzx     ebp, WORD PTR ?regs@@4UREG_PACK@@A+6          ;2174.31
$LN3585:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2174.25
$LN3586:
        push      ebp                                           ;2174.31
$LN3587:
        mov       DWORD PTR [esp+8], edx                        ;2174.25
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;2174.25
                                ; LOE eax ebx esi
$B378$152:                      ; Preds $B378$16
        mov       edx, DWORD PTR [esp+4]                        ;
        mov       edi, eax                                      ;2174.25
        jmp       $B378$31      ; Prob 100%                     ;2174.25
                                ; LOE edx ebx esi edi dl dh
$$1$253_2$TAG$5$0$252::
$B378$19:                       ; Preds $B378$12
$LN3588:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2173.17
        jmp       $B378$31      ; Prob 100%                     ;2173.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$4$0$252::
$B378$21:                       ; Preds $B378$12
$LN3589:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;2172.17
        jmp       $B378$31      ; Prob 100%                     ;2172.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$3$0$252::
$B378$23:                       ; Preds $B378$12
$LN3590:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2171.17
        jmp       $B378$31      ; Prob 100%                     ;2171.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$2$0$252::
$B378$25:                       ; Preds $B378$12
$LN3591:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;2170.17
        jmp       $B378$31      ; Prob 100%                     ;2170.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$1$0$252::
$B378$27:                       ; Preds $B378$12
$LN3592:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2169.17
        jmp       $B378$31      ; Prob 100%                     ;2169.17
                                ; LOE edx ebx esi edi
$$1$253_2$TAG$0$0$252::
$B378$29:                       ; Preds $B378$12
$LN3593:
        mov       edi, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;2168.17
        jmp       $B378$31      ; Prob 100%                     ;2168.17
                                ; LOE edx ebx esi edi
$B378$30:                       ; Preds $B378$11
        xor       edi, edi                                      ;
                                ; LOE edx ebx esi edi
$B378$31:                       ; Preds $B378$152 $B378$14 $B378$19 $B378$21 $B378$23
                                ;       $B378$25 $B378$27 $B378$29 $B378$30
$LN3594:

;;; 		}
;;; 		r2 = NULL;

        xor       ebp, ebp                                      ;2177.3
                                ; LOE edx ebx ebp esi edi
$B378$32:                       ; Preds $B378$145 $B378$110 $B378$112 $B378$114 $B378$116
                                ;       $B378$118 $B378$120 $B378$122 $B378$124 $B378$125
                                ;       $B378$31 $B378$130 $B378$132 $B378$134 $B378$136
                                ;       $B378$138 $B378$140 $B378$142 $B378$144
$LN3595:

;;; 	}
;;; 
;;; 	switch (i>>6)

        mov       eax, edx                                      ;2180.13
        sar       eax, 6                                        ;2180.13
$LN3596:
        test      eax, eax                                      ;2180.2
        je        $B378$68      ; Prob 20%                      ;2180.2
                                ; LOE eax edx ebx ebp esi edi
$B378$33:                       ; Preds $B378$32
        cmp       eax, 1                                        ;2180.2
        je        $B378$50      ; Prob 25%                      ;2180.2
                                ; LOE eax edx ebx ebp esi edi
$B378$34:                       ; Preds $B378$33
        cmp       eax, 2                                        ;2180.2
        jne       $B378$42      ; Prob 67%                      ;2180.2
                                ; LOE eax edx ebx ebp edi
$B378$35:                       ; Preds $B378$34
$LN3597:

;;; 	{
;;; 		case 0://rlc etc
;;; 			switch (i>>3)
;;; 			{
;;; 				case 0:	rlc(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 1:	rrc(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 2:	rl(r);  /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 3:	rr(r);  /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 4:	sla(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 5:	sra(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 6: sll(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				case 7: srl(r); /* undocumented */ if (r2) *r2=*r; /* undocumented */ break;
;;; 				default:
;;; 					assert(0);
;;; 			}
;;; 			if ((i&7)==6)
;;; 				cycles_used += 15;
;;; 			else
;;; 				cycles_used += 8;
;;; 			break;
;;; 
;;; 		case 1://bit
;;; 			if ((i&7)==6)
;;; 				cycles_used += 12;
;;; 			else
;;; 				cycles_used += 8;
;;; 
;;; 			i -= 64;
;;; 			i >>= 3;
;;; 			assert(i>=0&&i<8);
;;; 
;;; 			mask = 1<<i;
;;; 			v = *r & mask;
;;; 
;;; 			regs.b.f &= FLAGS_CF;
;;; 			regs.b.f |= (v&FLAGS_SF)|FLAGS_HF;
;;; 			if (!v)
;;; 				regs.b.f |= FLAGS_ZF|FLAGS_PF;
;;; 			
;;; 			if (ix_iy == R_CBIX)
;;; 			{
;;; 				//bit n,(IX+d) get XF and YF from high byte of IX+d
;;; 				regs.b.f |= ((regs.ix[R_IX].i + o)>>8)&(FLAGS_XF|FLAGS_YF);
;;; 			}
;;; 			else if (ix_iy == R_CBIY)
;;; 			{
;;; 				//bit n,(IY+d) get XF and YF from high byte of IY+d
;;; 				regs.b.f |= ((regs.ix[R_IY].i + o)>>8)&(FLAGS_XF|FLAGS_YF);
;;; 			}
;;; 			else if ((i&7)==6)
;;; 			{
;;; 				regs.b.f |= regs.secret&(FLAGS_XF|FLAGS_YF);
;;; 			}
;;; 			else
;;; 			{
;;; 				regs.b.f |= v&(FLAGS_XF|FLAGS_YF);
;;; 			}
;;; 			break;
;;; 
;;; 		case 2://res
;;; #pragma message("res needs to generate write cycles when (hl) is target")
;;; 			if ((i&7)==6)

        cmp       ebx, 6                                        ;2242.4
        je        $B378$62      ; Prob 16%                      ;2242.4
                                ; LOE edx ebp edi
$B378$36:                       ; Preds $B378$35
$LN3598:

;;; 				cycles_used += 15;
;;; 			else
;;; 				cycles_used += 8;

        mov       esi, DWORD PTR ?cycles_used@@3IA              ;2245.5
        add       esi, 8                                        ;2245.5
        mov       DWORD PTR ?cycles_used@@3IA, esi              ;2245.5
                                ; LOE edx ebp edi
$B378$37:                       ; Preds $B378$62 $B378$36
$LN3599:

;;; 
;;; 			i -= 128;

        add       edx, -128                                     ;2247.4
        movzx     ebx, dl                                       ;2247.4
$LN3600:

;;; 			i >>= 3;

        shr       ebx, 3                                        ;2248.4
$LN3601:

;;; 			assert(i>=0&&i<8);

        test      ebx, ebx                                      ;2249.4
        jl        $B378$39      ; Prob 16%                      ;2249.4
                                ; LOE ebx ebp edi
$B378$38:                       ; Preds $B378$37
        cmp       ebx, 8                                        ;2249.4
        jl        $B378$40      ; Prob 78%                      ;2249.4
                                ; LOE ebx ebp edi
$B378$39:                       ; Preds $B378$37 $B378$38
        push      2249                                          ;2249.4
        push      OFFSET FLAT: ??_C@_09A@?4?2emu?4cpp?$AA@      ;2249.4
        push      OFFSET FLAT: ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@ ;2249.4
        call      __assert                                      ;2249.4
                                ; LOE ebx ebp edi
$B378$153:                      ; Preds $B378$39
        add       esp, 12                                       ;2249.4
                                ; LOE ebx ebp edi
$B378$40:                       ; Preds $B378$153 $B378$38
$LN3602:

;;; 			mask = 1<<i;
;;; 			*r &= ~mask;

        movzx     edx, BYTE PTR [edi]                           ;2251.4
$LN3603:
        mov       ecx, ebx                                      ;2250.14
        mov       esi, 1                                        ;2250.14
        shl       esi, cl                                       ;2250.14
        and       esi, 255                                      ;2250.14
$LN3604:
        not       esi                                           ;2251.11
$LN3605:
        and       edx, esi                                      ;2251.4
        movzx     edx, dl                                       ;2251.4
        mov       BYTE PTR [edi], dl                            ;2251.4
$LN3606:

;;; 			if (r2)//undocumented

        test      ebp, ebp                                      ;2252.4
        je        $B378$61      ; Prob 12%                      ;2252.4
                                ; LOE edx ebp
$B378$41:                       ; Preds $B378$40
$LN3607:

;;; 				*r2 = *r;

        mov       BYTE PTR [ebp], dl                            ;2253.5
        add       esp, 8                                        ;2253.5
        pop       ebx                                           ;2253.5
        pop       ebp                                           ;2253.5
        pop       esi                                           ;2253.5
        pop       edi                                           ;2253.5
        ret                                                     ;2253.5
                                ; LOE
$B378$42:                       ; Preds $B378$34
$LN3608:
        cmp       eax, 3                                        ;2180.2
        jne       $B378$61      ; Prob 50%                      ;2180.2
                                ; LOE edx ebx ebp edi
$B378$43:                       ; Preds $B378$42
$LN3609:

;;; 			break;
;;; 
;;; 		case 3://set
;;; #pragma message("set needs to generate write cycles when (hl) is target")
;;; 			if ((i&7)==6)

        cmp       ebx, 6                                        ;2258.4
        je        $B378$63      ; Prob 16%                      ;2258.4
                                ; LOE edx ebp edi
$B378$44:                       ; Preds $B378$43
$LN3610:

;;; 				cycles_used += 15;
;;; 			else
;;; 				cycles_used += 8;

        mov       esi, DWORD PTR ?cycles_used@@3IA              ;2261.5
        add       esi, 8                                        ;2261.5
        mov       DWORD PTR ?cycles_used@@3IA, esi              ;2261.5
                                ; LOE edx ebp edi
$B378$45:                       ; Preds $B378$63 $B378$44
$LN3611:

;;; 
;;; 			i -= 192;

        add       edx, 64                                       ;2263.4
        movzx     ebx, dl                                       ;2263.4
$LN3612:

;;; 			i >>= 3;

        shr       ebx, 3                                        ;2264.4
$LN3613:

;;; 			assert(i>=0&&i<8);

        test      ebx, ebx                                      ;2265.4
        jl        $B378$47      ; Prob 16%                      ;2265.4
                                ; LOE ebx ebp edi
$B378$46:                       ; Preds $B378$45
        cmp       ebx, 8                                        ;2265.4
        jl        $B378$48      ; Prob 78%                      ;2265.4
                                ; LOE ebx ebp edi
$B378$47:                       ; Preds $B378$45 $B378$46
        push      2265                                          ;2265.4
        push      OFFSET FLAT: ??_C@_09A@?4?2emu?4cpp?$AA@      ;2265.4
        push      OFFSET FLAT: ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@ ;2265.4
        call      __assert                                      ;2265.4
                                ; LOE ebx ebp edi
$B378$154:                      ; Preds $B378$47
        add       esp, 12                                       ;2265.4
                                ; LOE ebx ebp edi
$B378$48:                       ; Preds $B378$154 $B378$46
$LN3614:

;;; 			mask = 1<<i;
;;; 			*r |= mask;

        movzx     edx, BYTE PTR [edi]                           ;2267.4
$LN3615:
        mov       ecx, ebx                                      ;2266.14
        mov       esi, 1                                        ;2266.14
        shl       esi, cl                                       ;2266.14
$LN3616:
        or        edx, esi                                      ;2267.4
        movzx     edx, dl                                       ;2267.4
        mov       BYTE PTR [edi], dl                            ;2267.4
$LN3617:

;;; 			if (r2)//undocumented

        test      ebp, ebp                                      ;2268.4
        je        $B378$61      ; Prob 12%                      ;2268.4
                                ; LOE edx ebp
$B378$49:                       ; Preds $B378$48
$LN3618:

;;; 				*r2 = *r;

        mov       BYTE PTR [ebp], dl                            ;2269.5
        add       esp, 8                                        ;2269.5
        pop       ebx                                           ;2269.5
        pop       ebp                                           ;2269.5
        pop       esi                                           ;2269.5
        pop       edi                                           ;2269.5
        ret                                                     ;2269.5
                                ; LOE
$B378$50:                       ; Preds $B378$33
$LN3619:
        cmp       ebx, 6                                        ;2203.4
        je        $B378$67      ; Prob 16%                      ;2203.4
                                ; LOE edx esi edi
$B378$51:                       ; Preds $B378$50
$LN3620:
        mov       ebp, DWORD PTR ?cycles_used@@3IA              ;2206.5
        add       ebp, 8                                        ;2206.5
        mov       DWORD PTR ?cycles_used@@3IA, ebp              ;2206.5
                                ; LOE edx esi edi
$B378$52:                       ; Preds $B378$67 $B378$51
$LN3621:
        add       edx, -64                                      ;2208.4
        movzx     ebx, dl                                       ;2208.4
$LN3622:
        shr       ebx, 3                                        ;2209.4
$LN3623:
        test      ebx, ebx                                      ;2210.4
        jl        $B378$54      ; Prob 16%                      ;2210.4
                                ; LOE ebx esi edi
$B378$53:                       ; Preds $B378$52
        cmp       ebx, 8                                        ;2210.4
        jl        $B378$55      ; Prob 78%                      ;2210.4
                                ; LOE ebx esi edi
$B378$54:                       ; Preds $B378$52 $B378$53
        push      2210                                          ;2210.4
        push      OFFSET FLAT: ??_C@_09A@?4?2emu?4cpp?$AA@      ;2210.4
        push      OFFSET FLAT: ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@ ;2210.4
        call      __assert                                      ;2210.4
                                ; LOE ebx esi edi
$B378$155:                      ; Preds $B378$54
        add       esp, 12                                       ;2210.4
                                ; LOE ebx esi edi
$B378$55:                       ; Preds $B378$155 $B378$53
$LN3624:
        movzx     edx, BYTE PTR ?regs@@4UREG_PACK@@A            ;2215.4
$LN3625:
        movzx     edi, BYTE PTR [edi]                           ;2213.9
$LN3626:
        mov       ecx, ebx                                      ;2212.14
        mov       ebp, 1                                        ;2212.14
        shl       ebp, cl                                       ;2212.14
$LN3627:
        and       edx, 1                                        ;2215.4
$LN3628:
        and       edi, ebp                                      ;2213.13
        and       edi, 255                                      ;2213.13
$LN3629:
        mov       ebp, edi                                      ;2216.19
        and       ebp, -128                                     ;2216.19
$LN3630:
        or        ebp, -240                                     ;2216.29
$LN3631:
        or        edx, ebp                                      ;2216.4
        movzx     edx, dl                                       ;2216.4
$LN3632:
        test      edi, edi                                      ;2217.4
        jne       $B378$57      ; Prob 50%                      ;2217.4
                                ; LOE edx ebx esi edi
$B378$56:                       ; Preds $B378$55
$LN3633:
        or        edx, 68                                       ;2218.5
                                ; LOE edx ebx esi edi
$B378$57:                       ; Preds $B378$56 $B378$55
$LN3634:
        movzx     ebp, BYTE PTR ?ix_iy@@4EA                     ;2220.23
$LN3635:
        cmp       ebp, 3                                        ;2220.4
        je        $B378$66      ; Prob 16%                      ;2220.4
                                ; LOE edx ebx ebp esi edi
$B378$58:                       ; Preds $B378$57
$LN3636:
        cmp       ebp, 2                                        ;2225.9
        je        $B378$65      ; Prob 16%                      ;2225.9
                                ; LOE edx ebx esi edi
$B378$59:                       ; Preds $B378$58
$LN3637:
        and       ebx, 7                                        ;2230.16
$LN3638:
        cmp       ebx, 6                                        ;2230.9
        je        $B378$64      ; Prob 16%                      ;2230.9
                                ; LOE edx edi
$B378$60:                       ; Preds $B378$59
$LN3639:
        and       edi, 40                                       ;2236.19
$LN3640:
        or        edx, edi                                      ;2236.5
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2236.5
                                ; LOE
$B378$61:                       ; Preds $B378$40 $B378$48 $B378$60 $B378$42
$LN3641:

;;; 			break;
;;; 	}
;;; }

        add       esp, 8                                        ;2272.1
        pop       ebx                                           ;2272.1
        pop       ebp                                           ;2272.1
        pop       esi                                           ;2272.1
        pop       edi                                           ;2272.1
        ret                                                     ;2272.1
                                ; LOE
$B378$62:                       ; Preds $B378$35                ; Infreq
$LN3642:
        mov       esi, DWORD PTR ?cycles_used@@3IA              ;2243.5
        add       esi, 15                                       ;2243.5
        mov       DWORD PTR ?cycles_used@@3IA, esi              ;2243.5
        jmp       $B378$37      ; Prob 100%                     ;2243.5
                                ; LOE edx ebp edi
$B378$63:                       ; Preds $B378$43                ; Infreq
$LN3643:
        mov       esi, DWORD PTR ?cycles_used@@3IA              ;2259.5
        add       esi, 15                                       ;2259.5
        mov       DWORD PTR ?cycles_used@@3IA, esi              ;2259.5
        jmp       $B378$45      ; Prob 100%                     ;2259.5
                                ; LOE edx ebp edi
$B378$64:                       ; Preds $B378$59                ; Infreq
$LN3644:
        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+32         ;2232.17
$LN3645:
        and       eax, 40                                       ;2232.29
$LN3646:
        or        edx, eax                                      ;2232.5
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2232.5
        add       esp, 8                                        ;2232.5
        pop       ebx                                           ;2232.5
        pop       ebp                                           ;2232.5
        pop       esi                                           ;2232.5
        pop       edi                                           ;2232.5
        ret                                                     ;2232.5
                                ; LOE
$B378$65:                       ; Preds $B378$58                ; Infreq
$LN3647:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2215.4
$LN3648:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+22         ;2228.19
$LN3649:
        add       eax, esi                                      ;2228.37
$LN3650:
        sar       eax, 8                                        ;2228.41
$LN3651:
        and       eax, 40                                       ;2228.44
$LN3652:
        or        edx, eax                                      ;2228.5
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2228.5
        add       esp, 8                                        ;2228.5
        pop       ebx                                           ;2228.5
        pop       ebp                                           ;2228.5
        pop       esi                                           ;2228.5
        pop       edi                                           ;2228.5
        ret                                                     ;2228.5
                                ; LOE
$B378$66:                       ; Preds $B378$57                ; Infreq
$LN3653:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+20         ;2223.19
$LN3654:
        add       eax, esi                                      ;2223.37
$LN3655:
        sar       eax, 8                                        ;2223.41
$LN3656:
        and       eax, 40                                       ;2223.44
$LN3657:
        or        edx, eax                                      ;2223.5
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;2223.5
        add       esp, 8                                        ;2223.5
        pop       ebx                                           ;2223.5
        pop       ebp                                           ;2223.5
        pop       esi                                           ;2223.5
        pop       edi                                           ;2223.5
        ret                                                     ;2223.5
                                ; LOE
$B378$67:                       ; Preds $B378$50                ; Infreq
$LN3658:
        mov       ebp, DWORD PTR ?cycles_used@@3IA              ;2204.5
        add       ebp, 12                                       ;2204.5
        mov       DWORD PTR ?cycles_used@@3IA, ebp              ;2204.5
        jmp       $B378$52      ; Prob 100%                     ;2204.5
                                ; LOE edx esi edi
$B378$68:                       ; Preds $B378$32                ; Infreq
$LN3659:
        sar       edx, 3                                        ;2183.15
$LN3660:
        cmp       edx, 7                                        ;2183.4
        ja        $B378$102     ; Prob 50%                      ;2183.4
                                ; LOE edx ebx ebp edi
$B378$69:                       ; Preds $B378$68                ; Infreq
        mov       edx, DWORD PTR $$1$$TPKT$253_3$0$252[0+edx*4] ;2183.4
        jmp       edx                                           ;2183.4
                                ; LOE ebx ebp edi
$$1$253_3$TAG$7$0$252::
$B378$71:                       ; Preds $B378$69                ; Infreq
$LN3661:
        mov       eax, edi                                      ;2192.13
        call      ?srl@@YAXPAE@Z                                ;2192.13
                                ; LOE ebx ebp edi
$B378$72:                       ; Preds $B378$71                ; Infreq
$LN3662:
        test      ebp, ebp                                      ;2192.40
        je        $B378$103     ; Prob 12%                      ;2192.40
                                ; LOE ebx ebp edi
$B378$73:                       ; Preds $B378$72                ; Infreq
$LN3663:
        movzx     eax, BYTE PTR [edi]                           ;2192.53
$LN3664:
        mov       BYTE PTR [ebp], al                            ;2192.48
        jmp       $B378$103     ; Prob 100%                     ;2192.48
                                ; LOE ebx
$$1$253_3$TAG$6$0$252::
$B378$75:                       ; Preds $B378$69                ; Infreq
$LN3665:
        mov       eax, edi                                      ;2191.13
        call      ?sll@@YAXPAE@Z                                ;2191.13
                                ; LOE ebx ebp edi
$B378$76:                       ; Preds $B378$75                ; Infreq
$LN3666:
        test      ebp, ebp                                      ;2191.40
        je        $B378$103     ; Prob 12%                      ;2191.40
                                ; LOE ebx ebp edi
$B378$77:                       ; Preds $B378$76                ; Infreq
$LN3667:
        movzx     eax, BYTE PTR [edi]                           ;2191.53
$LN3668:
        mov       BYTE PTR [ebp], al                            ;2191.48
        jmp       $B378$103     ; Prob 100%                     ;2191.48
                                ; LOE ebx
$$1$253_3$TAG$5$0$252::
$B378$79:                       ; Preds $B378$69                ; Infreq
$LN3669:
        mov       eax, edi                                      ;2190.13
        call      ?sra@@YAXPAE@Z                                ;2190.13
                                ; LOE ebx ebp edi
$B378$80:                       ; Preds $B378$79                ; Infreq
$LN3670:
        test      ebp, ebp                                      ;2190.40
        je        $B378$103     ; Prob 12%                      ;2190.40
                                ; LOE ebx ebp edi
$B378$81:                       ; Preds $B378$80                ; Infreq
$LN3671:
        movzx     eax, BYTE PTR [edi]                           ;2190.53
$LN3672:
        mov       BYTE PTR [ebp], al                            ;2190.48
        jmp       $B378$103     ; Prob 100%                     ;2190.48
                                ; LOE ebx
$$1$253_3$TAG$4$0$252::
$B378$83:                       ; Preds $B378$69                ; Infreq
$LN3673:
        mov       eax, edi                                      ;2189.13
        call      ?sla@@YAXPAE@Z                                ;2189.13
                                ; LOE ebx ebp edi
$B378$84:                       ; Preds $B378$83                ; Infreq
$LN3674:
        test      ebp, ebp                                      ;2189.40
        je        $B378$103     ; Prob 12%                      ;2189.40
                                ; LOE ebx ebp edi
$B378$85:                       ; Preds $B378$84                ; Infreq
$LN3675:
        movzx     eax, BYTE PTR [edi]                           ;2189.53
$LN3676:
        mov       BYTE PTR [ebp], al                            ;2189.48
        jmp       $B378$103     ; Prob 100%                     ;2189.48
                                ; LOE ebx
$$1$253_3$TAG$3$0$252::
$B378$87:                       ; Preds $B378$69                ; Infreq
$LN3677:
        mov       eax, edi                                      ;2188.13
        call      ?rr@@YAXPAE@Z                                 ;2188.13
                                ; LOE ebx ebp edi
$B378$88:                       ; Preds $B378$87                ; Infreq
$LN3678:
        test      ebp, ebp                                      ;2188.40
        je        $B378$103     ; Prob 12%                      ;2188.40
                                ; LOE ebx ebp edi
$B378$89:                       ; Preds $B378$88                ; Infreq
$LN3679:
        movzx     eax, BYTE PTR [edi]                           ;2188.53
$LN3680:
        mov       BYTE PTR [ebp], al                            ;2188.48
        jmp       $B378$103     ; Prob 100%                     ;2188.48
                                ; LOE ebx
$$1$253_3$TAG$2$0$252::
$B378$91:                       ; Preds $B378$69                ; Infreq
$LN3681:
        mov       eax, edi                                      ;2187.13
        call      ?rl@@YAXPAE@Z                                 ;2187.13
                                ; LOE ebx ebp edi
$B378$92:                       ; Preds $B378$91                ; Infreq
$LN3682:
        test      ebp, ebp                                      ;2187.40
        je        $B378$103     ; Prob 12%                      ;2187.40
                                ; LOE ebx ebp edi
$B378$93:                       ; Preds $B378$92                ; Infreq
$LN3683:
        movzx     eax, BYTE PTR [edi]                           ;2187.53
$LN3684:
        mov       BYTE PTR [ebp], al                            ;2187.48
        jmp       $B378$103     ; Prob 100%                     ;2187.48
                                ; LOE ebx
$$1$253_3$TAG$1$0$252::
$B378$95:                       ; Preds $B378$69                ; Infreq
$LN3685:
        mov       eax, edi                                      ;2186.13
        call      ?rrc@@YAXPAE@Z                                ;2186.13
                                ; LOE ebx ebp edi
$B378$96:                       ; Preds $B378$95                ; Infreq
$LN3686:
        test      ebp, ebp                                      ;2186.40
        je        $B378$103     ; Prob 12%                      ;2186.40
                                ; LOE ebx ebp edi
$B378$97:                       ; Preds $B378$96                ; Infreq
$LN3687:
        movzx     eax, BYTE PTR [edi]                           ;2186.53
$LN3688:
        mov       BYTE PTR [ebp], al                            ;2186.48
        jmp       $B378$103     ; Prob 100%                     ;2186.48
                                ; LOE ebx
$$1$253_3$TAG$0$0$252::
$B378$99:                       ; Preds $B378$69                ; Infreq
$LN3689:
        mov       eax, edi                                      ;2185.13
        call      ?rlc@@YAXPAE@Z                                ;2185.13
                                ; LOE ebx ebp edi
$B378$100:                      ; Preds $B378$99                ; Infreq
$LN3690:
        test      ebp, ebp                                      ;2185.40
        je        $B378$103     ; Prob 12%                      ;2185.40
                                ; LOE ebx ebp edi
$B378$101:                      ; Preds $B378$100               ; Infreq
$LN3691:
        movzx     eax, BYTE PTR [edi]                           ;2185.53
$LN3692:
        mov       BYTE PTR [ebp], al                            ;2185.48
        jmp       $B378$103     ; Prob 100%                     ;2185.48
                                ; LOE ebx
$B378$102:                      ; Preds $B378$68                ; Infreq
$LN3693:
        push      2194                                          ;2194.6
        push      OFFSET FLAT: ??_C@_09A@?4?2emu?4cpp?$AA@      ;2194.6
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;2194.6
        call      __assert                                      ;2194.6
                                ; LOE ebx
$B378$156:                      ; Preds $B378$102               ; Infreq
        add       esp, 12                                       ;2194.6
                                ; LOE ebx
$B378$103:                      ; Preds $B378$156 $B378$73 $B378$72 $B378$77 $B378$76
                                ;       $B378$81 $B378$80 $B378$85 $B378$84 $B378$89
                                ;       $B378$88 $B378$93 $B378$92 $B378$97 $B378$96
                                ;       $B378$101 $B378$100     ; Infreq
$LN3694:
        cmp       ebx, 6                                        ;2196.4
        je        $B378$105     ; Prob 16%                      ;2196.4
                                ; LOE
$B378$104:                      ; Preds $B378$103               ; Infreq
$LN3695:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2199.5
        add       eax, 8                                        ;2199.5
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2199.5
        add       esp, 8                                        ;2199.5
        pop       ebx                                           ;2199.5
        pop       ebp                                           ;2199.5
        pop       esi                                           ;2199.5
        pop       edi                                           ;2199.5
        ret                                                     ;2199.5
                                ; LOE
$B378$105:                      ; Preds $B378$103               ; Infreq
$LN3696:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2197.5
        add       eax, 15                                       ;2197.5
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2197.5
        add       esp, 8                                        ;2197.5
        pop       ebx                                           ;2197.5
        pop       ebp                                           ;2197.5
        pop       esi                                           ;2197.5
        pop       edi                                           ;2197.5
        ret                                                     ;2197.5
                                ; LOE
$B378$106:                      ; Preds $B378$10                ; Infreq
$LN3697:
        movzx     ebp, WORD PTR ?regs@@4UREG_PACK@@A+22         ;2150.22
$LN3698:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2150.16
$LN3699:
        add       ebp, esi                                      ;2150.40
        movzx     edi, bp                                       ;2150.40
        push      edi                                           ;2150.40
$LN3700:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;2150.16
                                ; LOE eax ebx esi
$B378$157:                      ; Preds $B378$106               ; Infreq
        mov       edi, eax                                      ;2150.16
                                ; LOE ebx esi edi
$B378$107:                      ; Preds $B378$157               ; Infreq
$LN3701:
        movzx     edx, bl                                       ;2152.11
$LN3702:
        mov       ebx, edx                                      ;2152.13
        and       ebx, 7                                        ;2152.13
$LN3703:
        cmp       ebx, 7                                        ;2152.3
        ja        $B378$125     ; Prob 50%                      ;2152.3
                                ; LOE edx ebx esi edi
$B378$108:                      ; Preds $B378$107               ; Infreq
        mov       ebp, DWORD PTR $$1$$TPKT$253_1$0$252[0+ebx*4] ;2152.3
        jmp       ebp                                           ;2152.3
                                ; LOE edx ebx esi edi
$$1$253_1$TAG$7$0$252::
$B378$110:                      ; Preds $B378$108               ; Infreq
$LN3704:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2161.18
        jmp       $B378$32      ; Prob 100%                     ;2161.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$6$0$252::
$B378$112:                      ; Preds $B378$108               ; Infreq
$LN3705:
        xor       ebp, ebp                                      ;2160.12
        jmp       $B378$32      ; Prob 100%                     ;2160.12
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$5$0$252::
$B378$114:                      ; Preds $B378$108               ; Infreq
$LN3706:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2159.18
        jmp       $B378$32      ; Prob 100%                     ;2159.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$4$0$252::
$B378$116:                      ; Preds $B378$108               ; Infreq
$LN3707:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;2158.18
        jmp       $B378$32      ; Prob 100%                     ;2158.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$3$0$252::
$B378$118:                      ; Preds $B378$108               ; Infreq
$LN3708:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2157.18
        jmp       $B378$32      ; Prob 100%                     ;2157.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$2$0$252::
$B378$120:                      ; Preds $B378$108               ; Infreq
$LN3709:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;2156.18
        jmp       $B378$32      ; Prob 100%                     ;2156.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$1$0$252::
$B378$122:                      ; Preds $B378$108               ; Infreq
$LN3710:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2155.18
        jmp       $B378$32      ; Prob 100%                     ;2155.18
                                ; LOE edx ebx ebp esi edi
$$1$253_1$TAG$0$0$252::
$B378$124:                      ; Preds $B378$108               ; Infreq
$LN3711:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;2154.18
        jmp       $B378$32      ; Prob 100%                     ;2154.18
                                ; LOE edx ebx ebp esi edi
$B378$125:                      ; Preds $B378$107               ; Infreq
        xor       ebp, ebp                                      ;
        jmp       $B378$32      ; Prob 100%                     ;
                                ; LOE edx ebx ebp esi edi
$B378$126:                      ; Preds $B378$9                 ; Infreq
$LN3712:
        movzx     ebp, WORD PTR ?regs@@4UREG_PACK@@A+20         ;2134.22
$LN3713:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2134.16
$LN3714:
        add       ebp, esi                                      ;2134.40
        movzx     edi, bp                                       ;2134.40
        push      edi                                           ;2134.40
$LN3715:
        call      ?peeka@MACHINE@@QAEPAEG@Z                     ;2134.16
                                ; LOE eax ebx esi
$B378$158:                      ; Preds $B378$126               ; Infreq
        mov       edi, eax                                      ;2134.16
                                ; LOE ebx esi edi
$B378$127:                      ; Preds $B378$158               ; Infreq
$LN3716:
        movzx     edx, bl                                       ;2136.11
$LN3717:
        mov       ebx, edx                                      ;2136.13
        and       ebx, 7                                        ;2136.13
$LN3718:
        cmp       ebx, 7                                        ;2136.3
        ja        $B378$145     ; Prob 50%                      ;2136.3
                                ; LOE edx ebx esi edi
$B378$128:                      ; Preds $B378$127               ; Infreq
        mov       ebp, DWORD PTR $$1$$TPKT$253_0$0$252[0+ebx*4] ;2136.3
        jmp       ebp                                           ;2136.3
                                ; LOE edx ebx esi edi
$$1$253_0$TAG$7$0$252::
$B378$130:                      ; Preds $B378$128               ; Infreq
$LN3719:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+1      ;2145.18
        jmp       $B378$32      ; Prob 100%                     ;2145.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$6$0$252::
$B378$132:                      ; Preds $B378$128               ; Infreq
$LN3720:
        xor       ebp, ebp                                      ;2144.12
        jmp       $B378$32      ; Prob 100%                     ;2144.12
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$5$0$252::
$B378$134:                      ; Preds $B378$128               ; Infreq
$LN3721:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+6      ;2143.18
        jmp       $B378$32      ; Prob 100%                     ;2143.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$4$0$252::
$B378$136:                      ; Preds $B378$128               ; Infreq
$LN3722:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+7      ;2142.18
        jmp       $B378$32      ; Prob 100%                     ;2142.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$3$0$252::
$B378$138:                      ; Preds $B378$128               ; Infreq
$LN3723:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+4      ;2141.18
        jmp       $B378$32      ; Prob 100%                     ;2141.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$2$0$252::
$B378$140:                      ; Preds $B378$128               ; Infreq
$LN3724:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+5      ;2140.18
        jmp       $B378$32      ; Prob 100%                     ;2140.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$1$0$252::
$B378$142:                      ; Preds $B378$128               ; Infreq
$LN3725:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+2      ;2139.18
        jmp       $B378$32      ; Prob 100%                     ;2139.18
                                ; LOE edx ebx ebp esi edi
$$1$253_0$TAG$0$0$252::
$B378$144:                      ; Preds $B378$128               ; Infreq
$LN3726:
        mov       ebp, OFFSET FLAT: ?regs@@4UREG_PACK@@A+3      ;2138.18
        jmp       $B378$32      ; Prob 100%                     ;2138.18
                                ; LOE edx ebx ebp esi edi
$B378$145:                      ; Preds $B378$127               ; Infreq
        xor       ebp, ebp                                      ;
        jmp       $B378$32      ; Prob 100%                     ;
                                ; LOE edx ebx ebp esi edi
$B378$146:                      ; Preds $B378$1 $B378$2         ; Infreq
$LN3727:
        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;2121.7
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;2121.7
        push      edx                                           ;2121.7
        lea       eax, DWORD PTR [edx+1]                        ;2121.7
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;2121.7
        call      ?peekc@MACHINE@@QAEEG@Z                       ;2121.7
                                ; LOE eax
$B378$147:                      ; Preds $B378$146               ; Infreq
        movsx     esi, al                                       ;2121.7
$LN3728:
        mov       eax, DWORD PTR ?cycles_used@@3IA              ;2122.3
        add       eax, 8                                        ;2122.3
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;2122.3
        jmp       $B378$4       ; Prob 100%                     ;2122.3
        ALIGN     4
                                ; LOE esi
; mark_end;
?pfx_cb@@YAXXZ ENDP
.LN?pfx_cb@@YAXXZ:
;?pfx_cb@@YAXXZ	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$253_2$0$252	DD	OFFSET FLAT: $$1$253_2$TAG$0$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$1$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$2$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$3$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$4$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$5$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$6$0$252
	DD	OFFSET FLAT: $$1$253_2$TAG$7$0$252
$$1$$TPKT$253_1$0$252	DD	OFFSET FLAT: $$1$253_1$TAG$0$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$1$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$2$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$3$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$4$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$5$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$6$0$252
	DD	OFFSET FLAT: $$1$253_1$TAG$7$0$252
$$1$$TPKT$253_0$0$252	DD	OFFSET FLAT: $$1$253_0$TAG$0$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$1$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$2$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$3$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$4$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$5$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$6$0$252
	DD	OFFSET FLAT: $$1$253_0$TAG$7$0$252
$$1$$TPKT$253_3$0$252	DD	OFFSET FLAT: $$1$253_3$TAG$0$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$1$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$2$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$3$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$4$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$5$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$6$0$252
	DD	OFFSET FLAT: $$1$253_3$TAG$7$0$252
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pfx_cb@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rlc@@YAXPAE@Z
; -- Begin  ?rlc@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?rlc@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B379$1:                        ; Preds $B379$0

;;; {

$LN3729:
        push      ebx                                           ;148.1
        mov       ecx, eax                                      ;148.1
$LN3730:

;;; 	unsigned char c;
;;; 
;;; 	c=(unsigned char)!!(*a&0x80);

        movzx     eax, BYTE PTR [ecx]                           ;151.23
$LN3731:
        mov       ebx, eax                                      ;151.25
        and       ebx, 128                                      ;151.25
$LN3732:

;;; 	*a<<=1;

        add       eax, eax                                      ;152.2
$LN3733:
        xor       edx, edx                                      ;151.2
        test      ebx, ebx                                      ;151.2
        setne     dl                                            ;151.2
$LN3734:

;;; 	*a|=c;

        or        eax, edx                                      ;153.2
        movzx     eax, al                                       ;153.2
        mov       BYTE PTR [ecx], al                            ;153.2
$LN3735:

;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       eax, 168                                      ;154.16
$LN3736:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;154.2
$LN3737:

;;; 	if (!*a)

        movzx     ebx, BYTE PTR [ecx]                           ;155.8
$LN3738:
        test      ebx, ebx                                      ;155.2
        jne       $B379$3       ; Prob 50%                      ;155.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B379$2:                        ; Preds $B379$1
$LN3739:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, 64                                       ;156.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;156.3
$LN3740:

;;; 	regs.b.f |= parity[*a];

        movzx     ebx, BYTE PTR [ecx]                           ;157.22
                                ; LOE eax edx ebx ebp esi edi
$B379$3:                        ; Preds $B379$2 $B379$1
$LN3741:
        movzx     ecx, BYTE PTR ?parity@@4QBEB[ebx]             ;157.14
$LN3742:
        or        eax, ecx                                      ;157.2
        movzx     eax, al                                       ;157.2
$LN3743:

;;; 	if(c)

        test      edx, edx                                      ;158.2
        je        $B379$5       ; Prob 50%                      ;158.2
                                ; LOE eax ebp esi edi
$B379$4:                        ; Preds $B379$3
$LN3744:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, -255                                     ;159.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;159.3
        pop       ebx                                           ;159.3
        ret                                                     ;159.3
                                ; LOE ebp esi edi
$B379$5:                        ; Preds $B379$3
$LN3745:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;154.2
                                ; LOE ebp esi edi
$B379$6:                        ; Preds $B379$5

;;; }

$LN3746:
        pop       ebx                                           ;160.1
        ret                                                     ;160.1
        ALIGN     4
                                ; LOE
; mark_end;
?rlc@@YAXPAE@Z ENDP
.LN?rlc@@YAXPAE@Z:
;?rlc@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rlc@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rrc@@YAXPAE@Z
; -- Begin  ?rrc@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?rrc@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B380$1:                        ; Preds $B380$0

;;; {

$LN3747:
        push      ebx                                           ;164.1
        mov       ecx, eax                                      ;164.1
$LN3748:

;;; 	unsigned char c;
;;; 
;;; 	c=*a&1;

        movzx     eax, BYTE PTR [ecx]                           ;167.5
$LN3749:
        mov       edx, eax                                      ;167.7
        and       edx, 1                                        ;167.7
$LN3750:

;;; 	*a>>=1;

        shr       eax, 1                                        ;168.2
$LN3751:

;;; 	*a|=c<<7;

        mov       ebx, edx                                      ;169.9
        shl       ebx, 7                                        ;169.9
$LN3752:
        or        eax, ebx                                      ;169.2
        movzx     eax, al                                       ;169.2
        mov       BYTE PTR [ecx], al                            ;169.2
$LN3753:

;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       eax, 168                                      ;170.16
$LN3754:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;170.2
$LN3755:

;;; 	if (!*a)

        movzx     ebx, BYTE PTR [ecx]                           ;171.8
$LN3756:
        test      ebx, ebx                                      ;171.2
        jne       $B380$3       ; Prob 50%                      ;171.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B380$2:                        ; Preds $B380$1
$LN3757:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, 64                                       ;172.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;172.3
$LN3758:

;;; 	regs.b.f |= parity[*a];

        movzx     ebx, BYTE PTR [ecx]                           ;173.22
                                ; LOE eax edx ebx ebp esi edi
$B380$3:                        ; Preds $B380$2 $B380$1
$LN3759:
        movzx     ecx, BYTE PTR ?parity@@4QBEB[ebx]             ;173.14
$LN3760:
        or        eax, ecx                                      ;173.2
        movzx     eax, al                                       ;173.2
$LN3761:

;;; 	if(c)

        test      edx, edx                                      ;174.2
        je        $B380$5       ; Prob 50%                      ;174.2
                                ; LOE eax ebp esi edi
$B380$4:                        ; Preds $B380$3
$LN3762:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, -255                                     ;175.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;175.3
        pop       ebx                                           ;175.3
        ret                                                     ;175.3
                                ; LOE ebp esi edi
$B380$5:                        ; Preds $B380$3
$LN3763:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;170.2
                                ; LOE ebp esi edi
$B380$6:                        ; Preds $B380$5

;;; }

$LN3764:
        pop       ebx                                           ;176.1
        ret                                                     ;176.1
        ALIGN     4
                                ; LOE
; mark_end;
?rrc@@YAXPAE@Z ENDP
.LN?rrc@@YAXPAE@Z:
;?rrc@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rrc@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rl@@YAXPAE@Z
; -- Begin  ?rl@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?rl@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B381$1:                        ; Preds $B381$0

;;; {

$LN3765:
        push      ebx                                           ;110.1
        mov       ecx, eax                                      ;110.1
$LN3766:

;;; 	unsigned char b, c;
;;; 	c = (unsigned char)(*a&0x80);

        movzx     eax, BYTE PTR [ecx]                           ;112.23
$LN3767:
        mov       edx, eax                                      ;112.25
$LN3768:

;;; 	b = (unsigned char)!!(regs.b.f&FLAGS_CF);

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;113.24
$LN3769:
        and       edx, 128                                      ;112.25
$LN3770:
        and       ebx, 1                                        ;113.33
$LN3771:

;;; 	*a<<=1;

        add       eax, eax                                      ;114.2
$LN3772:

;;; 	*a |= b;

        or        eax, ebx                                      ;115.2
        movzx     eax, al                                       ;115.2
        mov       BYTE PTR [ecx], al                            ;115.2
$LN3773:

;;; 
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       eax, 168                                      ;117.16
$LN3774:

;;; 	if (c)

        test      edx, edx                                      ;118.2
        je        $B381$3       ; Prob 50%                      ;118.2
                                ; LOE eax ecx ebp esi edi
$B381$2:                        ; Preds $B381$1
$LN3775:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, 1                                        ;119.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;119.3
        jmp       $B381$4       ; Prob 100%                     ;119.3
                                ; LOE eax ecx ebp esi edi
$B381$3:                        ; Preds $B381$1
$LN3776:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;117.2
                                ; LOE eax ecx ebp esi edi
$B381$4:                        ; Preds $B381$2 $B381$3
$LN3777:

;;; 	if (!*a)

        movzx     edx, BYTE PTR [ecx]                           ;120.8
$LN3778:
        test      edx, edx                                      ;120.2
        jne       $B381$6       ; Prob 50%                      ;120.2
                                ; LOE eax edx ecx ebp esi edi
$B381$5:                        ; Preds $B381$4
$LN3779:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, 64                                       ;121.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;121.3
$LN3780:

;;; 	regs.b.f |= parity[*a];

        movzx     edx, BYTE PTR [ecx]                           ;122.22
                                ; LOE eax edx ebp esi edi
$B381$6:                        ; Preds $B381$5 $B381$4
$LN3781:
        movzx     edx, BYTE PTR ?parity@@4QBEB[edx]             ;122.14
$LN3782:
        or        eax, edx                                      ;122.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;122.2

;;; 
;;; return;

$LN3783:
        pop       ebx                                           ;124.1
        ret                                                     ;124.1
        ALIGN     4
                                ; LOE
; mark_end;
?rl@@YAXPAE@Z ENDP
.LN?rl@@YAXPAE@Z:
;?rl@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rl@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rr@@YAXPAE@Z
; -- Begin  ?rr@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?rr@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B382$1:                        ; Preds $B382$0

;;; {

$LN3784:
        push      ebx                                           ;129.1
        mov       ecx, eax                                      ;129.1
$LN3785:

;;; 	unsigned char b, c;
;;; 	c = (unsigned char)(*a&1);

        movzx     eax, BYTE PTR [ecx]                           ;131.23
$LN3786:
        mov       edx, eax                                      ;131.25
$LN3787:

;;; 	b = (unsigned char)!!(regs.b.f&FLAGS_CF);

        movzx     ebx, BYTE PTR ?regs@@4UREG_PACK@@A            ;132.24
$LN3788:
        and       edx, 1                                        ;131.25
$LN3789:

;;; 	*a>>=1;

        shr       eax, 1                                        ;133.2
$LN3790:

;;; 	*a |= b<<7;

        shl       ebx, 7                                        ;134.11
$LN3791:
        or        eax, ebx                                      ;134.2
        movzx     eax, al                                       ;134.2
        mov       BYTE PTR [ecx], al                            ;134.2
$LN3792:

;;; 
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       eax, 168                                      ;136.16
$LN3793:

;;; 	if (c)

        test      edx, edx                                      ;137.2
        je        $B382$3       ; Prob 50%                      ;137.2
                                ; LOE eax ecx ebp esi edi
$B382$2:                        ; Preds $B382$1
$LN3794:

;;; 		regs.b.f |= FLAGS_CF;

        or        eax, 1                                        ;138.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;138.3
        jmp       $B382$4       ; Prob 100%                     ;138.3
                                ; LOE eax ecx ebp esi edi
$B382$3:                        ; Preds $B382$1
$LN3795:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;136.2
                                ; LOE eax ecx ebp esi edi
$B382$4:                        ; Preds $B382$2 $B382$3
$LN3796:

;;; 	if (!*a)

        movzx     edx, BYTE PTR [ecx]                           ;139.8
$LN3797:
        test      edx, edx                                      ;139.2
        jne       $B382$6       ; Prob 50%                      ;139.2
                                ; LOE eax edx ecx ebp esi edi
$B382$5:                        ; Preds $B382$4
$LN3798:

;;; 		regs.b.f |= FLAGS_ZF;

        or        eax, 64                                       ;140.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;140.3
$LN3799:

;;; 	regs.b.f |= parity[*a];

        movzx     edx, BYTE PTR [ecx]                           ;141.22
                                ; LOE eax edx ebp esi edi
$B382$6:                        ; Preds $B382$5 $B382$4
$LN3800:
        movzx     edx, BYTE PTR ?parity@@4QBEB[edx]             ;141.14
$LN3801:
        or        eax, edx                                      ;141.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, al             ;141.2

;;; 
;;; return;

$LN3802:
        pop       ebx                                           ;143.1
        ret                                                     ;143.1
        ALIGN     4
                                ; LOE
; mark_end;
?rr@@YAXPAE@Z ENDP
.LN?rr@@YAXPAE@Z:
;?rr@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rr@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sla@@YAXPAE@Z
; -- Begin  ?sla@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?sla@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B383$1:                        ; Preds $B383$0

;;; {

$LN3803:
        push      ebx                                           ;180.1
$LN3804:

;;; 	unsigned char b;
;;; 	b = *a&0x80;

        movzx     edx, BYTE PTR [eax]                           ;182.7
$LN3805:
        mov       ecx, edx                                      ;182.9
        and       ecx, 128                                      ;182.9
$LN3806:

;;; 	*a <<= 1;

        add       edx, edx                                      ;183.2
        movzx     edx, dl                                       ;183.2
        mov       BYTE PTR [eax], dl                            ;183.2
$LN3807:

;;; 
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, 168                                      ;185.16
$LN3808:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;185.2
$LN3809:

;;; 	regs.b.f |= parity[*a];

        movzx     ebx, BYTE PTR [eax]                           ;186.22
$LN3810:
        movzx     ebx, BYTE PTR ?parity@@4QBEB[ebx]             ;186.14
$LN3811:
        or        edx, ebx                                      ;186.2
        movzx     edx, dl                                       ;186.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;186.2
$LN3812:

;;; 	if (!*a)

        movzx     eax, BYTE PTR [eax]                           ;187.8
$LN3813:
        test      eax, eax                                      ;187.2
        jne       $B383$3       ; Prob 50%                      ;187.2
                                ; LOE edx ecx ebp esi edi
$B383$2:                        ; Preds $B383$1
$LN3814:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, 64                                       ;188.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;188.3
                                ; LOE edx ecx ebp esi edi
$B383$3:                        ; Preds $B383$2 $B383$1
$LN3815:

;;; 	if (b)

        test      ecx, ecx                                      ;189.2
        je        $B383$5       ; Prob 50%                      ;189.2
                                ; LOE edx ebp esi edi
$B383$4:                        ; Preds $B383$3
$LN3816:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;190.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;190.3
                                ; LOE ebp esi edi
$B383$5:                        ; Preds $B383$4 $B383$3

;;; }

$LN3817:
        pop       ebx                                           ;191.1
        ret                                                     ;191.1
        ALIGN     4
                                ; LOE
; mark_end;
?sla@@YAXPAE@Z ENDP
.LN?sla@@YAXPAE@Z:
;?sla@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sla@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sra@@YAXPAE@Z
; -- Begin  ?sra@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?sra@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B384$1:                        ; Preds $B384$0

;;; {

$LN3818:
        push      ebx                                           ;195.1
$LN3819:

;;; 	unsigned char b;
;;; 	unsigned char c;
;;; 	b = *a&0x80;

        movzx     edx, BYTE PTR [eax]                           ;198.7
$LN3820:
        mov       ebx, edx                                      ;198.9
        and       ebx, -128                                     ;198.9
$LN3821:

;;; 	c = *a&1;

        mov       ecx, edx                                      ;199.9
        and       ecx, 1                                        ;199.9
$LN3822:

;;; 	*a >>= 1;

        shr       edx, 1                                        ;200.2
$LN3823:

;;; 	*a |= b;

        or        edx, ebx                                      ;201.2
        movzx     edx, dl                                       ;201.2
        mov       BYTE PTR [eax], dl                            ;201.2
$LN3824:

;;; 
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, 168                                      ;203.16
$LN3825:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;203.2
$LN3826:

;;; 	regs.b.f |= parity[*a];

        movzx     ebx, BYTE PTR [eax]                           ;204.22
$LN3827:
        movzx     ebx, BYTE PTR ?parity@@4QBEB[ebx]             ;204.14
$LN3828:
        or        edx, ebx                                      ;204.2
        movzx     edx, dl                                       ;204.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;204.2
$LN3829:

;;; 	if (!*a)

        movzx     eax, BYTE PTR [eax]                           ;205.8
$LN3830:
        test      eax, eax                                      ;205.2
        jne       $B384$3       ; Prob 50%                      ;205.2
                                ; LOE edx ecx ebp esi edi
$B384$2:                        ; Preds $B384$1
$LN3831:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, 64                                       ;206.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;206.3
                                ; LOE edx ecx ebp esi edi
$B384$3:                        ; Preds $B384$2 $B384$1
$LN3832:

;;; 	if (c)

        test      ecx, ecx                                      ;207.2
        je        $B384$5       ; Prob 50%                      ;207.2
                                ; LOE edx ebp esi edi
$B384$4:                        ; Preds $B384$3
$LN3833:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;208.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;208.3
                                ; LOE ebp esi edi
$B384$5:                        ; Preds $B384$4 $B384$3

;;; }

$LN3834:
        pop       ebx                                           ;209.1
        ret                                                     ;209.1
        ALIGN     4
                                ; LOE
; mark_end;
?sra@@YAXPAE@Z ENDP
.LN?sra@@YAXPAE@Z:
;?sra@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sra@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?sll@@YAXPAE@Z
; -- Begin  ?sll@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?sll@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B385$1:                        ; Preds $B385$0

;;; {

$LN3835:
$LN3836:

;;; 	unsigned char c;
;;; 	c = *a&0x80;

        movzx     edx, BYTE PTR [eax]                           ;215.7
$LN3837:
        mov       ecx, edx                                      ;215.9
        and       ecx, 128                                      ;215.9
$LN3838:

;;; 	*a <<= 1;

        add       edx, edx                                      ;216.2
        movzx     edx, dl                                       ;216.2
$LN3839:

;;; 	*a |= 1;

        or        edx, 1                                        ;217.2
        mov       BYTE PTR [eax], dl                            ;217.2
$LN3840:

;;; 	
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, 168                                      ;219.16
$LN3841:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;219.2
$LN3842:

;;; 	regs.b.f |= parity[*a];

        movzx     eax, BYTE PTR [eax]                           ;220.22
$LN3843:
        movzx     eax, BYTE PTR ?parity@@4QBEB[eax]             ;220.14
$LN3844:
        or        edx, eax                                      ;220.2
        movzx     edx, dl                                       ;220.2
$LN3845:

;;; //	if (!*a)
;;; //		regs.b.f |= FLAGS_ZF;
;;; 	if (c)

        test      ecx, ecx                                      ;223.2
        je        $B385$3       ; Prob 50%                      ;223.2
                                ; LOE edx ebx ebp esi edi
$B385$2:                        ; Preds $B385$1
$LN3846:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;224.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;224.3
        ret                                                     ;224.3
                                ; LOE ebx ebp esi edi
$B385$3:                        ; Preds $B385$1
$LN3847:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;219.2
                                ; LOE ebx ebp esi edi
$B385$4:                        ; Preds $B385$3

;;; }

$LN3848:
        ret                                                     ;225.1
        ALIGN     4
                                ; LOE
; mark_end;
?sll@@YAXPAE@Z ENDP
.LN?sll@@YAXPAE@Z:
;?sll@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?sll@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?srl@@YAXPAE@Z
; -- Begin  ?srl@@YAXPAE@Z
; mark_begin;
       ALIGN     4

?srl@@YAXPAE@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B386$1:                        ; Preds $B386$0

;;; {

$LN3849:
        push      ebx                                           ;229.1
$LN3850:

;;; 	unsigned char b;
;;; 	b = *a&1;

        movzx     edx, BYTE PTR [eax]                           ;231.7
$LN3851:
        mov       ecx, edx                                      ;231.9
        and       ecx, 1                                        ;231.9
$LN3852:

;;; 	*a >>= 1;

        shr       edx, 1                                        ;232.2
        mov       BYTE PTR [eax], dl                            ;232.2
$LN3853:

;;; 
;;; 	regs.b.f = *a&(FLAGS_XF|FLAGS_YF|FLAGS_SF);

        and       edx, 168                                      ;234.16
$LN3854:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;234.2
$LN3855:

;;; 	regs.b.f |= parity[*a];

        movzx     ebx, BYTE PTR [eax]                           ;235.22
$LN3856:
        movzx     ebx, BYTE PTR ?parity@@4QBEB[ebx]             ;235.14
$LN3857:
        or        edx, ebx                                      ;235.2
        movzx     edx, dl                                       ;235.2
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;235.2
$LN3858:

;;; 	if (!*a)

        movzx     eax, BYTE PTR [eax]                           ;236.8
$LN3859:
        test      eax, eax                                      ;236.2
        jne       $B386$3       ; Prob 50%                      ;236.2
                                ; LOE edx ecx ebp esi edi
$B386$2:                        ; Preds $B386$1
$LN3860:

;;; 		regs.b.f |= FLAGS_ZF;

        or        edx, 64                                       ;237.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;237.3
                                ; LOE edx ecx ebp esi edi
$B386$3:                        ; Preds $B386$2 $B386$1
$LN3861:

;;; 	if (b)

        test      ecx, ecx                                      ;238.2
        je        $B386$5       ; Prob 50%                      ;238.2
                                ; LOE edx ebp esi edi
$B386$4:                        ; Preds $B386$3
$LN3862:

;;; 		regs.b.f |= FLAGS_CF;

        or        edx, -255                                     ;239.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A, dl             ;239.3
                                ; LOE ebp esi edi
$B386$5:                        ; Preds $B386$4 $B386$3

;;; }

$LN3863:
        pop       ebx                                           ;240.1
        ret                                                     ;240.1
        ALIGN     4
                                ; LOE
; mark_end;
?srl@@YAXPAE@Z ENDP
.LN?srl@@YAXPAE@Z:
;?srl@@YAXPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?srl@@YAXPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?pfx_fd@@YAXXZ
; -- Begin  ?pfx_fd@@YAXXZ
; mark_begin;
       ALIGN     4

?pfx_fd@@YAXXZ	PROC NEAR PRIVATE
$B387$1:                        ; Preds $B387$0

;;; {

$LN3864:
        push      ebx                                           ;3558.1
$LN3865:

;;; 	unsigned char i;
;;; 	i = get_imm8();

        movzx     edx, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3560.6
        lea       eax, DWORD PTR [edx+1]                        ;3560.6
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;3560.6
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;3560.6
        push      edx                                           ;3560.6
        call      ?peekc@MACHINE@@QAEEG@Z                       ;3560.6
                                ; LOE eax ebp esi edi
$B387$2:                        ; Preds $B387$1
$LN3866:

;;; 	if (i != 0xcb)

        movzx     ebx, al                                       ;3561.6
$LN3867:
        cmp       ebx, 203                                      ;3561.2
        je        $B387$6       ; Prob 16%                      ;3561.2
                                ; LOE eax ebx ebp esi edi
$B387$3:                        ; Preds $B387$2
$LN3868:

;;; 	{
;;; 		incr();

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+13         ;3563.3
$LN3869:

;;; 		//IY
;;; 		ix_iy = R_IY;

        mov       BYTE PTR ?ix_iy@@4EA, 1                       ;3565.3
$LN3870:
        mov       edx, ecx                                      ;3563.3
        and       edx, -128                                     ;3563.3
$LN3871:
        push      eax                                           ;3560.6
        push      3                                             ;3560.6
$LN3872:
        add       ecx, 1                                        ;3563.3
        and       ecx, 127                                      ;3563.3
        or        ecx, edx                                      ;3563.3
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+13, cl          ;3563.3
$LN3873:

;;; 		do_stats(CS_FD, i);

        call      ?do_stats@@YAXHE@Z                            ;3566.3
                                ; LOE ebx ebp esi edi
$B387$12:                       ; Preds $B387$3
        add       esp, 8                                        ;3566.3
                                ; LOE ebx ebp esi edi
$B387$4:                        ; Preds $B387$12
$LN3874:

;;; 		ixiyjump_tab[i]();

        call      DWORD PTR ?ixiyjump_tab@@4QBQ6AXXZB[0+ebx*4]  ;3567.3
                                ; LOE ebp esi edi
$B387$5:                        ; Preds $B387$4

;;; 	}
;;; 	else
;;; 	{
;;; 		//r gets incremented in pfx_cb
;;; 		ix_iy=R_CBIY;
;;; 		pfx_cb();
;;; 		ix_iy=R_IX;
;;; 	}
;;; 	
;;; }

$LN3875:
        pop       ebx                                           ;3577.1
        ret                                                     ;3577.1
                                ; LOE
$B387$6:                        ; Preds $B387$2                 ; Infreq
$LN3876:
        mov       BYTE PTR ?ix_iy@@4EA, 2                       ;3572.3
$LN3877:
        call      ?pfx_cb@@YAXXZ                                ;3573.3
                                ; LOE ebp esi edi
$B387$7:                        ; Preds $B387$6                 ; Infreq
$LN3878:
        mov       BYTE PTR ?ix_iy@@4EA, 0                       ;3574.3
        pop       ebx                                           ;3574.3
        ret                                                     ;3574.3
        ALIGN     4
                                ; LOE ebp esi edi
; mark_end;
?pfx_fd@@YAXXZ ENDP
.LN?pfx_fd@@YAXXZ:
;?pfx_fd@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?pfx_fd@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?execute@@YAXE@Z
; -- Begin  ?execute@@YAXE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?execute@@YAXE@Z

?execute@@YAXE@Z	PROC NEAR
; parameter 1(i): 4 + esp
$B388$1:                        ; Preds $B388$0

;;; {

$LN3879:
$LN3880:
        movzx     eax, BYTE PTR [esp+4]                         ;3605.6
$LN3881:

;;; 	jump_tab[i]();

        call      DWORD PTR ?jump_tab@@4QBQ6AXXZB[0+eax*4]      ;3607.2
                                ; LOE ebx ebp esi edi
$B388$2:                        ; Preds $B388$1

;;; }

$LN3882:
        ret                                                     ;3608.1
        ALIGN     4
                                ; LOE
; mark_end;
?execute@@YAXE@Z ENDP
.LN?execute@@YAXE@Z:
;?execute@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?execute@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?push@@YAXG@Z
; -- Begin  ?push@@YAXG@Z
; mark_begin;
       ALIGN     4

?push@@YAXG@Z	PROC NEAR PRIVATE
; parameter 1(a): eax
$B389$1:                        ; Preds $B389$0

;;; {

$LN3883:
        sub       esp, 8                                        ;92.1
        mov       edx, eax                                      ;92.1
$LN3884:

;;; 	regs.sp -= 2;

        movzx     ecx, WORD PTR ?regs@@4UREG_PACK@@A+8          ;93.2
        add       ecx, -2                                       ;93.2
        movzx     eax, cx                                       ;93.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+8, ax           ;93.2
$LN3885:

;;; 	pokew(regs.sp,a);

        call      ?pokew@@YAXGG@Z                               ;94.2
                                ; LOE ebx ebp esi edi
$B389$2:                        ; Preds $B389$1
$LN3886:

;;; }

        add       esp, 8                                        ;95.1
        ret                                                     ;95.1
        ALIGN     4
                                ; LOE
; mark_end;
?push@@YAXG@Z ENDP
.LN?push@@YAXG@Z:
;?push@@YAXG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?push@@YAXG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?interrupt@@YAXXZ
; -- Begin  ?interrupt@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?interrupt@@YAXXZ

?interrupt@@YAXXZ	PROC NEAR
$B390$1:                        ; Preds $B390$0

;;; {

$LN3887:
        push      esi                                           ;3583.1
$LN3888:

;;; 	if (!regs.iff1)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+15         ;3584.7
$LN3889:
        test      eax, eax                                      ;3584.2
        je        $B390$10      ; Prob 28%                      ;3584.2
                                ; LOE ebx ebp esi edi
$B390$2:                        ; Preds $B390$1
$LN3890:

;;; 		return;
;;; 	switch (regs.im)

        movzx     eax, BYTE PTR ?regs@@4UREG_PACK@@A+17         ;3586.10
$LN3891:
        test      eax, eax                                      ;3586.2
        jl        $B390$10      ; Prob 67%                      ;3586.2
                                ; LOE eax ebx ebp esi edi
$B390$3:                        ; Preds $B390$2
        cmp       eax, 1                                        ;3586.2
        jle       $B390$8       ; Prob 22%                      ;3586.2
                                ; LOE eax ebx ebp esi edi
$B390$4:                        ; Preds $B390$3
        cmp       eax, 2                                        ;3586.2
        jne       $B390$10      ; Prob 50%                      ;3586.2
                                ; LOE ebx ebp esi edi
$B390$5:                        ; Preds $B390$4
$LN3892:

;;; 	{
;;; 		case 0:
;;; 		case 1:
;;; 			push(regs.pc);
;;; 			regs.iff1 = regs.iff2 = 0;
;;; 			regs.pc = 56;
;;; 			break;
;;; 		case 2:
;;; 			push(regs.pc);

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3595.9
$LN3893:
        call      ?push@@YAXG@Z                                 ;3595.4
                                ; LOE ebx ebp esi edi
$B390$6:                        ; Preds $B390$5
$LN3894:

;;; 			regs.iff1 = regs.iff2 = 0;
;;; 			regs.pc = peekw(((unsigned short)regs.i<<8)|0xff);

        movzx     ecx, BYTE PTR ?regs@@4UREG_PACK@@A+12         ;3597.37
$LN3895:
        xor       edx, edx                                      ;3596.16
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+16, dl          ;3596.16
$LN3896:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+15, dl          ;3596.4
$LN3897:
        shl       ecx, 8                                        ;3597.45
$LN3898:
        or        ecx, -65281                                   ;3597.48
        movzx     eax, cx                                       ;3597.48
$LN3899:
        call      ?peekw$@@YAGG@Z                               ;3597.14
                                ; LOE eax ebx ebp esi edi
$B390$7:                        ; Preds $B390$6
$LN3900:
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;3597.4
        pop       ecx                                           ;3597.4
        ret                                                     ;3597.4
                                ; LOE ebx ebp esi edi
$B390$8:                        ; Preds $B390$3
$LN3901:
        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;3590.9
$LN3902:
        call      ?push@@YAXG@Z                                 ;3590.4
                                ; LOE ebx ebp esi edi
$B390$9:                        ; Preds $B390$8
$LN3903:
        xor       eax, eax                                      ;3591.16
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+16, al          ;3591.16
$LN3904:
        mov       BYTE PTR ?regs@@4UREG_PACK@@A+15, al          ;3591.4
$LN3905:
        mov       edx, 56                                       ;3592.4
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, dx          ;3592.4
                                ; LOE ebx ebp esi edi
$B390$10:                       ; Preds $B390$1 $B390$2 $B390$9 $B390$4
$LN3906:

;;; 			break;
;;; 	}
;;; }

        pop       ecx                                           ;3600.1
        ret                                                     ;3600.1
        ALIGN     4
                                ; LOE
; mark_end;
?interrupt@@YAXXZ ENDP
.LN?interrupt@@YAXXZ:
;?interrupt@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?interrupt@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?halt@@YAXXZ
; -- Begin  ?halt@@YAXXZ
; mark_begin;
       ALIGN     4

?halt@@YAXXZ	PROC NEAR PRIVATE
$B391$1:                        ; Preds $B391$0

;;; {

$LN3907:
$LN3908:

;;; 	cycles_used += 4;//four for halt, four for nop

        mov       eax, DWORD PTR ?cycles_used@@3IA              ;1636.2
        add       eax, 4                                        ;1636.2
        mov       DWORD PTR ?cycles_used@@3IA, eax              ;1636.2
$LN3909:

;;; 	nop();

        call      ?nop@@YAXXZ                                   ;1637.2
                                ; LOE ebx ebp esi edi
$B391$2:                        ; Preds $B391$1
$LN3910:

;;; 	regs.pc-=1;

        movzx     eax, WORD PTR ?regs@@4UREG_PACK@@A+10         ;1638.2
        add       eax, -1                                       ;1638.2
        mov       WORD PTR ?regs@@4UREG_PACK@@A+10, ax          ;1638.2

;;; }

$LN3911:
        ret                                                     ;1639.1
        ALIGN     4
                                ; LOE
; mark_end;
?halt@@YAXXZ ENDP
.LN?halt@@YAXXZ:
;?halt@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?halt@@YAXXZ
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?regs@@4UREG_PACK@@A	DD 8 DUP (?)	; pad
	DB 1 DUP (?)	; pad
	DB 3 DUP (?)	; pad
?ix_iy@@4EA	DB 1 DUP (?)	; pad
	DB 3 DUP (?)	; pad
	PUBLIC ?cycles_used@@3IA
?cycles_used@@3IA	DD 1 DUP (?)	; pad
	PUBLIC ?tape_cycles@@3IA
?tape_cycles@@3IA	DD 1 DUP (?)	; pad
	PUBLIC ?tape_cycles_adjust@@3IA
?tape_cycles_adjust@@3IA	DD 1 DUP (?)	; pad
	PUBLIC ?ay_cycles@@3IA
?ay_cycles@@3IA	DD 1 DUP (?)	; pad
_BSS	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
	DD 3 DUP (0)	; pad
?parity@@4QBEB	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
	DB	0
	DB	4
	DB	4
	DB	0
	DB	0
	DB	4
	DB	4
	DB	0
	DB	4
	DB	0
	DB	0
	DB	4
?ixiyjump_tab@@4QBQ6AXXZB	DD	OFFSET FLAT: ?nop@@YAXXZ
	DD	OFFSET FLAT: ?ld_bci16@@YAXXZ
	DD	OFFSET FLAT: ?ld_bca@@YAXXZ
	DD	OFFSET FLAT: ?inc_bc@@YAXXZ
	DD	OFFSET FLAT: ?inc_b@@YAXXZ
	DD	OFFSET FLAT: ?dec_b@@YAXXZ
	DD	OFFSET FLAT: ?ld_bi8@@YAXXZ
	DD	OFFSET FLAT: ?rlca@@YAXXZ
	DD	OFFSET FLAT: ?exafaf@@YAXXZ
	DD	OFFSET FLAT: ?add_ixbc@@YAXXZ
	DD	OFFSET FLAT: ?ld_abc@@YAXXZ
	DD	OFFSET FLAT: ?dec_bc@@YAXXZ
	DD	OFFSET FLAT: ?inc_c@@YAXXZ
	DD	OFFSET FLAT: ?dec_c@@YAXXZ
	DD	OFFSET FLAT: ?ld_ci8@@YAXXZ
	DD	OFFSET FLAT: ?rrca@@YAXXZ
	DD	OFFSET FLAT: ?djnz@@YAXXZ
	DD	OFFSET FLAT: ?ld_dei16@@YAXXZ
	DD	OFFSET FLAT: ?ld_dea@@YAXXZ
	DD	OFFSET FLAT: ?inc_de@@YAXXZ
	DD	OFFSET FLAT: ?inc_d@@YAXXZ
	DD	OFFSET FLAT: ?dec_d@@YAXXZ
	DD	OFFSET FLAT: ?ld_di8@@YAXXZ
	DD	OFFSET FLAT: ?rla@@YAXXZ
	DD	OFFSET FLAT: ?jr@@YAXXZ
	DD	OFFSET FLAT: ?add_ixde@@YAXXZ
	DD	OFFSET FLAT: ?ld_ade@@YAXXZ
	DD	OFFSET FLAT: ?dec_de@@YAXXZ
	DD	OFFSET FLAT: ?inc_e@@YAXXZ
	DD	OFFSET FLAT: ?dec_e@@YAXXZ
	DD	OFFSET FLAT: ?ld_ei8@@YAXXZ
	DD	OFFSET FLAT: ?rra@@YAXXZ
	DD	OFFSET FLAT: ?jr_nz@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixi16@@YAXXZ
	DD	OFFSET FLAT: ?ld_i16ix@@YAXXZ
	DD	OFFSET FLAT: ?inc_ix@@YAXXZ
	DD	OFFSET FLAT: ?inc_ixh@@YAXXZ
	DD	OFFSET FLAT: ?dec_ixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhi8@@YAXXZ
	DD	OFFSET FLAT: ?daa@@YAXXZ
	DD	OFFSET FLAT: ?jr_z@@YAXXZ
	DD	OFFSET FLAT: ?add_ixix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixci16@@YAXXZ
	DD	OFFSET FLAT: ?dec_ix@@YAXXZ
	DD	OFFSET FLAT: ?inc_ixl@@YAXXZ
	DD	OFFSET FLAT: ?dec_ixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixli8@@YAXXZ
	DD	OFFSET FLAT: ?cpl@@YAXXZ
	DD	OFFSET FLAT: ?jr_nc@@YAXXZ
	DD	OFFSET FLAT: ?ld_spi16@@YAXXZ
	DD	OFFSET FLAT: ?ld_i16a@@YAXXZ
	DD	OFFSET FLAT: ?inc_sp@@YAXXZ
	DD	OFFSET FLAT: ?inc_cix@@YAXXZ
	DD	OFFSET FLAT: ?dec_cix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixi8@@YAXXZ
	DD	OFFSET FLAT: ?scf@@YAXXZ
	DD	OFFSET FLAT: ?jr_c@@YAXXZ
	DD	OFFSET FLAT: ?add_ixsp@@YAXXZ
	DD	OFFSET FLAT: ?ld_ai16@@YAXXZ
	DD	OFFSET FLAT: ?dec_sp@@YAXXZ
	DD	OFFSET FLAT: ?inc_a@@YAXXZ
	DD	OFFSET FLAT: ?dec_a@@YAXXZ
	DD	OFFSET FLAT: ?ld_ai8@@YAXXZ
	DD	OFFSET FLAT: ?ccf@@YAXXZ
	DD	OFFSET FLAT: ?ld_bb@@YAXXZ
	DD	OFFSET FLAT: ?ld_bc@@YAXXZ
	DD	OFFSET FLAT: ?ld_bd@@YAXXZ
	DD	OFFSET FLAT: ?ld_be@@YAXXZ
	DD	OFFSET FLAT: ?ld_bixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_bixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_bix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ba@@YAXXZ
	DD	OFFSET FLAT: ?ld_cb@@YAXXZ
	DD	OFFSET FLAT: ?ld_cc@@YAXXZ
	DD	OFFSET FLAT: ?ld_cd@@YAXXZ
	DD	OFFSET FLAT: ?ld_ce@@YAXXZ
	DD	OFFSET FLAT: ?ld_cixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_cixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_cix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ca@@YAXXZ
	DD	OFFSET FLAT: ?ld_db@@YAXXZ
	DD	OFFSET FLAT: ?ld_dc@@YAXXZ
	DD	OFFSET FLAT: ?ld_dd@@YAXXZ
	DD	OFFSET FLAT: ?ld_de@@YAXXZ
	DD	OFFSET FLAT: ?ld_dixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_dixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_dix@@YAXXZ
	DD	OFFSET FLAT: ?ld_da@@YAXXZ
	DD	OFFSET FLAT: ?ld_eb@@YAXXZ
	DD	OFFSET FLAT: ?ld_ec@@YAXXZ
	DD	OFFSET FLAT: ?ld_ed@@YAXXZ
	DD	OFFSET FLAT: ?ld_ee@@YAXXZ
	DD	OFFSET FLAT: ?ld_eixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_eixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_eix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ea@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhb@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhc@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhd@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhe@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixhixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_hix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixha@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixlb@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixlc@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixld@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixle@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixlixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixlixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_lix@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixla@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixb@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixc@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixd@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixe@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixl@@YAXXZ
	DD	OFFSET FLAT: ?halt@@YAXXZ
	DD	OFFSET FLAT: ?ld_ixa@@YAXXZ
	DD	OFFSET FLAT: ?ld_ab@@YAXXZ
	DD	OFFSET FLAT: ?ld_ac@@YAXXZ
	DD	OFFSET FLAT: ?ld_ad@@YAXXZ
	DD	OFFSET FLAT: ?ld_ae@@YAXXZ
	DD	OFFSET FLAT: ?ld_aixh@@YAXXZ
	DD	OFFSET FLAT: ?ld_aixl@@YAXXZ
	DD	OFFSET FLAT: ?ld_aix@@YAXXZ
	DD	OFFSET FLAT: ?ld_aa@@YAXXZ
	DD	OFFSET FLAT: ?add_b@@YAXXZ
	DD	OFFSET FLAT: ?add_c@@YAXXZ
	DD	OFFSET FLAT: ?add_d@@YAXXZ
	DD	OFFSET FLAT: ?add_e@@YAXXZ
	DD	OFFSET FLAT: ?add_ixh@@YAXXZ
	DD	OFFSET FLAT: ?add_ixl@@YAXXZ
	DD	OFFSET FLAT: ?add_ix@@YAXXZ
	DD	OFFSET FLAT: ?add_a@@YAXXZ
	DD	OFFSET FLAT: ?adc_b@@YAXXZ
	DD	OFFSET FLAT: ?adc_c@@YAXXZ
	DD	OFFSET FLAT: ?adc_d@@YAXXZ
	DD	OFFSET FLAT: ?adc_e@@YAXXZ
	DD	OFFSET FLAT: ?adc_ixh@@YAXXZ
	DD	OFFSET FLAT: ?adc_ixl@@YAXXZ
	DD	OFFSET FLAT: ?adc_ix@@YAXXZ
	DD	OFFSET FLAT: ?adc_a@@YAXXZ
	DD	OFFSET FLAT: ?sub_b@@YAXXZ
	DD	OFFSET FLAT: ?sub_c@@YAXXZ
	DD	OFFSET FLAT: ?sub_d@@YAXXZ
	DD	OFFSET FLAT: ?sub_e@@YAXXZ
	DD	OFFSET FLAT: ?sub_ixh@@YAXXZ
	DD	OFFSET FLAT: ?sub_ixl@@YAXXZ
	DD	OFFSET FLAT: ?sub_ix@@YAXXZ
	DD	OFFSET FLAT: ?sub_a@@YAXXZ
	DD	OFFSET FLAT: ?sbc_b@@YAXXZ
	DD	OFFSET FLAT: ?sbc_c@@YAXXZ
	DD	OFFSET FLAT: ?sbc_d@@YAXXZ
	DD	OFFSET FLAT: ?sbc_e@@YAXXZ
	DD	OFFSET FLAT: ?sbc_ixh@@YAXXZ
	DD	OFFSET FLAT: ?sbc_ixl@@YAXXZ
	DD	OFFSET FLAT: ?sbc_ix@@YAXXZ
	DD	OFFSET FLAT: ?sbc_a@@YAXXZ
	DD	OFFSET FLAT: ?and_b@@YAXXZ
	DD	OFFSET FLAT: ?and_c@@YAXXZ
	DD	OFFSET FLAT: ?and_d@@YAXXZ
	DD	OFFSET FLAT: ?and_e@@YAXXZ
	DD	OFFSET FLAT: ?and_ixh@@YAXXZ
	DD	OFFSET FLAT: ?and_ixl@@YAXXZ
	DD	OFFSET FLAT: ?and_ix@@YAXXZ
	DD	OFFSET FLAT: ?and_a@@YAXXZ
	DD	OFFSET FLAT: ?xor_b@@YAXXZ
	DD	OFFSET FLAT: ?xor_c@@YAXXZ
	DD	OFFSET FLAT: ?xor_d@@YAXXZ
	DD	OFFSET FLAT: ?xor_e@@YAXXZ
	DD	OFFSET FLAT: ?xor_ixh@@YAXXZ
	DD	OFFSET FLAT: ?xor_ixl@@YAXXZ
	DD	OFFSET FLAT: ?xor_ix@@YAXXZ
	DD	OFFSET FLAT: ?xor_a@@YAXXZ
	DD	OFFSET FLAT: ?or_b@@YAXXZ
	DD	OFFSET FLAT: ?or_c@@YAXXZ
	DD	OFFSET FLAT: ?or_d@@YAXXZ
	DD	OFFSET FLAT: ?or_e@@YAXXZ
	DD	OFFSET FLAT: ?or_ixh@@YAXXZ
	DD	OFFSET FLAT: ?or_ixl@@YAXXZ
	DD	OFFSET FLAT: ?or_ix@@YAXXZ
	DD	OFFSET FLAT: ?or_a@@YAXXZ
	DD	OFFSET FLAT: ?cp_b@@YAXXZ
	DD	OFFSET FLAT: ?cp_c@@YAXXZ
	DD	OFFSET FLAT: ?cp_d@@YAXXZ
	DD	OFFSET FLAT: ?cp_e@@YAXXZ
	DD	OFFSET FLAT: ?cp_ixh@@YAXXZ
	DD	OFFSET FLAT: ?cp_ixl@@YAXXZ
	DD	OFFSET FLAT: ?cp_ix@@YAXXZ
	DD	OFFSET FLAT: ?cp_a@@YAXXZ
	DD	OFFSET FLAT: ?retnz@@YAXXZ
	DD	OFFSET FLAT: ?pop_bc@@YAXXZ
	DD	OFFSET FLAT: ?jp_nzi16@@YAXXZ
	DD	OFFSET FLAT: ?jp_i16@@YAXXZ
	DD	OFFSET FLAT: ?call_nzi16@@YAXXZ
	DD	OFFSET FLAT: ?push_bc@@YAXXZ
	DD	OFFSET FLAT: ?add_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_00h@@YAXXZ
	DD	OFFSET FLAT: ?retz@@YAXXZ
	DD	OFFSET FLAT: ?ret@@YAXXZ
	DD	OFFSET FLAT: ?jp_zi16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_cb@@YAXXZ
	DD	OFFSET FLAT: ?call_zi16@@YAXXZ
	DD	OFFSET FLAT: ?call_i16@@YAXXZ
	DD	OFFSET FLAT: ?adc_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_08h@@YAXXZ
	DD	OFFSET FLAT: ?retnc@@YAXXZ
	DD	OFFSET FLAT: ?pop_de@@YAXXZ
	DD	OFFSET FLAT: ?jp_nci16@@YAXXZ
	DD	OFFSET FLAT: ?outai8@@YAXXZ
	DD	OFFSET FLAT: ?call_nci16@@YAXXZ
	DD	OFFSET FLAT: ?push_de@@YAXXZ
	DD	OFFSET FLAT: ?sub_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_10h@@YAXXZ
	DD	OFFSET FLAT: ?retc@@YAXXZ
	DD	OFFSET FLAT: ?exx@@YAXXZ
	DD	OFFSET FLAT: ?jp_ci16@@YAXXZ
	DD	OFFSET FLAT: ?inai8@@YAXXZ
	DD	OFFSET FLAT: ?call_ci16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_dd@@YAXXZ
	DD	OFFSET FLAT: ?sbc_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_18h@@YAXXZ
	DD	OFFSET FLAT: ?retpo@@YAXXZ
	DD	OFFSET FLAT: ?pop_ix@@YAXXZ
	DD	OFFSET FLAT: ?jp_poi16@@YAXXZ
	DD	OFFSET FLAT: ?ex_ixsp@@YAXXZ
	DD	OFFSET FLAT: ?call_poi16@@YAXXZ
	DD	OFFSET FLAT: ?push_ix@@YAXXZ
	DD	OFFSET FLAT: ?and_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_20h@@YAXXZ
	DD	OFFSET FLAT: ?retpe@@YAXXZ
	DD	OFFSET FLAT: ?ld_pcix@@YAXXZ
	DD	OFFSET FLAT: ?jp_pei16@@YAXXZ
	DD	OFFSET FLAT: ?ex_deix@@YAXXZ
	DD	OFFSET FLAT: ?call_pei16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_ed@@YAXXZ
	DD	OFFSET FLAT: ?xor_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_28h@@YAXXZ
	DD	OFFSET FLAT: ?retp@@YAXXZ
	DD	OFFSET FLAT: ?pop_af@@YAXXZ
	DD	OFFSET FLAT: ?jp_pi16@@YAXXZ
	DD	OFFSET FLAT: ?di@@YAXXZ
	DD	OFFSET FLAT: ?call_pi16@@YAXXZ
	DD	OFFSET FLAT: ?push_af@@YAXXZ
	DD	OFFSET FLAT: ?or_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_30h@@YAXXZ
	DD	OFFSET FLAT: ?retm@@YAXXZ
	DD	OFFSET FLAT: ?ld_spix@@YAXXZ
	DD	OFFSET FLAT: ?jp_mi16@@YAXXZ
	DD	OFFSET FLAT: ?ei@@YAXXZ
	DD	OFFSET FLAT: ?call_mi16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_fd@@YAXXZ
	DD	OFFSET FLAT: ?cp_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_38h@@YAXXZ
?jump_tab@@4QBQ6AXXZB	DD	OFFSET FLAT: ?nop@@YAXXZ
	DD	OFFSET FLAT: ?ld_bci16@@YAXXZ
	DD	OFFSET FLAT: ?ld_bca@@YAXXZ
	DD	OFFSET FLAT: ?inc_bc@@YAXXZ
	DD	OFFSET FLAT: ?inc_b@@YAXXZ
	DD	OFFSET FLAT: ?dec_b@@YAXXZ
	DD	OFFSET FLAT: ?ld_bi8@@YAXXZ
	DD	OFFSET FLAT: ?rlca@@YAXXZ
	DD	OFFSET FLAT: ?exafaf@@YAXXZ
	DD	OFFSET FLAT: ?add_hlbc@@YAXXZ
	DD	OFFSET FLAT: ?ld_abc@@YAXXZ
	DD	OFFSET FLAT: ?dec_bc@@YAXXZ
	DD	OFFSET FLAT: ?inc_c@@YAXXZ
	DD	OFFSET FLAT: ?dec_c@@YAXXZ
	DD	OFFSET FLAT: ?ld_ci8@@YAXXZ
	DD	OFFSET FLAT: ?rrca@@YAXXZ
	DD	OFFSET FLAT: ?djnz@@YAXXZ
	DD	OFFSET FLAT: ?ld_dei16@@YAXXZ
	DD	OFFSET FLAT: ?ld_dea@@YAXXZ
	DD	OFFSET FLAT: ?inc_de@@YAXXZ
	DD	OFFSET FLAT: ?inc_d@@YAXXZ
	DD	OFFSET FLAT: ?dec_d@@YAXXZ
	DD	OFFSET FLAT: ?ld_di8@@YAXXZ
	DD	OFFSET FLAT: ?rla@@YAXXZ
	DD	OFFSET FLAT: ?jr@@YAXXZ
	DD	OFFSET FLAT: ?add_hlde@@YAXXZ
	DD	OFFSET FLAT: ?ld_ade@@YAXXZ
	DD	OFFSET FLAT: ?dec_de@@YAXXZ
	DD	OFFSET FLAT: ?inc_e@@YAXXZ
	DD	OFFSET FLAT: ?dec_e@@YAXXZ
	DD	OFFSET FLAT: ?ld_ei8@@YAXXZ
	DD	OFFSET FLAT: ?rra@@YAXXZ
	DD	OFFSET FLAT: ?jr_nz@@YAXXZ
	DD	OFFSET FLAT: ?ld_hli16@@YAXXZ
	DD	OFFSET FLAT: ?ld_i16hl@@YAXXZ
	DD	OFFSET FLAT: ?inc_hl@@YAXXZ
	DD	OFFSET FLAT: ?inc_h@@YAXXZ
	DD	OFFSET FLAT: ?dec_h@@YAXXZ
	DD	OFFSET FLAT: ?ld_hi8@@YAXXZ
	DD	OFFSET FLAT: ?daa@@YAXXZ
	DD	OFFSET FLAT: ?jr_z@@YAXXZ
	DD	OFFSET FLAT: ?add_hlhl@@YAXXZ
	DD	OFFSET FLAT: ?ld_hlci16@@YAXXZ
	DD	OFFSET FLAT: ?dec_hl@@YAXXZ
	DD	OFFSET FLAT: ?inc_l@@YAXXZ
	DD	OFFSET FLAT: ?dec_l@@YAXXZ
	DD	OFFSET FLAT: ?ld_li8@@YAXXZ
	DD	OFFSET FLAT: ?cpl@@YAXXZ
	DD	OFFSET FLAT: ?jr_nc@@YAXXZ
	DD	OFFSET FLAT: ?ld_spi16@@YAXXZ
	DD	OFFSET FLAT: ?ld_i16a@@YAXXZ
	DD	OFFSET FLAT: ?inc_sp@@YAXXZ
	DD	OFFSET FLAT: ?inc_chl@@YAXXZ
	DD	OFFSET FLAT: ?dec_chl@@YAXXZ
	DD	OFFSET FLAT: ?ld_hli8@@YAXXZ
	DD	OFFSET FLAT: ?scf@@YAXXZ
	DD	OFFSET FLAT: ?jr_c@@YAXXZ
	DD	OFFSET FLAT: ?add_hlsp@@YAXXZ
	DD	OFFSET FLAT: ?ld_ai16@@YAXXZ
	DD	OFFSET FLAT: ?dec_sp@@YAXXZ
	DD	OFFSET FLAT: ?inc_a@@YAXXZ
	DD	OFFSET FLAT: ?dec_a@@YAXXZ
	DD	OFFSET FLAT: ?ld_ai8@@YAXXZ
	DD	OFFSET FLAT: ?ccf@@YAXXZ
	DD	OFFSET FLAT: ?ld_bb@@YAXXZ
	DD	OFFSET FLAT: ?ld_bc@@YAXXZ
	DD	OFFSET FLAT: ?ld_bd@@YAXXZ
	DD	OFFSET FLAT: ?ld_be@@YAXXZ
	DD	OFFSET FLAT: ?ld_bh@@YAXXZ
	DD	OFFSET FLAT: ?ld_bl@@YAXXZ
	DD	OFFSET FLAT: ?ld_bhl@@YAXXZ
	DD	OFFSET FLAT: ?ld_ba@@YAXXZ
	DD	OFFSET FLAT: ?ld_cb@@YAXXZ
	DD	OFFSET FLAT: ?ld_cc@@YAXXZ
	DD	OFFSET FLAT: ?ld_cd@@YAXXZ
	DD	OFFSET FLAT: ?ld_ce@@YAXXZ
	DD	OFFSET FLAT: ?ld_ch@@YAXXZ
	DD	OFFSET FLAT: ?ld_cl@@YAXXZ
	DD	OFFSET FLAT: ?ld_chl@@YAXXZ
	DD	OFFSET FLAT: ?ld_ca@@YAXXZ
	DD	OFFSET FLAT: ?ld_db@@YAXXZ
	DD	OFFSET FLAT: ?ld_dc@@YAXXZ
	DD	OFFSET FLAT: ?ld_dd@@YAXXZ
	DD	OFFSET FLAT: ?ld_de@@YAXXZ
	DD	OFFSET FLAT: ?ld_dh@@YAXXZ
	DD	OFFSET FLAT: ?ld_dl@@YAXXZ
	DD	OFFSET FLAT: ?ld_dhl@@YAXXZ
	DD	OFFSET FLAT: ?ld_da@@YAXXZ
	DD	OFFSET FLAT: ?ld_eb@@YAXXZ
	DD	OFFSET FLAT: ?ld_ec@@YAXXZ
	DD	OFFSET FLAT: ?ld_ed@@YAXXZ
	DD	OFFSET FLAT: ?ld_ee@@YAXXZ
	DD	OFFSET FLAT: ?ld_eh@@YAXXZ
	DD	OFFSET FLAT: ?ld_el@@YAXXZ
	DD	OFFSET FLAT: ?ld_ehl@@YAXXZ
	DD	OFFSET FLAT: ?ld_ea@@YAXXZ
	DD	OFFSET FLAT: ?ld_hb@@YAXXZ
	DD	OFFSET FLAT: ?ld_hc@@YAXXZ
	DD	OFFSET FLAT: ?ld_hd@@YAXXZ
	DD	OFFSET FLAT: ?ld_he@@YAXXZ
	DD	OFFSET FLAT: ?ld_hh@@YAXXZ
	DD	OFFSET FLAT: ?ld_hl@@YAXXZ
	DD	OFFSET FLAT: ?ld_hhl@@YAXXZ
	DD	OFFSET FLAT: ?ld_ha@@YAXXZ
	DD	OFFSET FLAT: ?ld_lb@@YAXXZ
	DD	OFFSET FLAT: ?ld_lc@@YAXXZ
	DD	OFFSET FLAT: ?ld_ld@@YAXXZ
	DD	OFFSET FLAT: ?ld_le@@YAXXZ
	DD	OFFSET FLAT: ?ld_lh@@YAXXZ
	DD	OFFSET FLAT: ?ld_ll@@YAXXZ
	DD	OFFSET FLAT: ?ld_lhl@@YAXXZ
	DD	OFFSET FLAT: ?ld_la@@YAXXZ
	DD	OFFSET FLAT: ?ld_hlb@@YAXXZ
	DD	OFFSET FLAT: ?ld_hlc@@YAXXZ
	DD	OFFSET FLAT: ?ld_hld@@YAXXZ
	DD	OFFSET FLAT: ?ld_hle@@YAXXZ
	DD	OFFSET FLAT: ?ld_hlh@@YAXXZ
	DD	OFFSET FLAT: ?ld_hll@@YAXXZ
	DD	OFFSET FLAT: ?halt@@YAXXZ
	DD	OFFSET FLAT: ?ld_hla@@YAXXZ
	DD	OFFSET FLAT: ?ld_ab@@YAXXZ
	DD	OFFSET FLAT: ?ld_ac@@YAXXZ
	DD	OFFSET FLAT: ?ld_ad@@YAXXZ
	DD	OFFSET FLAT: ?ld_ae@@YAXXZ
	DD	OFFSET FLAT: ?ld_ah@@YAXXZ
	DD	OFFSET FLAT: ?ld_al@@YAXXZ
	DD	OFFSET FLAT: ?ld_ahl@@YAXXZ
	DD	OFFSET FLAT: ?ld_aa@@YAXXZ
	DD	OFFSET FLAT: ?add_b@@YAXXZ
	DD	OFFSET FLAT: ?add_c@@YAXXZ
	DD	OFFSET FLAT: ?add_d@@YAXXZ
	DD	OFFSET FLAT: ?add_e@@YAXXZ
	DD	OFFSET FLAT: ?add_h@@YAXXZ
	DD	OFFSET FLAT: ?add_l@@YAXXZ
	DD	OFFSET FLAT: ?add_hl@@YAXXZ
	DD	OFFSET FLAT: ?add_a@@YAXXZ
	DD	OFFSET FLAT: ?adc_b@@YAXXZ
	DD	OFFSET FLAT: ?adc_c@@YAXXZ
	DD	OFFSET FLAT: ?adc_d@@YAXXZ
	DD	OFFSET FLAT: ?adc_e@@YAXXZ
	DD	OFFSET FLAT: ?adc_h@@YAXXZ
	DD	OFFSET FLAT: ?adc_l@@YAXXZ
	DD	OFFSET FLAT: ?adc_hl@@YAXXZ
	DD	OFFSET FLAT: ?adc_a@@YAXXZ
	DD	OFFSET FLAT: ?sub_b@@YAXXZ
	DD	OFFSET FLAT: ?sub_c@@YAXXZ
	DD	OFFSET FLAT: ?sub_d@@YAXXZ
	DD	OFFSET FLAT: ?sub_e@@YAXXZ
	DD	OFFSET FLAT: ?sub_h@@YAXXZ
	DD	OFFSET FLAT: ?sub_l@@YAXXZ
	DD	OFFSET FLAT: ?sub_hl@@YAXXZ
	DD	OFFSET FLAT: ?sub_a@@YAXXZ
	DD	OFFSET FLAT: ?sbc_b@@YAXXZ
	DD	OFFSET FLAT: ?sbc_c@@YAXXZ
	DD	OFFSET FLAT: ?sbc_d@@YAXXZ
	DD	OFFSET FLAT: ?sbc_e@@YAXXZ
	DD	OFFSET FLAT: ?sbc_h@@YAXXZ
	DD	OFFSET FLAT: ?sbc_l@@YAXXZ
	DD	OFFSET FLAT: ?sbc_hl@@YAXXZ
	DD	OFFSET FLAT: ?sbc_a@@YAXXZ
	DD	OFFSET FLAT: ?and_b@@YAXXZ
	DD	OFFSET FLAT: ?and_c@@YAXXZ
	DD	OFFSET FLAT: ?and_d@@YAXXZ
	DD	OFFSET FLAT: ?and_e@@YAXXZ
	DD	OFFSET FLAT: ?and_h@@YAXXZ
	DD	OFFSET FLAT: ?and_l@@YAXXZ
	DD	OFFSET FLAT: ?and_hl@@YAXXZ
	DD	OFFSET FLAT: ?and_a@@YAXXZ
	DD	OFFSET FLAT: ?xor_b@@YAXXZ
	DD	OFFSET FLAT: ?xor_c@@YAXXZ
	DD	OFFSET FLAT: ?xor_d@@YAXXZ
	DD	OFFSET FLAT: ?xor_e@@YAXXZ
	DD	OFFSET FLAT: ?xor_h@@YAXXZ
	DD	OFFSET FLAT: ?xor_l@@YAXXZ
	DD	OFFSET FLAT: ?xor_hl@@YAXXZ
	DD	OFFSET FLAT: ?xor_a@@YAXXZ
	DD	OFFSET FLAT: ?or_b@@YAXXZ
	DD	OFFSET FLAT: ?or_c@@YAXXZ
	DD	OFFSET FLAT: ?or_d@@YAXXZ
	DD	OFFSET FLAT: ?or_e@@YAXXZ
	DD	OFFSET FLAT: ?or_h@@YAXXZ
	DD	OFFSET FLAT: ?or_l@@YAXXZ
	DD	OFFSET FLAT: ?or_hl@@YAXXZ
	DD	OFFSET FLAT: ?or_a@@YAXXZ
	DD	OFFSET FLAT: ?cp_b@@YAXXZ
	DD	OFFSET FLAT: ?cp_c@@YAXXZ
	DD	OFFSET FLAT: ?cp_d@@YAXXZ
	DD	OFFSET FLAT: ?cp_e@@YAXXZ
	DD	OFFSET FLAT: ?cp_h@@YAXXZ
	DD	OFFSET FLAT: ?cp_l@@YAXXZ
	DD	OFFSET FLAT: ?cp_hl@@YAXXZ
	DD	OFFSET FLAT: ?cp_a@@YAXXZ
	DD	OFFSET FLAT: ?retnz@@YAXXZ
	DD	OFFSET FLAT: ?pop_bc@@YAXXZ
	DD	OFFSET FLAT: ?jp_nzi16@@YAXXZ
	DD	OFFSET FLAT: ?jp_i16@@YAXXZ
	DD	OFFSET FLAT: ?call_nzi16@@YAXXZ
	DD	OFFSET FLAT: ?push_bc@@YAXXZ
	DD	OFFSET FLAT: ?add_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_00h@@YAXXZ
	DD	OFFSET FLAT: ?retz@@YAXXZ
	DD	OFFSET FLAT: ?ret@@YAXXZ
	DD	OFFSET FLAT: ?jp_zi16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_cb@@YAXXZ
	DD	OFFSET FLAT: ?call_zi16@@YAXXZ
	DD	OFFSET FLAT: ?call_i16@@YAXXZ
	DD	OFFSET FLAT: ?adc_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_08h@@YAXXZ
	DD	OFFSET FLAT: ?retnc@@YAXXZ
	DD	OFFSET FLAT: ?pop_de@@YAXXZ
	DD	OFFSET FLAT: ?jp_nci16@@YAXXZ
	DD	OFFSET FLAT: ?outai8@@YAXXZ
	DD	OFFSET FLAT: ?call_nci16@@YAXXZ
	DD	OFFSET FLAT: ?push_de@@YAXXZ
	DD	OFFSET FLAT: ?sub_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_10h@@YAXXZ
	DD	OFFSET FLAT: ?retc@@YAXXZ
	DD	OFFSET FLAT: ?exx@@YAXXZ
	DD	OFFSET FLAT: ?jp_ci16@@YAXXZ
	DD	OFFSET FLAT: ?inai8@@YAXXZ
	DD	OFFSET FLAT: ?call_ci16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_dd@@YAXXZ
	DD	OFFSET FLAT: ?sbc_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_18h@@YAXXZ
	DD	OFFSET FLAT: ?retpo@@YAXXZ
	DD	OFFSET FLAT: ?pop_hl@@YAXXZ
	DD	OFFSET FLAT: ?jp_poi16@@YAXXZ
	DD	OFFSET FLAT: ?exhlsp@@YAXXZ
	DD	OFFSET FLAT: ?call_poi16@@YAXXZ
	DD	OFFSET FLAT: ?push_hl@@YAXXZ
	DD	OFFSET FLAT: ?and_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_20h@@YAXXZ
	DD	OFFSET FLAT: ?retpe@@YAXXZ
	DD	OFFSET FLAT: ?ld_pchl@@YAXXZ
	DD	OFFSET FLAT: ?jp_pei16@@YAXXZ
	DD	OFFSET FLAT: ?exdehl@@YAXXZ
	DD	OFFSET FLAT: ?call_pei16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_ed@@YAXXZ
	DD	OFFSET FLAT: ?xor_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_28h@@YAXXZ
	DD	OFFSET FLAT: ?retp@@YAXXZ
	DD	OFFSET FLAT: ?pop_af@@YAXXZ
	DD	OFFSET FLAT: ?jp_pi16@@YAXXZ
	DD	OFFSET FLAT: ?di@@YAXXZ
	DD	OFFSET FLAT: ?call_pi16@@YAXXZ
	DD	OFFSET FLAT: ?push_af@@YAXXZ
	DD	OFFSET FLAT: ?or_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_30h@@YAXXZ
	DD	OFFSET FLAT: ?retm@@YAXXZ
	DD	OFFSET FLAT: ?ld_sphl@@YAXXZ
	DD	OFFSET FLAT: ?jp_mi16@@YAXXZ
	DD	OFFSET FLAT: ?ei@@YAXXZ
	DD	OFFSET FLAT: ?call_mi16@@YAXXZ
	DD	OFFSET FLAT: ?pfx_fd@@YAXXZ
	DD	OFFSET FLAT: ?cp_i8@@YAXXZ
	DD	OFFSET FLAT: ?rst_38h@@YAXXZ
?Iparity@@4QBEB	DB	0
	DB	0
	DB	1
	DB	0
	DB	0
	DB	1
	DB	0
	DB	1
	DB	1
	DB	0
	DB	1
	DB	1
	DB	0
	DB	1
	DB	1
	DB	0
?Dparity@@4QBEB	DB	0
	DB	1
	DB	0
	DB	0
	DB	1
	DB	0
	DB	0
	DB	1
	DB	0
	DB	0
	DB	1
	DB	0
	DB	0
	DB	1
	DB	0
	DB	1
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
;	COMDAT ??_C@_09A@?4?2emu?4cpp?$AA@
;??_C@_09A@?4?2emu?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@?4?2emu?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?4?2emu?4cpp?$AA@
??_C@_09A@?4?2emu?4cpp?$AA@	DB	46
	DB	92
	DB	101
	DB	109
	DB	117
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_09A@?4?2emu?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@
;??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@
??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@	DB	105
	DB	62
	DB	61
	DB	48
	DB	38
	DB	38
	DB	105
	DB	60
	DB	56
	DB	0
;??_C@_09A@i?$DO?$DN0?$CG?$CGi?$DM8?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	?machine@@3PAVMACHINE@@A:BYTE
_DATA	ENDS
EXTRN	?out@MACHINE@@QAEXGE@Z:PROC
EXTRN	?in@MACHINE@@QAEEGPAE@Z:PROC
EXTRN	?peeka@MACHINE@@QAEPAEG@Z:PROC
EXTRN	?peekc@MACHINE@@QAEEG@Z:PROC
EXTRN	?peek@MACHINE@@QAEEG@Z:PROC
EXTRN	?poke@MACHINE@@QAEXGE@Z:PROC
; mark_proc_addr_taken ?pfx_fd@@YAXXZ;
; mark_proc_addr_taken ?pfx_dd@@YAXXZ;
; mark_proc_addr_taken ?ld_spix@@YAXXZ;
; mark_proc_addr_taken ?ex_deix@@YAXXZ;
; mark_proc_addr_taken ?ld_pcix@@YAXXZ;
; mark_proc_addr_taken ?push_ix@@YAXXZ;
; mark_proc_addr_taken ?ex_ixsp@@YAXXZ;
; mark_proc_addr_taken ?pop_ix@@YAXXZ;
; mark_proc_addr_taken ?cp_ixh@@YAXXZ;
; mark_proc_addr_taken ?cp_ixl@@YAXXZ;
; mark_proc_addr_taken ?cp_ix@@YAXXZ;
; mark_proc_addr_taken ?or_ixh@@YAXXZ;
; mark_proc_addr_taken ?or_ixl@@YAXXZ;
; mark_proc_addr_taken ?or_ix@@YAXXZ;
; mark_proc_addr_taken ?xor_ixh@@YAXXZ;
; mark_proc_addr_taken ?xor_ixl@@YAXXZ;
; mark_proc_addr_taken ?xor_ix@@YAXXZ;
; mark_proc_addr_taken ?and_ixh@@YAXXZ;
; mark_proc_addr_taken ?and_ixl@@YAXXZ;
; mark_proc_addr_taken ?and_ix@@YAXXZ;
; mark_proc_addr_taken ?sbc_ixh@@YAXXZ;
; mark_proc_addr_taken ?sbc_ixl@@YAXXZ;
; mark_proc_addr_taken ?sbc_ix@@YAXXZ;
; mark_proc_addr_taken ?sub_ixh@@YAXXZ;
; mark_proc_addr_taken ?sub_ixl@@YAXXZ;
; mark_proc_addr_taken ?sub_ix@@YAXXZ;
; mark_proc_addr_taken ?adc_ixh@@YAXXZ;
; mark_proc_addr_taken ?adc_ixl@@YAXXZ;
; mark_proc_addr_taken ?adc_ix@@YAXXZ;
; mark_proc_addr_taken ?add_ixh@@YAXXZ;
; mark_proc_addr_taken ?add_ixl@@YAXXZ;
; mark_proc_addr_taken ?add_ix@@YAXXZ;
; mark_proc_addr_taken ?ld_aix@@YAXXZ;
; mark_proc_addr_taken ?ld_aixl@@YAXXZ;
; mark_proc_addr_taken ?ld_aixh@@YAXXZ;
; mark_proc_addr_taken ?ld_ixa@@YAXXZ;
; mark_proc_addr_taken ?ld_ixl@@YAXXZ;
; mark_proc_addr_taken ?ld_ixh@@YAXXZ;
; mark_proc_addr_taken ?ld_ixe@@YAXXZ;
; mark_proc_addr_taken ?ld_ixd@@YAXXZ;
; mark_proc_addr_taken ?ld_ixc@@YAXXZ;
; mark_proc_addr_taken ?ld_ixb@@YAXXZ;
; mark_proc_addr_taken ?ld_ixla@@YAXXZ;
; mark_proc_addr_taken ?ld_lix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixlixl@@YAXXZ;
; mark_proc_addr_taken ?ld_ixlixh@@YAXXZ;
; mark_proc_addr_taken ?ld_ixle@@YAXXZ;
; mark_proc_addr_taken ?ld_ixld@@YAXXZ;
; mark_proc_addr_taken ?ld_ixlc@@YAXXZ;
; mark_proc_addr_taken ?ld_ixlb@@YAXXZ;
; mark_proc_addr_taken ?ld_ixha@@YAXXZ;
; mark_proc_addr_taken ?ld_hix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhixl@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhixh@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhe@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhd@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhc@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhb@@YAXXZ;
; mark_proc_addr_taken ?ld_eix@@YAXXZ;
; mark_proc_addr_taken ?ld_eixl@@YAXXZ;
; mark_proc_addr_taken ?ld_eixh@@YAXXZ;
; mark_proc_addr_taken ?ld_dix@@YAXXZ;
; mark_proc_addr_taken ?ld_dixl@@YAXXZ;
; mark_proc_addr_taken ?ld_dixh@@YAXXZ;
; mark_proc_addr_taken ?ld_cix@@YAXXZ;
; mark_proc_addr_taken ?ld_cixl@@YAXXZ;
; mark_proc_addr_taken ?ld_cixh@@YAXXZ;
; mark_proc_addr_taken ?ld_bix@@YAXXZ;
; mark_proc_addr_taken ?ld_bixl@@YAXXZ;
; mark_proc_addr_taken ?ld_bixh@@YAXXZ;
; mark_proc_addr_taken ?add_ixsp@@YAXXZ;
; mark_proc_addr_taken ?ld_ixi8@@YAXXZ;
; mark_proc_addr_taken ?dec_cix@@YAXXZ;
; mark_proc_addr_taken ?inc_cix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixli8@@YAXXZ;
; mark_proc_addr_taken ?dec_ixl@@YAXXZ;
; mark_proc_addr_taken ?inc_ixl@@YAXXZ;
; mark_proc_addr_taken ?dec_ix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixci16@@YAXXZ;
; mark_proc_addr_taken ?add_ixix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixhi8@@YAXXZ;
; mark_proc_addr_taken ?dec_ixh@@YAXXZ;
; mark_proc_addr_taken ?inc_ixh@@YAXXZ;
; mark_proc_addr_taken ?inc_ix@@YAXXZ;
; mark_proc_addr_taken ?ld_i16ix@@YAXXZ;
; mark_proc_addr_taken ?ld_ixi16@@YAXXZ;
; mark_proc_addr_taken ?add_ixde@@YAXXZ;
; mark_proc_addr_taken ?add_ixbc@@YAXXZ;
; mark_proc_addr_taken ?rst_38h@@YAXXZ;
; mark_proc_addr_taken ?cp_i8@@YAXXZ;
; mark_proc_addr_taken ?call_mi16@@YAXXZ;
; mark_proc_addr_taken ?ei@@YAXXZ;
; mark_proc_addr_taken ?jp_mi16@@YAXXZ;
; mark_proc_addr_taken ?ld_sphl@@YAXXZ;
; mark_proc_addr_taken ?retm@@YAXXZ;
; mark_proc_addr_taken ?rst_30h@@YAXXZ;
; mark_proc_addr_taken ?or_i8@@YAXXZ;
; mark_proc_addr_taken ?push_af@@YAXXZ;
; mark_proc_addr_taken ?call_pi16@@YAXXZ;
; mark_proc_addr_taken ?di@@YAXXZ;
; mark_proc_addr_taken ?jp_pi16@@YAXXZ;
; mark_proc_addr_taken ?pop_af@@YAXXZ;
; mark_proc_addr_taken ?retp@@YAXXZ;
; mark_proc_addr_taken ?rst_28h@@YAXXZ;
; mark_proc_addr_taken ?xor_i8@@YAXXZ;
; mark_proc_addr_taken ?pfx_ed@@YAXXZ;
; mark_proc_addr_taken ?call_pei16@@YAXXZ;
; mark_proc_addr_taken ?exdehl@@YAXXZ;
; mark_proc_addr_taken ?jp_pei16@@YAXXZ;
; mark_proc_addr_taken ?ld_pchl@@YAXXZ;
; mark_proc_addr_taken ?retpe@@YAXXZ;
; mark_proc_addr_taken ?rst_20h@@YAXXZ;
; mark_proc_addr_taken ?and_i8@@YAXXZ;
; mark_proc_addr_taken ?push_hl@@YAXXZ;
; mark_proc_addr_taken ?call_poi16@@YAXXZ;
; mark_proc_addr_taken ?exhlsp@@YAXXZ;
; mark_proc_addr_taken ?jp_poi16@@YAXXZ;
; mark_proc_addr_taken ?pop_hl@@YAXXZ;
; mark_proc_addr_taken ?retpo@@YAXXZ;
; mark_proc_addr_taken ?rst_18h@@YAXXZ;
; mark_proc_addr_taken ?sbc_i8@@YAXXZ;
; mark_proc_addr_taken ?call_ci16@@YAXXZ;
; mark_proc_addr_taken ?inai8@@YAXXZ;
; mark_proc_addr_taken ?jp_ci16@@YAXXZ;
; mark_proc_addr_taken ?exx@@YAXXZ;
; mark_proc_addr_taken ?retc@@YAXXZ;
; mark_proc_addr_taken ?rst_10h@@YAXXZ;
; mark_proc_addr_taken ?sub_i8@@YAXXZ;
; mark_proc_addr_taken ?push_de@@YAXXZ;
; mark_proc_addr_taken ?call_nci16@@YAXXZ;
; mark_proc_addr_taken ?outai8@@YAXXZ;
; mark_proc_addr_taken ?jp_nci16@@YAXXZ;
; mark_proc_addr_taken ?pop_de@@YAXXZ;
; mark_proc_addr_taken ?retnc@@YAXXZ;
; mark_proc_addr_taken ?rst_08h@@YAXXZ;
; mark_proc_addr_taken ?adc_i8@@YAXXZ;
; mark_proc_addr_taken ?call_i16@@YAXXZ;
; mark_proc_addr_taken ?call_zi16@@YAXXZ;
; mark_proc_addr_taken ?pfx_cb@@YAXXZ;
; mark_proc_addr_taken ?jp_zi16@@YAXXZ;
; mark_proc_addr_taken ?ret@@YAXXZ;
; mark_proc_addr_taken ?retz@@YAXXZ;
; mark_proc_addr_taken ?rst_00h@@YAXXZ;
; mark_proc_addr_taken ?add_i8@@YAXXZ;
; mark_proc_addr_taken ?push_bc@@YAXXZ;
; mark_proc_addr_taken ?call_nzi16@@YAXXZ;
; mark_proc_addr_taken ?jp_i16@@YAXXZ;
; mark_proc_addr_taken ?jp_nzi16@@YAXXZ;
; mark_proc_addr_taken ?pop_bc@@YAXXZ;
; mark_proc_addr_taken ?retnz@@YAXXZ;
; mark_proc_addr_taken ?cp_a@@YAXXZ;
; mark_proc_addr_taken ?cp_hl@@YAXXZ;
; mark_proc_addr_taken ?cp_l@@YAXXZ;
; mark_proc_addr_taken ?cp_h@@YAXXZ;
; mark_proc_addr_taken ?cp_e@@YAXXZ;
; mark_proc_addr_taken ?cp_d@@YAXXZ;
; mark_proc_addr_taken ?cp_c@@YAXXZ;
; mark_proc_addr_taken ?cp_b@@YAXXZ;
; mark_proc_addr_taken ?or_a@@YAXXZ;
; mark_proc_addr_taken ?or_hl@@YAXXZ;
; mark_proc_addr_taken ?or_l@@YAXXZ;
; mark_proc_addr_taken ?or_h@@YAXXZ;
; mark_proc_addr_taken ?or_e@@YAXXZ;
; mark_proc_addr_taken ?or_d@@YAXXZ;
; mark_proc_addr_taken ?or_c@@YAXXZ;
; mark_proc_addr_taken ?or_b@@YAXXZ;
; mark_proc_addr_taken ?xor_a@@YAXXZ;
; mark_proc_addr_taken ?xor_hl@@YAXXZ;
; mark_proc_addr_taken ?xor_l@@YAXXZ;
; mark_proc_addr_taken ?xor_h@@YAXXZ;
; mark_proc_addr_taken ?xor_e@@YAXXZ;
; mark_proc_addr_taken ?xor_d@@YAXXZ;
; mark_proc_addr_taken ?xor_c@@YAXXZ;
; mark_proc_addr_taken ?xor_b@@YAXXZ;
; mark_proc_addr_taken ?and_a@@YAXXZ;
; mark_proc_addr_taken ?and_hl@@YAXXZ;
; mark_proc_addr_taken ?and_l@@YAXXZ;
; mark_proc_addr_taken ?and_h@@YAXXZ;
; mark_proc_addr_taken ?and_e@@YAXXZ;
; mark_proc_addr_taken ?and_d@@YAXXZ;
; mark_proc_addr_taken ?and_c@@YAXXZ;
; mark_proc_addr_taken ?and_b@@YAXXZ;
; mark_proc_addr_taken ?sbc_a@@YAXXZ;
; mark_proc_addr_taken ?sbc_hl@@YAXXZ;
; mark_proc_addr_taken ?sbc_l@@YAXXZ;
; mark_proc_addr_taken ?sbc_h@@YAXXZ;
; mark_proc_addr_taken ?sbc_e@@YAXXZ;
; mark_proc_addr_taken ?sbc_d@@YAXXZ;
; mark_proc_addr_taken ?sbc_c@@YAXXZ;
; mark_proc_addr_taken ?sbc_b@@YAXXZ;
; mark_proc_addr_taken ?sub_a@@YAXXZ;
; mark_proc_addr_taken ?sub_hl@@YAXXZ;
; mark_proc_addr_taken ?sub_l@@YAXXZ;
; mark_proc_addr_taken ?sub_h@@YAXXZ;
; mark_proc_addr_taken ?sub_e@@YAXXZ;
; mark_proc_addr_taken ?sub_d@@YAXXZ;
; mark_proc_addr_taken ?sub_c@@YAXXZ;
; mark_proc_addr_taken ?sub_b@@YAXXZ;
; mark_proc_addr_taken ?adc_a@@YAXXZ;
; mark_proc_addr_taken ?adc_hl@@YAXXZ;
; mark_proc_addr_taken ?adc_l@@YAXXZ;
; mark_proc_addr_taken ?adc_h@@YAXXZ;
; mark_proc_addr_taken ?adc_e@@YAXXZ;
; mark_proc_addr_taken ?adc_d@@YAXXZ;
; mark_proc_addr_taken ?adc_c@@YAXXZ;
; mark_proc_addr_taken ?adc_b@@YAXXZ;
; mark_proc_addr_taken ?add_a@@YAXXZ;
; mark_proc_addr_taken ?add_hl@@YAXXZ;
; mark_proc_addr_taken ?add_l@@YAXXZ;
; mark_proc_addr_taken ?add_h@@YAXXZ;
; mark_proc_addr_taken ?add_e@@YAXXZ;
; mark_proc_addr_taken ?add_d@@YAXXZ;
; mark_proc_addr_taken ?add_c@@YAXXZ;
; mark_proc_addr_taken ?add_b@@YAXXZ;
; mark_proc_addr_taken ?ld_aa@@YAXXZ;
; mark_proc_addr_taken ?ld_ahl@@YAXXZ;
; mark_proc_addr_taken ?ld_al@@YAXXZ;
; mark_proc_addr_taken ?ld_ah@@YAXXZ;
; mark_proc_addr_taken ?ld_ae@@YAXXZ;
; mark_proc_addr_taken ?ld_ad@@YAXXZ;
; mark_proc_addr_taken ?ld_ac@@YAXXZ;
; mark_proc_addr_taken ?ld_ab@@YAXXZ;
; mark_proc_addr_taken ?ld_hla@@YAXXZ;
; mark_proc_addr_taken ?halt@@YAXXZ;
; mark_proc_addr_taken ?ld_hll@@YAXXZ;
; mark_proc_addr_taken ?ld_hlh@@YAXXZ;
; mark_proc_addr_taken ?ld_hle@@YAXXZ;
; mark_proc_addr_taken ?ld_hld@@YAXXZ;
; mark_proc_addr_taken ?ld_hlc@@YAXXZ;
; mark_proc_addr_taken ?ld_hlb@@YAXXZ;
; mark_proc_addr_taken ?ld_la@@YAXXZ;
; mark_proc_addr_taken ?ld_lhl@@YAXXZ;
; mark_proc_addr_taken ?ld_ll@@YAXXZ;
; mark_proc_addr_taken ?ld_lh@@YAXXZ;
; mark_proc_addr_taken ?ld_le@@YAXXZ;
; mark_proc_addr_taken ?ld_ld@@YAXXZ;
; mark_proc_addr_taken ?ld_lc@@YAXXZ;
; mark_proc_addr_taken ?ld_lb@@YAXXZ;
; mark_proc_addr_taken ?ld_ha@@YAXXZ;
; mark_proc_addr_taken ?ld_hhl@@YAXXZ;
; mark_proc_addr_taken ?ld_hl@@YAXXZ;
; mark_proc_addr_taken ?ld_hh@@YAXXZ;
; mark_proc_addr_taken ?ld_he@@YAXXZ;
; mark_proc_addr_taken ?ld_hd@@YAXXZ;
; mark_proc_addr_taken ?ld_hc@@YAXXZ;
; mark_proc_addr_taken ?ld_hb@@YAXXZ;
; mark_proc_addr_taken ?ld_ea@@YAXXZ;
; mark_proc_addr_taken ?ld_ehl@@YAXXZ;
; mark_proc_addr_taken ?ld_el@@YAXXZ;
; mark_proc_addr_taken ?ld_eh@@YAXXZ;
; mark_proc_addr_taken ?ld_ee@@YAXXZ;
; mark_proc_addr_taken ?ld_ed@@YAXXZ;
; mark_proc_addr_taken ?ld_ec@@YAXXZ;
; mark_proc_addr_taken ?ld_eb@@YAXXZ;
; mark_proc_addr_taken ?ld_da@@YAXXZ;
; mark_proc_addr_taken ?ld_dhl@@YAXXZ;
; mark_proc_addr_taken ?ld_dl@@YAXXZ;
; mark_proc_addr_taken ?ld_dh@@YAXXZ;
; mark_proc_addr_taken ?ld_de@@YAXXZ;
; mark_proc_addr_taken ?ld_dd@@YAXXZ;
; mark_proc_addr_taken ?ld_dc@@YAXXZ;
; mark_proc_addr_taken ?ld_db@@YAXXZ;
; mark_proc_addr_taken ?ld_ca@@YAXXZ;
; mark_proc_addr_taken ?ld_chl@@YAXXZ;
; mark_proc_addr_taken ?ld_cl@@YAXXZ;
; mark_proc_addr_taken ?ld_ch@@YAXXZ;
; mark_proc_addr_taken ?ld_ce@@YAXXZ;
; mark_proc_addr_taken ?ld_cd@@YAXXZ;
; mark_proc_addr_taken ?ld_cc@@YAXXZ;
; mark_proc_addr_taken ?ld_cb@@YAXXZ;
; mark_proc_addr_taken ?ld_ba@@YAXXZ;
; mark_proc_addr_taken ?ld_bhl@@YAXXZ;
; mark_proc_addr_taken ?ld_bl@@YAXXZ;
; mark_proc_addr_taken ?ld_bh@@YAXXZ;
; mark_proc_addr_taken ?ld_be@@YAXXZ;
; mark_proc_addr_taken ?ld_bd@@YAXXZ;
; mark_proc_addr_taken ?ld_bc@@YAXXZ;
; mark_proc_addr_taken ?ld_bb@@YAXXZ;
; mark_proc_addr_taken ?ccf@@YAXXZ;
; mark_proc_addr_taken ?ld_ai8@@YAXXZ;
; mark_proc_addr_taken ?dec_a@@YAXXZ;
; mark_proc_addr_taken ?inc_a@@YAXXZ;
; mark_proc_addr_taken ?dec_sp@@YAXXZ;
; mark_proc_addr_taken ?ld_ai16@@YAXXZ;
; mark_proc_addr_taken ?add_hlsp@@YAXXZ;
; mark_proc_addr_taken ?jr_c@@YAXXZ;
; mark_proc_addr_taken ?scf@@YAXXZ;
; mark_proc_addr_taken ?ld_hli8@@YAXXZ;
; mark_proc_addr_taken ?dec_chl@@YAXXZ;
; mark_proc_addr_taken ?inc_chl@@YAXXZ;
; mark_proc_addr_taken ?inc_sp@@YAXXZ;
; mark_proc_addr_taken ?ld_i16a@@YAXXZ;
; mark_proc_addr_taken ?ld_spi16@@YAXXZ;
; mark_proc_addr_taken ?jr_nc@@YAXXZ;
; mark_proc_addr_taken ?cpl@@YAXXZ;
; mark_proc_addr_taken ?ld_li8@@YAXXZ;
; mark_proc_addr_taken ?dec_l@@YAXXZ;
; mark_proc_addr_taken ?inc_l@@YAXXZ;
; mark_proc_addr_taken ?dec_hl@@YAXXZ;
; mark_proc_addr_taken ?ld_hlci16@@YAXXZ;
; mark_proc_addr_taken ?add_hlhl@@YAXXZ;
; mark_proc_addr_taken ?jr_z@@YAXXZ;
; mark_proc_addr_taken ?daa@@YAXXZ;
; mark_proc_addr_taken ?ld_hi8@@YAXXZ;
; mark_proc_addr_taken ?dec_h@@YAXXZ;
; mark_proc_addr_taken ?inc_h@@YAXXZ;
; mark_proc_addr_taken ?inc_hl@@YAXXZ;
; mark_proc_addr_taken ?ld_i16hl@@YAXXZ;
; mark_proc_addr_taken ?ld_hli16@@YAXXZ;
; mark_proc_addr_taken ?jr_nz@@YAXXZ;
; mark_proc_addr_taken ?rra@@YAXXZ;
; mark_proc_addr_taken ?ld_ei8@@YAXXZ;
; mark_proc_addr_taken ?dec_e@@YAXXZ;
; mark_proc_addr_taken ?inc_e@@YAXXZ;
; mark_proc_addr_taken ?dec_de@@YAXXZ;
; mark_proc_addr_taken ?ld_ade@@YAXXZ;
; mark_proc_addr_taken ?add_hlde@@YAXXZ;
; mark_proc_addr_taken ?jr@@YAXXZ;
; mark_proc_addr_taken ?rla@@YAXXZ;
; mark_proc_addr_taken ?ld_di8@@YAXXZ;
; mark_proc_addr_taken ?dec_d@@YAXXZ;
; mark_proc_addr_taken ?inc_d@@YAXXZ;
; mark_proc_addr_taken ?inc_de@@YAXXZ;
; mark_proc_addr_taken ?ld_dea@@YAXXZ;
; mark_proc_addr_taken ?ld_dei16@@YAXXZ;
; mark_proc_addr_taken ?djnz@@YAXXZ;
; mark_proc_addr_taken ?rrca@@YAXXZ;
; mark_proc_addr_taken ?ld_ci8@@YAXXZ;
; mark_proc_addr_taken ?dec_c@@YAXXZ;
; mark_proc_addr_taken ?inc_c@@YAXXZ;
; mark_proc_addr_taken ?dec_bc@@YAXXZ;
; mark_proc_addr_taken ?ld_abc@@YAXXZ;
; mark_proc_addr_taken ?add_hlbc@@YAXXZ;
; mark_proc_addr_taken ?exafaf@@YAXXZ;
; mark_proc_addr_taken ?rlca@@YAXXZ;
; mark_proc_addr_taken ?ld_bi8@@YAXXZ;
; mark_proc_addr_taken ?dec_b@@YAXXZ;
; mark_proc_addr_taken ?inc_b@@YAXXZ;
; mark_proc_addr_taken ?inc_bc@@YAXXZ;
; mark_proc_addr_taken ?ld_bca@@YAXXZ;
; mark_proc_addr_taken ?ld_bci16@@YAXXZ;
; mark_proc_addr_taken ?nop@@YAXXZ;
EXTRN	?do_stats@@YAXHE@Z:PROC
EXTRN	__assert:PROC
	END
