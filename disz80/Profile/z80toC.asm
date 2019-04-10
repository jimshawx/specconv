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
;	COMDAT ?id_line@@YAHPADH@Z
; -- Begin  ?id_line@@YAHPADH@Z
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
	PUBLIC ?id_line@@YAHPADH@Z

?id_line@@YAHPADH@Z	PROC NEAR
; parameter 1(p): 12 + esp
; parameter 2(len): 16 + esp
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        push      ebp                                           ;226.1
        push      ebx                                           ;226.1
$LN2:
        mov       ebp, DWORD PTR [esp+12]                       ;225.5
        mov       eax, DWORD PTR [esp+16]                       ;225.5
$LN3:

;;; 	char *q;
;;; 	if (len == 0)

        test      eax, eax                                      ;228.2
        je        $B1$25        ; Prob 28%                      ;228.2
                                ; LOE ebp esi edi
$B1$2:                          ; Preds $B1$1
$LN4:

;;; 		return TYP_DONE;
;;; 
;;; 	if (q=strchr(p, ':'))

        push      58                                            ;231.18
        push      ebp                                           ;231.18
$LN5:
        call      _strchr                                       ;231.8
                                ; LOE eax ebp esi edi
$B1$34:                         ; Preds $B1$2
        add       esp, 8                                        ;231.8
        mov       ebx, eax                                      ;231.8
$LN6:
        test      ebx, ebx                                      ;231.2
        je        $B1$13        ; Prob 12%                      ;231.2
                                ; LOE ebx ebp esi edi
$B1$3:                          ; Preds $B1$34
$LN7:

;;; 	{
;;; 		if (!strncmp(p, "locret_", 7))

        push      7                                             ;233.30
        push      OFFSET FLAT: ??_C@_07A@locret_?$AA@           ;233.30
        push      ebp                                           ;233.30
$LN8:
        call      _strncmp                                      ;233.8
                                ; LOE eax ebx ebp esi edi
$B1$35:                         ; Preds $B1$3
        add       esp, 12                                       ;233.8
$LN9:
        test      eax, eax                                      ;233.3
        je        $B1$11        ; Prob 28%                      ;233.3
                                ; LOE ebx ebp esi edi
$B1$4:                          ; Preds $B1$35
$LN10:

;;; 			return TYP_LABEL;
;;; 		if (!strncmp(p, "sub_", 4))

        push      4                                             ;235.27
        push      OFFSET FLAT: ??_C@_04A@sub_?$AA@              ;235.27
        push      ebp                                           ;235.27
$LN11:
        call      _strncmp                                      ;235.8
                                ; LOE eax ebx ebp esi edi
$B1$36:                         ; Preds $B1$4
        add       esp, 12                                       ;235.8
$LN12:
        test      eax, eax                                      ;235.3
        je        $B1$7         ; Prob 28%                      ;235.3
                                ; LOE ebx ebp esi edi
$B1$5:                          ; Preds $B1$36
$LN13:

;;; 			return TYP_SUB;
;;; 		if (!strncmp(p, "loc_", 4))

        push      4                                             ;237.27
        push      OFFSET FLAT: ??_C@_04A@loc_?$AA@              ;237.27
        push      ebp                                           ;237.27
$LN14:
        call      _strncmp                                      ;237.8
                                ; LOE eax ebx esi edi
$B1$37:                         ; Preds $B1$5
        add       esp, 12                                       ;237.8
$LN15:
        test      eax, eax                                      ;237.3
        je        $B1$11        ; Prob 28%                      ;237.3
                                ; LOE ebx esi edi
$B1$6:                          ; Preds $B1$37
$LN16:

;;; 			return TYP_LABEL;
;;; 
;;; 		if (q[1]=='\0')

        movsx     eax, BYTE PTR [ebx+1]                         ;240.7
$LN17:
        test      eax, eax                                      ;240.3
        jne       $B1$8         ; Prob 50%                      ;240.3
                                ; LOE esi edi
$B1$7:                          ; Preds $B1$36 $B1$6
$LN18:

;;; 			return TYP_SUB;//user defined lable

        mov       eax, 1                                        ;241.11
        pop       ebx                                           ;241.11
        pop       ebp                                           ;241.11
        ret                                                     ;241.11
                                ; LOE
$B1$8:                          ; Preds $B1$6
$LN19:

;;; 
;;; 		label_line = 1;

        mov       DWORD PTR ?label_line@@3HA, 1                 ;243.3
$LN20:

;;; 		return TYP_DATA;

        mov       eax, 7                                        ;244.10
        pop       ebx                                           ;244.10
        pop       ebp                                           ;244.10
        ret                                                     ;244.10
                                ; LOE
$B1$11:                         ; Preds $B1$37 $B1$35
$LN21:
        mov       eax, 5                                        ;234.11
        pop       ebx                                           ;234.11
        pop       ebp                                           ;234.11
        ret                                                     ;234.11
                                ; LOE
$B1$13:                         ; Preds $B1$34                  ; Infreq
$LN22:

;;; 	}
;;; 
;;; 	while (isspace(*p)) p++;

        movsx     eax, BYTE PTR [ebp]                           ;247.18
        push      eax                                           ;247.18
$LN23:
        call      _isspace                                      ;247.9
                                ; LOE eax ebp esi edi
$B1$38:                         ; Preds $B1$13                  ; Infreq
        pop       ecx                                           ;247.9
                                ; LOE eax ebp esi edi
$B1$14:                         ; Preds $B1$38                  ; Infreq
$LN24:
        test      eax, eax                                      ;247.2
        je        $B1$19        ; Prob 2%                       ;247.2
        
                                ; LOE ebp esi edi
$B1$16:                         ; Preds $B1$14 $B1$17           ; Infreq
$LN25:
        add       ebp, 1                                        ;247.22
$LN26:
        movsx     eax, BYTE PTR [ebp]                           ;247.18
        push      eax                                           ;247.18
$LN27:
        call      _isspace                                      ;247.9
                                ; LOE eax ebp esi edi
$B1$39:                         ; Preds $B1$16                  ; Infreq
        pop       ecx                                           ;247.9
                                ; LOE eax ebp esi edi
$B1$17:                         ; Preds $B1$39                  ; Infreq
$LN28:
        test      eax, eax                                      ;247.2
        jne       $B1$16        ; Prob 90%                      ;247.2
                                ; LOE ebp esi edi
$B1$19:                         ; Preds $B1$17 $B1$14           ; Infreq
$LN29:

;;; 
;;; 	if (p[0] == 'd' && p[1] == 'b')

        movsx     edx, BYTE PTR [ebp]                           ;249.6
$LN30:
        cmp       edx, 100                                      ;249.2
        je        $B1$29        ; Prob 16%                      ;249.2
                                ; LOE edx ebp esi edi
$B1$20:                         ; Preds $B1$29 $B1$19           ; Infreq
$LN31:

;;; 		return TYP_DB;
;;; 
;;; 	if (p[0] == 'd' && p[1] == 'w')

        cmp       edx, 100                                      ;252.2
        je        $B1$27        ; Prob 16%                      ;252.2
                                ; LOE edx ebp esi edi
$B1$21:                         ; Preds $B1$27 $B1$20           ; Infreq
$LN32:

;;; 		return TYP_DW;
;;; 
;;; 	if (p[0] == 'd' && p[1] == 'd')

        cmp       edx, 100                                      ;255.2
        jne       $B1$23        ; Prob 60%                      ;255.2
                                ; LOE edx ebp esi edi
$B1$22:                         ; Preds $B1$21                  ; Infreq
$LN33:
        movsx     eax, BYTE PTR [ebp+1]                         ;255.21
$LN34:
        cmp       eax, 100                                      ;255.2
        je        $B1$31        ; Prob 20%                      ;255.2
                                ; LOE edx esi edi
$B1$23:                         ; Preds $B1$22 $B1$21           ; Infreq
$LN35:
        push      edx                                           ;249.14
$LN36:

;;; 		return TYP_DD;
;;; 
;;; 	if (isdigit(p[0]))

        call      _isdigit                                      ;258.6
                                ; LOE eax esi edi
$B1$40:                         ; Preds $B1$23                  ; Infreq
        pop       ecx                                           ;258.6
                                ; LOE eax esi edi
$B1$24:                         ; Preds $B1$40                  ; Infreq
$LN37:
        test      eax, eax                                      ;258.2
        je        $B1$26        ; Prob 50%                      ;258.2
                                ; LOE esi edi
$B1$25:                         ; Preds $B1$1 $B1$24            ; Infreq
$LN38:

;;; 		return TYP_DONE;

        xor       eax, eax                                      ;259.10
        pop       ebx                                           ;259.10
        pop       ebp                                           ;259.10
        ret                                                     ;259.10
                                ; LOE
$B1$26:                         ; Preds $B1$24                  ; Infreq
$LN39:

;;; 
;;; return TYP_CODE;

        mov       eax, 6                                        ;261.8
        pop       ebx                                           ;261.8
        pop       ebp                                           ;261.8
        ret                                                     ;261.8
                                ; LOE
$B1$27:                         ; Preds $B1$20                  ; Infreq
$LN40:
        movsx     eax, BYTE PTR [ebp+1]                         ;252.21
$LN41:
        cmp       eax, 119                                      ;252.2
        jne       $B1$21        ; Prob 94%                      ;252.2
                                ; LOE edx ebp esi edi
$B1$28:                         ; Preds $B1$27                  ; Infreq
$LN42:
        mov       eax, 3                                        ;253.10
        pop       ebx                                           ;253.10
        pop       ebp                                           ;253.10
        ret                                                     ;253.10
                                ; LOE
$B1$29:                         ; Preds $B1$19                  ; Infreq
$LN43:
        movsx     eax, BYTE PTR [ebp+1]                         ;249.21
$LN44:
        cmp       eax, 98                                       ;249.2
        jne       $B1$20        ; Prob 94%                      ;249.2
                                ; LOE edx ebp esi edi
$B1$30:                         ; Preds $B1$29                  ; Infreq
$LN45:
        mov       eax, 2                                        ;250.10
        pop       ebx                                           ;250.10
        pop       ebp                                           ;250.10
        ret                                                     ;250.10
                                ; LOE
$B1$31:                         ; Preds $B1$22                  ; Infreq
$LN46:
        mov       eax, 4                                        ;256.10
        pop       ebx                                           ;256.10
        pop       ebp                                           ;256.10
        ret                                                     ;256.10
        ALIGN     4
                                ; LOE
; mark_end;
?id_line@@YAHPADH@Z ENDP
.LN?id_line@@YAHPADH@Z:
;?id_line@@YAHPADH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?id_line@@YAHPADH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?change_state@@YAXH@Z
; -- Begin  ?change_state@@YAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?change_state@@YAXH@Z

?change_state@@YAXH@Z	PROC NEAR
; parameter 1(new_state): 4 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN47:
$LN48:
        mov       eax, DWORD PTR [esp+4]                        ;272.6
$LN49:

;;; 	if (state != new_state)

        mov       edx, DWORD PTR ?state@@3HA                    ;274.6
$LN50:
        cmp       edx, eax                                      ;274.2
        je        $B2$12        ; Prob 50%                      ;274.2
                                ; LOE edx ebx ebp esi edi
$B2$2:                          ; Preds $B2$1
$LN51:

;;; 	{
;;; 		switch (state)

        cmp       edx, 4                                        ;276.3
        je        $B2$16        ; Prob 16%                      ;276.3
                                ; LOE edx ebx ebp esi edi
$B2$3:                          ; Preds $B2$2
        cmp       edx, 1                                        ;276.3
        je        $B2$14        ; Prob 20%                      ;276.3
                                ; LOE edx ebx ebp esi edi
$B2$4:                          ; Preds $B2$3
        cmp       edx, 2                                        ;276.3
        je        $B2$8         ; Prob 25%                      ;276.3
                                ; LOE edx ebx ebp esi edi
$B2$5:                          ; Preds $B2$4
        cmp       edx, 3                                        ;276.3
        jne       $B2$10        ; Prob 67%                      ;276.3
                                ; LOE ebx ebp esi edi
$B2$6:                          ; Preds $B2$5
$LN52:

;;; 		{
;;; 			case STATE_SUB:
;;; 				sprintf(curr_out, "return;\n}\n");
;;; 				break;
;;; 			case STATE_DB:
;;; 				if (array) sprintf(curr_out, "};\n");
;;; 				break;
;;; 			case STATE_DW:
;;; 				if (array) sprintf(curr_out, "};\n");
;;; 				break;
;;; 			case STATE_DD:
;;; 				if (array) sprintf(curr_out, "};\n");

        mov       eax, DWORD PTR ?array@@3HA                    ;288.14
$LN53:
        test      eax, eax                                      ;288.5
        je        $B2$10        ; Prob 78%                      ;288.5
                                ; LOE ebx ebp esi edi
$B2$7:                          ; Preds $B2$6
$LN54:
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;288.34
        push      DWORD PTR ?curr_out@@3PADA                    ;288.34
$LN55:
        call      _sprintf                                      ;288.16
                                ; LOE ebx ebp esi edi
$B2$20:                         ; Preds $B2$7
        add       esp, 8                                        ;288.16
        jmp       $B2$10        ; Prob 100%                     ;288.16
                                ; LOE ebx ebp esi edi
$B2$8:                          ; Preds $B2$4
$LN56:
        mov       eax, DWORD PTR ?array@@3HA                    ;285.14
$LN57:
        test      eax, eax                                      ;285.5
        je        $B2$10        ; Prob 78%                      ;285.5
                                ; LOE ebx ebp esi edi
$B2$9:                          ; Preds $B2$8
$LN58:
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;285.34
        push      DWORD PTR ?curr_out@@3PADA                    ;285.34
$LN59:
        call      _sprintf                                      ;285.16
                                ; LOE ebx ebp esi edi
$B2$21:                         ; Preds $B2$9
        add       esp, 8                                        ;285.16
                                ; LOE ebx ebp esi edi
$B2$10:                         ; Preds $B2$24 $B2$23 $B2$21 $B2$20 $B2$5
                                ;       $B2$8 $B2$6 $B2$14
$LN60:

;;; 				break;
;;; 			case STATE_DATA:
;;; 				break;
;;; 		}
;;; 
;;; 		sprintf(curr_out, "\n");

        push      OFFSET FLAT: ??_C@_01A@?6?$AA@                ;294.21
        push      DWORD PTR ?curr_out@@3PADA                    ;294.21
$LN61:
        call      _sprintf                                      ;294.3
                                ; LOE ebx ebp esi edi
$B2$22:                         ; Preds $B2$10
        add       esp, 8                                        ;294.3
                                ; LOE ebx ebp esi edi
$B2$11:                         ; Preds $B2$22
$LN62:

;;; 
;;; 		switch (new_state)
;;; 		{
;;; 			case STATE_DB:
;;; 				break;
;;; 			case STATE_DW:
;;; 				break;
;;; 			case STATE_DD:
;;; 				break;
;;; 			case STATE_SUB:
;;; 				break;
;;; 			case STATE_DATA:
;;; 				break;
;;; 		}
;;; 
;;; 		last_state = state;

        mov       eax, DWORD PTR ?state@@3HA                    ;310.16
$LN63:

;;; 		state = new_state;

        mov       edx, DWORD PTR [esp+4]                        ;311.3
$LN64:
        mov       DWORD PTR ?last_state@@3HA, eax               ;310.3
$LN65:
        mov       DWORD PTR ?state@@3HA, edx                    ;311.3
        ret                                                     ;311.3
                                ; LOE ebx ebp esi edi
$B2$12:                         ; Preds $B2$1
$LN66:

;;; 	}
;;; 	else
;;; 	{
;;; 		if (state == STATE_SUB)

        cmp       edx, 4                                        ;315.3
        je        $B2$17        ; Prob 5%                       ;315.3
                                ; LOE ebx ebp esi edi
$B2$13:                         ; Preds $B2$12

;;; 			sprintf(curr_out, "return;\n}\n");
;;; 	}
;;; 
;;; 	/*
;;; 	else
;;; 	{
;;; 		if (array && newlabel)
;;; 		{
;;; 			switch (state)
;;; 			{
;;; 			case STATE_DB:
;;; 			case STATE_DW:
;;; 			case STATE_DD:
;;; 				sprintf(curr_out, "};\n");
;;; 				break;
;;; 			}
;;; 		}
;;; 	}
;;; 	*/
;;; return;

$LN67:
        ret                                                     ;335.1
                                ; LOE
$B2$14:                         ; Preds $B2$3                   ; Infreq
$LN68:
        mov       eax, DWORD PTR ?array@@3HA                    ;282.14
$LN69:
        test      eax, eax                                      ;282.5
        je        $B2$10        ; Prob 78%                      ;282.5
                                ; LOE ebx ebp esi edi
$B2$15:                         ; Preds $B2$14                  ; Infreq
$LN70:
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;282.34
        push      DWORD PTR ?curr_out@@3PADA                    ;282.34
$LN71:
        call      _sprintf                                      ;282.16
                                ; LOE ebx ebp esi edi
$B2$23:                         ; Preds $B2$15                  ; Infreq
        add       esp, 8                                        ;282.16
        jmp       $B2$10        ; Prob 100%                     ;282.16
                                ; LOE ebx ebp esi edi
$B2$16:                         ; Preds $B2$2                   ; Infreq
$LN72:
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;279.23
        push      DWORD PTR ?curr_out@@3PADA                    ;279.23
$LN73:
        call      _sprintf                                      ;279.5
                                ; LOE ebx ebp esi edi
$B2$24:                         ; Preds $B2$16                  ; Infreq
        add       esp, 8                                        ;279.5
        jmp       $B2$10        ; Prob 100%                     ;279.5
                                ; LOE ebx ebp esi edi
$B2$17:                         ; Preds $B2$12                  ; Infreq
$LN74:
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;316.22
        push      DWORD PTR ?curr_out@@3PADA                    ;316.22
$LN75:
        call      _sprintf                                      ;316.4
                                ; LOE ebx ebp esi edi
$B2$25:                         ; Preds $B2$17                  ; Infreq
        add       esp, 8                                        ;316.4
        ret                                                     ;316.4
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?change_state@@YAXH@Z ENDP
.LN?change_state@@YAXH@Z:
;?change_state@@YAXH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?change_state@@YAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_db@@YAPADPAD@Z
; -- Begin  ?process_db@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_db@@YAPADPAD@Z

?process_db@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 20 + esp
$B3$1:                          ; Preds $B3$0

;;; {

$LN76:
        sub       esp, 16                                       ;496.1
$LN77:

;;; return process_dx(p, "char ", "db", 2);

        mov       eax, DWORD PTR [esp+20]                       ;497.8
$LN78:
        mov       DWORD PTR [esp+12], 2                         ;497.37
$LN79:
        mov       edx, OFFSET FLAT: ??_C@_05A@char?5?$AA@       ;497.8
        mov       ecx, OFFSET FLAT: ??_C@_02A@db?$AA@           ;497.8
        call      ?process_dx$@@YAPADPAD00H@Z                   ;497.8
                                ; LOE eax ebx ebp esi edi
$B3$2:                          ; Preds $B3$1
        add       esp, 16                                       ;497.8
        ret                                                     ;497.8
        ALIGN     4
                                ; LOE
; mark_end;
?process_db@@YAPADPAD@Z ENDP
.LN?process_db@@YAPADPAD@Z:
;?process_db@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_db@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_dx@@YAPADPAD00H@Z
; -- Begin  ?process_dx@@YAPADPAD00H@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_dx@@YAPADPAD00H@Z

?process_dx@@YAPADPAD00H@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(type): edx
; parameter 3(srch): ecx
; parameter 4(bytes): 64 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN80:
        mov       eax, DWORD PTR [esp+4]                        ;387.1
        mov       edx, DWORD PTR [esp+8]                        ;387.1
        mov       ecx, DWORD PTR [esp+12]                       ;387.1
	PUBLIC   ?process_dx$@@YAPADPAD00H@Z
?process_dx$@@YAPADPAD00H@Z::                                   ;
        push      edi                                           ;387.1
        push      esi                                           ;387.1
        push      ebp                                           ;387.1
        push      ebx                                           ;387.1
        sub       esp, 32                                       ;387.1
        mov       DWORD PTR [esp+12], ecx                       ;387.1
        mov       DWORD PTR [esp+28], edx                       ;387.1
        mov       ebx, eax                                      ;387.1
$LN81:
        mov       edx, DWORD PTR [esp+64]                       ;386.7
        mov       DWORD PTR [esp+8], edx                        ;386.7
$LN82:

;;; 	char *q;
;;; 	int iter;
;;; 	char db_size[12]="";

        xor       edx, edx                                      ;390.7
        mov       DWORD PTR [esp+16], edx                       ;390.7
        mov       DWORD PTR [esp+20], edx                       ;390.7
        mov       DWORD PTR [esp+24], edx                       ;390.7
                                ; LOE ebx
$B4$2:                          ; Preds $B4$1
$LN83:

;;; 
;;; 	if (q=strchr(p, '['))

        push      91                                            ;392.18
        push      ebx                                           ;392.18
$LN84:
        call      _strchr                                       ;392.8
                                ; LOE eax ebx
$B4$59:                         ; Preds $B4$2
        add       esp, 8                                        ;392.8
        mov       edi, eax                                      ;392.8
$LN85:
        test      edi, edi                                      ;392.2
        je        $B4$6         ; Prob 12%                      ;392.2
                                ; LOE ebx edi
$B4$3:                          ; Preds $B4$59
$LN86:

;;; 	{
;;; 		char *r;
;;; 
;;; 		r=q+1;
;;; 		q = strchr(r, ']');

        push      93                                            ;397.17
$LN87:
        add       edi, 1                                        ;396.5
$LN88:
        push      edi                                           ;397.17
$LN89:
        call      _strchr                                       ;397.7
                                ; LOE eax ebx edi
$B4$60:                         ; Preds $B4$3
        add       esp, 8                                        ;397.7
        mov       ecx, eax                                      ;397.7
$LN90:

;;; 		if (q)

        test      ecx, ecx                                      ;398.3
        je        $B4$6         ; Prob 33%                      ;398.3
                                ; LOE ecx ebx edi
$B4$4:                          ; Preds $B4$60
$LN91:

;;; 		{
;;; 			*(q-1) = '\0';

        mov       BYTE PTR [ecx-1], 0                           ;400.8
$LN92:

;;; 			db_size[0] ='0';
;;; 			db_size[1] ='x';
;;; 			strcpy(db_size+2, r);

        lea       esi, DWORD PTR [esp+18]                       ;403.4
$LN93:
        mov       BYTE PTR [esp+16], 48                         ;401.4
$LN94:
        mov       BYTE PTR [esp+17], 120                        ;402.4
$L1:                                                            ;403.4
$LN95:
        mov       dl, BYTE PTR [edi]                            ;403.4
        add       edi, 1                                        ;403.4
        mov       BYTE PTR [esi], dl                            ;403.4
        add       esi, 1                                        ;403.4
        test      dl, dl                                        ;403.4
        jne       $L1           ; Prob 50%                      ;403.4
                                ; LOE ecx ebx
$B4$5:                          ; Preds $B4$4
$LN96:

;;; 			*(q-1) = 'h';

        mov       BYTE PTR [ecx-1], 104                         ;404.8
$LN97:

;;; 
;;; 			strcpy(p+2, q+1);

        lea       esi, DWORD PTR [ebx+2]                        ;406.11
$LN98:
        add       ecx, 1                                        ;406.16
$LN99:
        mov       edi, ecx                                      ;406.4
$L2:                                                            ;406.4
        mov       dl, BYTE PTR [edi]                            ;406.4
        add       edi, 1                                        ;406.4
        mov       BYTE PTR [esi], dl                            ;406.4
        add       esi, 1                                        ;406.4
        test      dl, dl                                        ;406.4
        jne       $L2           ; Prob 50%                      ;406.4
                                ; LOE ebx
$B4$6:                          ; Preds $B4$60 $B4$59 $B4$5
$LN100:
        mov       edx, DWORD PTR [esp+12]                       ;387.1
        push      edx                                           ;387.1
        push      ebx                                           ;387.1
$LN101:

;;; 		}
;;; 	}
;;; 
;;; 
;;; 	p = strstr(p, srch);

        call      _strstr                                       ;411.6
                                ; LOE eax
$B4$61:                         ; Preds $B4$6
        add       esp, 8                                        ;411.6
        mov       ebx, eax                                      ;411.6
$LN102:

;;; 	assert(p);

        test      ebx, ebx                                      ;412.2
        je        $B4$55        ; Prob 4%                       ;412.2
                                ; LOE ebx
$B4$7:                          ; Preds $B4$83 $B4$61
$LN103:

;;; 	p += 2;
;;; 
;;; 	change_state(STATE_DW);

        mov       edx, DWORD PTR ?state@@3HA                    ;415.2
$LN104:
        add       ebx, 2                                        ;413.2
$LN105:
        cmp       edx, 2                                        ;415.2
        je        $B4$15        ; Prob 50%                      ;415.2
                                ; LOE edx ebx
$B4$8:                          ; Preds $B4$7
        cmp       edx, 4                                        ;415.2
        je        $B4$37        ; Prob 16%                      ;415.2
                                ; LOE edx ebx
$B4$9:                          ; Preds $B4$8
        cmp       edx, 1                                        ;415.2
        je        $B4$35        ; Prob 20%                      ;415.2
                                ; LOE edx ebx
$B4$10:                         ; Preds $B4$9
        cmp       edx, 3                                        ;415.2
        jne       $B4$13        ; Prob 67%                      ;415.2
                                ; LOE ebx
$B4$11:                         ; Preds $B4$10
        mov       edx, DWORD PTR ?array@@3HA                    ;415.2
        test      edx, edx                                      ;415.2
        je        $B4$13        ; Prob 78%                      ;415.2
                                ; LOE ebx
$B4$12:                         ; Preds $B4$11
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;415.2
        push      DWORD PTR ?curr_out@@3PADA                    ;415.2
        call      _sprintf                                      ;415.2
                                ; LOE ebx
$B4$62:                         ; Preds $B4$12
        add       esp, 8                                        ;415.2
                                ; LOE ebx
$B4$13:                         ; Preds $B4$73 $B4$72 $B4$62 $B4$35 $B4$11
                                ;       $B4$10
        push      OFFSET FLAT: ??_C@_01A@?6?$AA@                ;415.2
        push      DWORD PTR ?curr_out@@3PADA                    ;415.2
        call      _sprintf                                      ;415.2
                                ; LOE ebx
$B4$63:                         ; Preds $B4$13
        add       esp, 8                                        ;415.2
                                ; LOE ebx
$B4$14:                         ; Preds $B4$63
        mov       edx, DWORD PTR ?state@@3HA                    ;415.2
        mov       DWORD PTR ?state@@3HA, 2                      ;415.2
        mov       DWORD PTR ?last_state@@3HA, edx               ;415.2
                                ; LOE ebx
$B4$15:                         ; Preds $B4$7 $B4$14
$LN106:

;;; 
;;; 	iter = 0;

        mov       esi, DWORD PTR [esp+8]                        ;417.2
        xor       edi, edi                                      ;417.2
        jmp       $B4$16        ; Prob 100%                     ;417.2
        
                                ; LOE ebx esi edi
$B4$34:                         ; Preds $B4$33
        mov       edi, 1                                        ;
                                ; LOE ebx esi edi
$B4$16:                         ; Preds $B4$34 $B4$15
$LN107:

;;; 	do
;;; 	{
;;; 		q = strchr(p, ',');

        push      44                                            ;420.17
        push      ebx                                           ;420.17
$LN108:
        call      _strchr                                       ;420.7
                                ; LOE eax ebx esi edi
$B4$64:                         ; Preds $B4$16
        add       esp, 8                                        ;420.7
        mov       ebp, eax                                      ;420.7
$LN109:

;;; 		if (q)

        test      ebp, ebp                                      ;421.3
        je        $B4$38        ; Prob 2%                       ;421.3
                                ; LOE ebx ebp esi edi
$B4$17:                         ; Preds $B4$64
$LN110:

;;; 		{
;;; 			*q = '\0';

        mov       BYTE PTR [ebp], 0                             ;423.4
$LN111:

;;; 
;;; 			if (iter == 0)

        test      edi, edi                                      ;425.4
        jne       $B4$26        ; Prob 50%                      ;425.4
                                ; LOE ebx ebp esi
$B4$18:                         ; Preds $B4$17
$LN112:

;;; 			{
;;; 				if (label_line)

        mov       ecx, DWORD PTR ?label_line@@3HA               ;427.19
$LN113:
        test      ecx, ecx                                      ;427.5
        je        $B4$23        ; Prob 22%                      ;427.5
                                ; LOE ebx ebp esi
$B4$19:                         ; Preds $B4$18
$LN114:

;;; 				{
;;; 					if (glob_array)// && (last_state == STATE_DW || last_state == STATE_DB || last_state == STATE_DD))

        mov       ecx, DWORD PTR ?glob_array@@3HA               ;429.20
$LN115:
        test      ecx, ecx                                      ;429.6
        je        $B4$21        ; Prob 78%                      ;429.6
                                ; LOE ebx ebp esi
$B4$20:                         ; Preds $B4$19
$LN116:

;;; 						sprintf(curr_out, "};\n\n");

        push      OFFSET FLAT: ??_C@_04A@?$HN?$DL?6?6?$AA@      ;430.25
        push      DWORD PTR ?curr_out@@3PADA                    ;430.25
$LN117:
        call      _sprintf                                      ;430.7
                                ; LOE ebx ebp esi
$B4$65:                         ; Preds $B4$20
        add       esp, 8                                        ;430.7
                                ; LOE ebx ebp esi
$B4$21:                         ; Preds $B4$65 $B4$19
$LN118:

;;; 					sprintf(curr_out, "unsigned %s %s[%s] =\n\t{", type, curr_label, db_size);

        lea       ecx, DWORD PTR [esp+16]                       ;431.71
        push      ecx                                           ;431.71
        push      OFFSET FLAT: ?curr_label@@3PADA               ;431.71
        mov       edi, DWORD PTR [esp+36]                       ;431.71
        push      edi                                           ;431.71
        push      OFFSET FLAT: ??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@ ;431.71
        push      DWORD PTR ?curr_out@@3PADA                    ;431.71
$LN119:
        call      _sprintf                                      ;431.6
                                ; LOE ebx ebp esi
$B4$66:                         ; Preds $B4$21
        add       esp, 20                                       ;431.6
                                ; LOE ebx ebp esi
$B4$22:                         ; Preds $B4$66
$LN120:

;;; 
;;; 					//fprintf(protoout, "unsigned %s %s[%s];\n", type, curr_label, db_size);
;;; 
;;; 					glob_array = 1;

        mov       DWORD PTR ?glob_array@@3HA, 1                 ;435.6
        mov       ecx, 1                                        ;
        jmp       $B4$25        ; Prob 100%                     ;
        ALIGN     4
                                ; LOE ecx ebx ebp esi
$B4$23:                         ; Preds $B4$18
$LN121:

;;; 				}
;;; 				else
;;; 					sprintf(curr_out, "\t");

        push      OFFSET FLAT: ??_C@_01A@?7?$AA@                ;438.24
        push      DWORD PTR ?curr_out@@3PADA                    ;438.24
$LN122:
        call      _sprintf                                      ;438.6
                                ; LOE ebx ebp esi
$B4$67:                         ; Preds $B4$23
        add       esp, 8                                        ;438.6
                                ; LOE ebx ebp esi
$B4$24:                         ; Preds $B4$67
$LN123:

;;; 				array = 1;
;;; 			}
;;; 
;;; 			if (glob_array)

        mov       ecx, DWORD PTR ?glob_array@@3HA               ;442.18
                                ; LOE ecx ebx ebp esi
$B4$25:                         ; Preds $B4$22 $B4$24
$LN124:
        mov       DWORD PTR ?array@@3HA, 1                      ;439.5
        jmp       $B4$27        ; Prob 100%                     ;439.5
        ALIGN     4
                                ; LOE ecx ebx ebp esi
$B4$26:                         ; Preds $B4$17
$LN125:
        mov       ecx, DWORD PTR ?glob_array@@3HA               ;442.18
                                ; LOE ecx ebx ebp esi
$B4$27:                         ; Preds $B4$25 $B4$26
$LN126:
        test      ecx, ecx                                      ;442.4
        je        $B4$30        ; Prob 50%                      ;442.4
                                ; LOE ebx ebp esi
$B4$28:                         ; Preds $B4$27
$LN127:

;;; 				//sprintf(curr_out, "0x%0*X,", bytes, atol(p));
;;; 				sprintf(curr_out, "%s,", fixnum(p, bytes));

        mov       eax, ebx                                      ;444.30
        mov       edx, esi                                      ;444.30
        call      ?fixnum$@@YAPADPADH@Z                         ;444.30
                                ; LOE eax ebp esi
$B4$29:                         ; Preds $B4$28
        push      eax                                           ;444.30
        push      OFFSET FLAT: ??_C@_03A@?$CFs?0?$AA@           ;444.30
        push      DWORD PTR ?curr_out@@3PADA                    ;444.30
$LN128:
        call      _sprintf                                      ;444.5
                                ; LOE ebp esi
$B4$69:                         ; Preds $B4$29
        add       esp, 12                                       ;444.5
        jmp       $B4$32        ; Prob 100%                     ;444.5
        ALIGN     4
                                ; LOE ebp esi
$B4$30:                         ; Preds $B4$27
$LN129:

;;; 			else
;;; 				//sprintf(curr_out, "//0x%0*X,", bytes, atol(p));
;;; 				sprintf(curr_out, "//%s,", fixnum(p, bytes));

        mov       eax, ebx                                      ;447.32
        mov       edx, esi                                      ;447.32
        call      ?fixnum$@@YAPADPADH@Z                         ;447.32
                                ; LOE eax ebp esi
$B4$31:                         ; Preds $B4$30
        push      eax                                           ;447.32
        push      OFFSET FLAT: ??_C@_05A@?1?1?$CFs?0?$AA@       ;447.32
        push      DWORD PTR ?curr_out@@3PADA                    ;447.32
$LN130:
        call      _sprintf                                      ;447.5
                                ; LOE ebp esi
$B4$71:                         ; Preds $B4$31
        add       esp, 12                                       ;447.5
                                ; LOE ebp esi
$B4$32:                         ; Preds $B4$71 $B4$69
$LN131:

;;; 			p = q+1;

        lea       ebx, DWORD PTR [ebp+1]                        ;448.8
                                ; LOE ebx ebp esi
$B4$33:                         ; Preds $B4$32 $B4$54
$LN132:

;;; 		}
;;; 		else
;;; 		{
;;; 			if (iter == 0)
;;; 			{
;;; 				if (label_line)
;;; 				{
;;; 					if (glob_array)// && (last_state == STATE_DW || last_state == STATE_DB || last_state == STATE_DD))
;;; 						sprintf(curr_out, "};\n\n");
;;; 					sprintf(curr_out, "unsigned %s %s = ", type, curr_label);
;;; 
;;; 					//fprintf(protoout, "unsigned %s %s;\n", type, curr_label);
;;; 
;;; 				glob_array = 0;
;;; 				}
;;; 				else
;;; 					sprintf(curr_out, "\t");
;;; 				array = 0;
;;; 			}
;;; 
;;; 			if (array)
;;; 				//sprintf(curr_out, "0x%0*X,\n", bytes, atol(p));
;;; 				sprintf(curr_out, "%s,\n", fixnum(p, bytes));
;;; 			else
;;; 			{
;;; 				if (label_line)
;;; 					//sprintf(curr_out, "0x%0*X;\n", bytes, atol(p));
;;; 					sprintf(curr_out, "%s;\n", fixnum(p, bytes));
;;; 				else
;;; 					//sprintf(curr_out, "//0x%0*X;\n", bytes, atol(p));
;;; 					sprintf(curr_out, "//%s;\n", fixnum(p, bytes));
;;; 			}
;;; 
;;; 
;;; 			p = NULL;
;;; 		}
;;; 		iter=1;
;;; 	} while (q);

        test      ebp, ebp                                      ;486.11
        jne       $B4$34        ; Prob 98%                      ;486.11
        jmp       $B4$56        ; Prob 100%                     ;486.11
        ALIGN     4
                                ; LOE ebx esi
$B4$35:                         ; Preds $B4$9                   ; Infreq
$LN133:
        mov       edx, DWORD PTR ?array@@3HA                    ;415.2
        test      edx, edx                                      ;415.2
        je        $B4$13        ; Prob 78%                      ;415.2
                                ; LOE ebx
$B4$36:                         ; Preds $B4$35                  ; Infreq
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;415.2
        push      DWORD PTR ?curr_out@@3PADA                    ;415.2
        call      _sprintf                                      ;415.2
                                ; LOE ebx
$B4$72:                         ; Preds $B4$36                  ; Infreq
        add       esp, 8                                        ;415.2
        jmp       $B4$13        ; Prob 100%                     ;415.2
                                ; LOE ebx
$B4$37:                         ; Preds $B4$8                   ; Infreq
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;415.2
        push      DWORD PTR ?curr_out@@3PADA                    ;415.2
        call      _sprintf                                      ;415.2
                                ; LOE ebx
$B4$73:                         ; Preds $B4$37                  ; Infreq
        add       esp, 8                                        ;415.2
        jmp       $B4$13        ; Prob 100%                     ;415.2
                                ; LOE ebx
$B4$38:                         ; Preds $B4$64                  ; Infreq
$LN134:
        test      edi, edi                                      ;452.4
        jne       $B4$46        ; Prob 50%                      ;452.4
                                ; LOE ebx ebp esi
$B4$39:                         ; Preds $B4$38                  ; Infreq
$LN135:
        mov       ecx, DWORD PTR ?label_line@@3HA               ;454.19
$LN136:
        test      ecx, ecx                                      ;454.5
        je        $B4$44        ; Prob 22%                      ;454.5
                                ; LOE ebx ebp esi
$B4$40:                         ; Preds $B4$39                  ; Infreq
$LN137:
        mov       ecx, DWORD PTR ?glob_array@@3HA               ;456.20
$LN138:
        test      ecx, ecx                                      ;456.6
        je        $B4$42        ; Prob 78%                      ;456.6
                                ; LOE ebx ebp esi
$B4$41:                         ; Preds $B4$40                  ; Infreq
$LN139:
        push      OFFSET FLAT: ??_C@_04A@?$HN?$DL?6?6?$AA@      ;457.25
        push      DWORD PTR ?curr_out@@3PADA                    ;457.25
$LN140:
        call      _sprintf                                      ;457.7
                                ; LOE ebx ebp esi
$B4$74:                         ; Preds $B4$41                  ; Infreq
        add       esp, 8                                        ;457.7
                                ; LOE ebx ebp esi
$B4$42:                         ; Preds $B4$74 $B4$40           ; Infreq
$LN141:
        push      OFFSET FLAT: ?curr_label@@3PADA               ;458.51
        mov       ecx, DWORD PTR [esp+32]                       ;458.51
        push      ecx                                           ;458.51
        push      OFFSET FLAT: ??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@ ;458.51
        push      DWORD PTR ?curr_out@@3PADA                    ;458.51
$LN142:
        call      _sprintf                                      ;458.6
                                ; LOE ebx ebp esi
$B4$75:                         ; Preds $B4$42                  ; Infreq
        add       esp, 16                                       ;458.6
                                ; LOE ebx ebp esi
$B4$43:                         ; Preds $B4$75                  ; Infreq
$LN143:
        mov       DWORD PTR ?glob_array@@3HA, 0                 ;462.5
        jmp       $B4$45        ; Prob 100%                     ;462.5
        ALIGN     4
                                ; LOE ebx ebp esi
$B4$44:                         ; Preds $B4$39                  ; Infreq
$LN144:
        push      OFFSET FLAT: ??_C@_01A@?7?$AA@                ;465.24
        push      DWORD PTR ?curr_out@@3PADA                    ;465.24
$LN145:
        call      _sprintf                                      ;465.6
                                ; LOE ebx ebp esi
$B4$76:                         ; Preds $B4$44                  ; Infreq
        add       esp, 8                                        ;465.6
                                ; LOE ebx ebp esi
$B4$45:                         ; Preds $B4$76 $B4$43           ; Infreq
$LN146:
        mov       DWORD PTR ?array@@3HA, 0                      ;466.5
        jmp       $B4$47        ; Prob 100%                     ;466.5
        ALIGN     4
                                ; LOE ebx ebp esi
$B4$46:                         ; Preds $B4$38                  ; Infreq
$LN147:
        mov       ecx, DWORD PTR ?array@@3HA                    ;469.13
$LN148:
        test      ecx, ecx                                      ;469.4
        jne       $B4$52        ; Prob 22%                      ;469.4
                                ; LOE ebx ebp esi
$B4$47:                         ; Preds $B4$45 $B4$46           ; Infreq
$LN149:
        mov       ecx, DWORD PTR ?label_line@@3HA               ;474.19
$LN150:
        test      ecx, ecx                                      ;474.5
        je        $B4$50        ; Prob 50%                      ;474.5
                                ; LOE ebx ebp esi
$B4$48:                         ; Preds $B4$47                  ; Infreq
$LN151:
        mov       eax, ebx                                      ;476.33
        mov       edx, esi                                      ;476.33
        call      ?fixnum$@@YAPADPADH@Z                         ;476.33
                                ; LOE eax ebp esi
$B4$49:                         ; Preds $B4$48                  ; Infreq
        push      eax                                           ;476.33
        push      OFFSET FLAT: ??_C@_04A@?$CFs?$DL?6?$AA@       ;476.33
        push      DWORD PTR ?curr_out@@3PADA                    ;476.33
$LN152:
        call      _sprintf                                      ;476.6
                                ; LOE ebp esi
$B4$78:                         ; Preds $B4$49                  ; Infreq
        add       esp, 12                                       ;476.6
        jmp       $B4$54        ; Prob 100%                     ;476.6
        ALIGN     4
                                ; LOE ebp esi
$B4$50:                         ; Preds $B4$47                  ; Infreq
$LN153:
        mov       eax, ebx                                      ;479.35
        mov       edx, esi                                      ;479.35
        call      ?fixnum$@@YAPADPADH@Z                         ;479.35
                                ; LOE eax ebp esi
$B4$51:                         ; Preds $B4$50                  ; Infreq
        push      eax                                           ;479.35
        push      OFFSET FLAT: ??_C@_06A@?1?1?$CFs?$DL?6?$AA@   ;479.35
        push      DWORD PTR ?curr_out@@3PADA                    ;479.35
$LN154:
        call      _sprintf                                      ;479.6
                                ; LOE ebp esi
$B4$80:                         ; Preds $B4$51                  ; Infreq
        add       esp, 12                                       ;479.6
        jmp       $B4$54        ; Prob 100%                     ;479.6
        ALIGN     4
                                ; LOE ebp esi
$B4$52:                         ; Preds $B4$46                  ; Infreq
$LN155:
        mov       eax, ebx                                      ;471.32
        mov       edx, esi                                      ;471.32
        call      ?fixnum$@@YAPADPADH@Z                         ;471.32
                                ; LOE eax ebp esi
$B4$53:                         ; Preds $B4$52                  ; Infreq
        push      eax                                           ;471.32
        push      OFFSET FLAT: ??_C@_04A@?$CFs?0?6?$AA@         ;471.32
        push      DWORD PTR ?curr_out@@3PADA                    ;471.32
$LN156:
        call      _sprintf                                      ;471.5
                                ; LOE ebp esi
$B4$82:                         ; Preds $B4$53                  ; Infreq
        add       esp, 12                                       ;471.5
                                ; LOE ebp esi
$B4$54:                         ; Preds $B4$82 $B4$80 $B4$78    ; Infreq
$LN157:
        xor       ebx, ebx                                      ;483.4
        jmp       $B4$33        ; Prob 100%                     ;483.4
        ALIGN     4
                                ; LOE ebx ebp esi
$B4$55:                         ; Preds $B4$61                  ; Infreq
$LN158:
        push      412                                           ;412.2
        push      OFFSET FLAT: ??_C@_0N@A@?4?2z80toC?4cpp?$AA@  ;412.2
        push      OFFSET FLAT: ??_C@_01A@p?$AA@                 ;412.2
        call      __assert                                      ;412.2
                                ; LOE ebx
$B4$83:                         ; Preds $B4$55                  ; Infreq
        add       esp, 12                                       ;412.2
        jmp       $B4$7         ; Prob 100%                     ;412.2
                                ; LOE ebx
$B4$56:                         ; Preds $B4$33                  ; Infreq
$LN159:
        mov       eax, ebx                                      ;485.3
$LN160:

;;; 
;;; //	newlabel = 0;
;;; return p;

        add       esp, 32                                       ;489.8
        pop       ebx                                           ;489.8
        pop       ebp                                           ;489.8
        pop       esi                                           ;489.8
        pop       edi                                           ;489.8
        ret                                                     ;489.8
        ALIGN     4
                                ; LOE
; mark_end;
?process_dx@@YAPADPAD00H@Z ENDP
.LN?process_dx@@YAPADPAD00H@Z:
;?process_dx@@YAPADPAD00H@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_dx@@YAPADPAD00H@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?fixnum@@YAPADPADH@Z
; -- Begin  ?fixnum@@YAPADPADH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?fixnum@@YAPADPADH@Z

?fixnum@@YAPADPADH@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(bytes): edx
$B5$1:                          ; Preds $B5$0

;;; {

$LN161:
        mov       eax, DWORD PTR [esp+4]                        ;343.1
        mov       edx, DWORD PTR [esp+8]                        ;343.1
	PUBLIC   ?fixnum$@@YAPADPADH@Z
?fixnum$@@YAPADPADH@Z::                                         ;
        push      edi                                           ;343.1
        push      esi                                           ;343.1
        push      ebp                                           ;343.1
        push      ebx                                           ;343.1
        mov       ebp, edx                                      ;343.1
        mov       ebx, eax                                      ;343.1
$LN162:

;;; 	int x, l, n;
;;; 	int fecked = 0;
;;; 
;;; 	strcpy(fixnum_wks, p);

        mov       esi, OFFSET FLAT: ?fixnum_wks@@3PADA          ;347.2
        mov       edi, ebx                                      ;347.2
$L3:                                                            ;347.2
        mov       dl, BYTE PTR [edi]                            ;347.2
        add       edi, 1                                        ;347.2
        mov       BYTE PTR [esi], dl                            ;347.2
        add       esi, 1                                        ;347.2
        test      dl, dl                                        ;347.2
        jne       $L3           ; Prob 50%                      ;347.2
                                ; LOE ebx ebp
$B5$2:                          ; Preds $B5$1
$LN163:

;;; //	if (dst)
;;; //	{
;;; //		l = strlen(fixnum_wks);
;;; //		fixnum_wks[--l] = '\0';
;;; //	}
;;; 	
;;; 	l = strlen(fixnum_wks);

        mov       edi, OFFSET FLAT: ?fixnum_wks@@3PADA          ;354.6
        xor       eax, eax                                      ;354.6
        mov       dh, BYTE PTR [edi]                            ;354.6
        mov       ecx, edi                                      ;354.6
        test      dh, dh                                        ;354.6
        je        $L4           ; Prob 50%                      ;354.6
$L5:                                                            ;
        add       ecx, 1                                        ;354.6
        add       eax, 1                                        ;354.6
        mov       dl, BYTE PTR [ecx]                            ;354.6
        test      dl, dl                                        ;354.6
        jne       $L5           ; Prob 50%                      ;354.6
$L4:                                                            ;
                                ; LOE eax ebx ebp
$B5$17:                         ; Preds $B5$2
        mov       edi, eax                                      ;354.6
$LN164:

;;; 	for (x = 0; x < l; x++)

        test      edi, edi                                      ;355.2
        jle       $B5$9         ; Prob 2%                       ;355.2
                                ; LOE ebx ebp edi
$B5$3:                          ; Preds $B5$17
        xor       esi, esi                                      ;
        
                                ; LOE ebx ebp esi edi
$B5$4:                          ; Preds $B5$7 $B5$3
$LN165:

;;; 	{
;;; 		if (!isxdigit(fixnum_wks[x]) && fixnum_wks[x] != 'h')

        movsx     ecx, BYTE PTR ?fixnum_wks@@3PADA[esi]         ;357.17
        push      ecx                                           ;357.17
$LN166:
        call      _isxdigit                                     ;357.8
                                ; LOE eax ebx ebp esi edi
$B5$18:                         ; Preds $B5$4
        pop       ecx                                           ;357.8
                                ; LOE eax ebx ebp esi edi
$B5$5:                          ; Preds $B5$18
$LN167:
        test      eax, eax                                      ;357.3
        jne       $B5$7         ; Prob 50%                      ;357.3
                                ; LOE ebx ebp esi edi
$B5$6:                          ; Preds $B5$5
$LN168:
        movsx     ecx, BYTE PTR ?fixnum_wks@@3PADA[esi]         ;357.35
$LN169:
        cmp       ecx, 104                                      ;357.3
        jne       $B5$12        ; Prob 10%                      ;357.3
                                ; LOE ebx ebp esi edi
$B5$7:                          ; Preds $B5$6 $B5$5
$LN170:
        add       esi, 1                                        ;355.21
$LN171:
        cmp       esi, edi                                      ;355.2
        jl        $B5$4         ; Prob 96%                      ;355.2
                                ; LOE ebx ebp esi edi
$B5$9:                          ; Preds $B5$7 $B5$17
$LN172:

;;; 		{
;;; 			fecked = 1;
;;; 			break;
;;; 		}
;;; 	}
;;; 	if (!fecked)
;;; 	{
;;; 		l = strlen(fixnum_wks);

        mov       edi, OFFSET FLAT: ?fixnum_wks@@3PADA          ;365.7
        xor       eax, eax                                      ;365.7
        mov       dh, BYTE PTR [edi]                            ;365.7
        mov       ecx, edi                                      ;365.7
        test      dh, dh                                        ;365.7
        je        $L6           ; Prob 50%                      ;365.7
$L7:                                                            ;
        add       ecx, 1                                        ;365.7
        add       eax, 1                                        ;365.7
        mov       dl, BYTE PTR [ecx]                            ;365.7
        test      dl, dl                                        ;365.7
        jne       $L7           ; Prob 50%                      ;365.7
$L6:                                                            ;
                                ; LOE eax ebx ebp
$B5$19:                         ; Preds $B5$9
$LN173:

;;; 		if (fixnum_wks[l-1] == 'h')

        movsx     ecx, BYTE PTR ?fixnum_wks@@3PADA[eax-1]       ;366.7
$LN174:
        cmp       ecx, 104                                      ;366.3
        je        $B5$13        ; Prob 16%                      ;366.3
                                ; LOE eax ebx ebp
$B5$10:                         ; Preds $B5$19
$LN175:
        push      ebx                                           ;343.1
$LN176:

;;; 		{
;;; 			fixnum_wks[l-1] = '\0';
;;; 			n = strtoul(fixnum_wks, NULL, 16);
;;; 			sprintf(fixnum_wks, "0x%x", n);
;;; 		}
;;; 		else
;;; 		{
;;; 			sprintf(fixnum_wks, "0x%0*X", bytes, atol(p));

        call      _atol                                         ;374.41
                                ; LOE eax ebp
$B5$20:                         ; Preds $B5$10
        push      eax                                           ;374.41
        push      ebp                                           ;374.41
        push      OFFSET FLAT: ??_C@_06A@0x?$CF0?$CKX?$AA@      ;374.41
        push      OFFSET FLAT: ?fixnum_wks@@3PADA               ;374.41
$LN177:
        call      _sprintf                                      ;374.4
                                ; LOE
$B5$21:                         ; Preds $B5$20
        add       esp, 20                                       ;374.4
                                ; LOE
$B5$11:                         ; Preds $B5$25 $B5$23 $B5$21
$LN178:

;;; 		}
;;; 	}
;;; 	else
;;; 	{
;;; 		sprintf(fixnum_wks, "0x%0*X", bytes, atol(p));
;;; 	}
;;; return fixnum_wks;

        mov       eax, OFFSET FLAT: ?fixnum_wks@@3PADA          ;381.8
        pop       ebx                                           ;381.8
        pop       ebp                                           ;381.8
        pop       esi                                           ;381.8
        pop       edi                                           ;381.8
        ret                                                     ;381.8
                                ; LOE
$B5$12:                         ; Preds $B5$6                   ; Infreq
$LN179:
        push      ebx                                           ;343.1
$LN180:
        call      _atol                                         ;379.40
                                ; LOE eax ebp
$B5$22:                         ; Preds $B5$12                  ; Infreq
        push      eax                                           ;379.40
        push      ebp                                           ;379.40
        push      OFFSET FLAT: ??_C@_06A@0x?$CF0?$CKX?$AA@      ;379.40
        push      OFFSET FLAT: ?fixnum_wks@@3PADA               ;379.40
$LN181:
        call      _sprintf                                      ;379.3
                                ; LOE
$B5$23:                         ; Preds $B5$22                  ; Infreq
        add       esp, 20                                       ;379.3
        jmp       $B5$11        ; Prob 100%                     ;379.3
                                ; LOE
$B5$13:                         ; Preds $B5$19                  ; Infreq
$LN182:
        push      16                                            ;369.34
$LN183:
        xor       edx, edx                                      ;368.4
        mov       BYTE PTR ?fixnum_wks@@3PADA[eax-1], dl        ;368.4
$LN184:
        push      edx                                           ;369.34
        push      OFFSET FLAT: ?fixnum_wks@@3PADA               ;369.34
$LN185:
        call      _strtoul                                      ;369.8
                                ; LOE eax
$B5$14:                         ; Preds $B5$13                  ; Infreq
        push      eax                                           ;369.8
        push      OFFSET FLAT: ??_C@_04A@0x?$CFx?$AA@           ;369.8
        push      OFFSET FLAT: ?fixnum_wks@@3PADA               ;369.8
$LN186:
        call      _sprintf                                      ;370.4
                                ; LOE
$B5$25:                         ; Preds $B5$14                  ; Infreq
        add       esp, 24                                       ;370.4
        jmp       $B5$11        ; Prob 100%                     ;370.4
        ALIGN     4
                                ; LOE
; mark_end;
?fixnum@@YAPADPADH@Z ENDP
.LN?fixnum@@YAPADPADH@Z:
;?fixnum@@YAPADPADH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?fixnum@@YAPADPADH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_dw@@YAPADPAD@Z
; -- Begin  ?process_dw@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_dw@@YAPADPAD@Z

?process_dw@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 20 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN187:
        sub       esp, 16                                       ;504.1
$LN188:

;;; return process_dx(p, "short", "dw", 4);

        mov       eax, DWORD PTR [esp+20]                       ;505.8
$LN189:
        mov       DWORD PTR [esp+12], 4                         ;505.37
$LN190:
        mov       edx, OFFSET FLAT: ??_C@_05A@short?$AA@        ;505.8
        mov       ecx, OFFSET FLAT: ??_C@_02A@dw?$AA@           ;505.8
        call      ?process_dx$@@YAPADPAD00H@Z                   ;505.8
                                ; LOE eax ebx ebp esi edi
$B6$2:                          ; Preds $B6$1
        add       esp, 16                                       ;505.8
        ret                                                     ;505.8
        ALIGN     4
                                ; LOE
; mark_end;
?process_dw@@YAPADPAD@Z ENDP
.LN?process_dw@@YAPADPAD@Z:
;?process_dw@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_dw@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_dd@@YAPADPAD@Z
; -- Begin  ?process_dd@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_dd@@YAPADPAD@Z

?process_dd@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 20 + esp
$B7$1:                          ; Preds $B7$0

;;; {

$LN191:
        sub       esp, 16                                       ;512.1
$LN192:

;;; return process_dx(p, "int  ", "dd", 8);

        mov       eax, DWORD PTR [esp+20]                       ;513.8
$LN193:
        mov       DWORD PTR [esp+12], 8                         ;513.37
$LN194:
        mov       edx, OFFSET FLAT: ??_C@_05A@int?5?5?$AA@      ;513.8
        mov       ecx, OFFSET FLAT: ??_C@_02A@dd?$AA@           ;513.8
        call      ?process_dx$@@YAPADPAD00H@Z                   ;513.8
                                ; LOE eax ebx ebp esi edi
$B7$2:                          ; Preds $B7$1
        add       esp, 16                                       ;513.8
        ret                                                     ;513.8
        ALIGN     4
                                ; LOE
; mark_end;
?process_dd@@YAPADPAD@Z ENDP
.LN?process_dd@@YAPADPAD@Z:
;?process_dd@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_dd@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_label@@YAPADPAD@Z
; -- Begin  ?process_label@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_label@@YAPADPAD@Z

?process_label@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 12 + esp
$B8$1:                          ; Preds $B8$0

;;; {

$LN195:
        push      edi                                           ;520.1
        push      ebp                                           ;520.1
$LN196:
        mov       edi, DWORD PTR [esp+12]                       ;519.7
$LN197:

;;; 	char *q;
;;; 
;;; 	q = strchr(p, ':');

        push      58                                            ;523.16
        push      edi                                           ;523.16
$LN198:
        call      _strchr                                       ;523.6
                                ; LOE eax ebx esi edi
$B8$28:                         ; Preds $B8$1
        add       esp, 8                                        ;523.6
        mov       ebp, eax                                      ;523.6
$LN199:

;;; 	assert(q);

        test      ebp, ebp                                      ;524.2
        je        $B8$25        ; Prob 4%                       ;524.2
                                ; LOE ebx ebp esi edi
$B8$2:                          ; Preds $B8$37 $B8$28
$LN200:

;;; 	*q = '\0';

        mov       BYTE PTR [ebp], 0                             ;525.2
$LN201:

;;; 
;;; 	if (state != STATE_SUB)

        mov       edx, DWORD PTR ?state@@3HA                    ;527.6
$LN202:
        cmp       edx, 4                                        ;527.2
        je        $B8$19        ; Prob 41%                      ;527.2
                                ; LOE edx ebx ebp esi edi
$B8$3:                          ; Preds $B8$2
$LN203:

;;; 	{
;;; 		//promote into subroutine
;;; 		change_state(STATE_SUB);

        je        $B8$14        ; Prob 50%                      ;530.3
                                ; LOE edx ebx ebp esi edi
$B8$4:                          ; Preds $B8$3
        je        $B8$23        ; Prob 16%                      ;530.3
                                ; LOE edx ebx ebp esi edi
$B8$5:                          ; Preds $B8$4
        cmp       edx, 1                                        ;530.3
        je        $B8$21        ; Prob 20%                      ;530.3
                                ; LOE edx ebx ebp esi edi
$B8$6:                          ; Preds $B8$5
        cmp       edx, 2                                        ;530.3
        je        $B8$10        ; Prob 25%                      ;530.3
                                ; LOE edx ebx ebp esi edi
$B8$7:                          ; Preds $B8$6
        cmp       edx, 3                                        ;530.3
        jne       $B8$12        ; Prob 67%                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$8:                          ; Preds $B8$7
        mov       edx, DWORD PTR ?array@@3HA                    ;530.3
        test      edx, edx                                      ;530.3
        je        $B8$12        ; Prob 78%                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$9:                          ; Preds $B8$8
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$29:                         ; Preds $B8$9
        add       esp, 8                                        ;530.3
        jmp       $B8$12        ; Prob 100%                     ;530.3
                                ; LOE ebx ebp esi edi
$B8$10:                         ; Preds $B8$6
        mov       edx, DWORD PTR ?array@@3HA                    ;530.3
        test      edx, edx                                      ;530.3
        je        $B8$12        ; Prob 78%                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$11:                         ; Preds $B8$10
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$30:                         ; Preds $B8$11
        add       esp, 8                                        ;530.3
                                ; LOE ebx ebp esi edi
$B8$12:                         ; Preds $B8$35 $B8$34 $B8$30 $B8$29 $B8$7
                                ;       $B8$10 $B8$8 $B8$21
        push      OFFSET FLAT: ??_C@_01A@?6?$AA@                ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$31:                         ; Preds $B8$12
        add       esp, 8                                        ;530.3
                                ; LOE ebx ebp esi edi
$B8$13:                         ; Preds $B8$31
        mov       edx, DWORD PTR ?state@@3HA                    ;530.3
        mov       DWORD PTR ?state@@3HA, 4                      ;530.3
        mov       DWORD PTR ?last_state@@3HA, edx               ;530.3
        jmp       $B8$15        ; Prob 100%                     ;530.3
                                ; LOE ebx ebp esi edi
$B8$14:                         ; Preds $B8$3
        je        $B8$24        ; Prob 5%                       ;530.3
                                ; LOE ebx ebp esi edi
$B8$15:                         ; Preds $B8$36 $B8$13 $B8$14
$LN204:

;;; 
;;; 		sprintf(curr_out, "//--------------------------------------------------------------------------------------\n");

        push      OFFSET FLAT: ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@ ;532.21
        push      DWORD PTR ?curr_out@@3PADA                    ;532.21
$LN205:
        call      _sprintf                                      ;532.3
                                ; LOE ebx ebp esi edi
$B8$16:                         ; Preds $B8$15
$LN206:

;;; 		sprintf(curr_out, "//\n");

        push      OFFSET FLAT: ??_C@_03A@?1?1?6?$AA@            ;533.21
        push      DWORD PTR ?curr_out@@3PADA                    ;533.21
$LN207:
        call      _sprintf                                      ;533.3
                                ; LOE ebx ebp esi edi
$B8$17:                         ; Preds $B8$16
$LN208:

;;; 		sprintf(curr_out, "//--------------------------------------------------------------------------------------\n");

        push      OFFSET FLAT: ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@ ;534.21
        push      DWORD PTR ?curr_out@@3PADA                    ;534.21
$LN209:
        call      _sprintf                                      ;534.3
                                ; LOE ebx ebp esi edi
$B8$18:                         ; Preds $B8$17
$LN210:
        push      edi                                           ;520.1
        push      OFFSET FLAT: ??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@ ;520.1
        push      DWORD PTR ?curr_out@@3PADA                    ;520.1
$LN211:

;;; 		sprintf(curr_out, "void _%s()\n{\n", p);

        call      _sprintf                                      ;535.3
                                ; LOE ebx ebp esi edi
$B8$32:                         ; Preds $B8$18
        add       esp, 36                                       ;535.3
                                ; LOE ebx ebp esi edi
$B8$19:                         ; Preds $B8$32 $B8$2
$LN212:
        push      edi                                           ;520.1
        push      OFFSET FLAT: ??_C@_05A@?6?$CFs?3?6?$AA@       ;520.1
        push      DWORD PTR ?curr_out@@3PADA                    ;520.1
$LN213:

;;; 	}
;;; 
;;; 	sprintf(curr_out, "\n%s:\n", p);

        call      _sprintf                                      ;538.2
                                ; LOE ebx ebp esi
$B8$20:                         ; Preds $B8$19
$LN214:

;;; 
;;; return q+1;

        add       ebp, 1                                        ;540.8
        mov       eax, ebp                                      ;540.8
        add       esp, 12                                       ;540.8
        pop       ebp                                           ;540.8
        pop       edi                                           ;540.8
        ret                                                     ;540.8
                                ; LOE
$B8$21:                         ; Preds $B8$5                   ; Infreq
$LN215:
        mov       edx, DWORD PTR ?array@@3HA                    ;530.3
        test      edx, edx                                      ;530.3
        je        $B8$12        ; Prob 78%                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$22:                         ; Preds $B8$21                  ; Infreq
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$34:                         ; Preds $B8$22                  ; Infreq
        add       esp, 8                                        ;530.3
        jmp       $B8$12        ; Prob 100%                     ;530.3
                                ; LOE ebx ebp esi edi
$B8$23:                         ; Preds $B8$4                   ; Infreq
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$35:                         ; Preds $B8$23                  ; Infreq
        add       esp, 8                                        ;530.3
        jmp       $B8$12        ; Prob 100%                     ;530.3
                                ; LOE ebx ebp esi edi
$B8$24:                         ; Preds $B8$14                  ; Infreq
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;530.3
        push      DWORD PTR ?curr_out@@3PADA                    ;530.3
        call      _sprintf                                      ;530.3
                                ; LOE ebx ebp esi edi
$B8$36:                         ; Preds $B8$24                  ; Infreq
        add       esp, 8                                        ;530.3
        jmp       $B8$15        ; Prob 100%                     ;530.3
                                ; LOE ebx ebp esi edi
$B8$25:                         ; Preds $B8$28                  ; Infreq
$LN216:
        push      524                                           ;524.2
        push      OFFSET FLAT: ??_C@_0N@A@?4?2z80toC?4cpp?$AA@  ;524.2
        push      OFFSET FLAT: ??_C@_01A@q?$AA@                 ;524.2
        call      __assert                                      ;524.2
                                ; LOE ebx ebp esi edi
$B8$37:                         ; Preds $B8$25                  ; Infreq
        add       esp, 12                                       ;524.2
        jmp       $B8$2         ; Prob 100%                     ;524.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?process_label@@YAPADPAD@Z ENDP
.LN?process_label@@YAPADPAD@Z:
;?process_label@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_label@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_data@@YAPADPAD@Z
; -- Begin  ?process_data@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_data@@YAPADPAD@Z

?process_data@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 16 + esp
$B9$1:                          ; Preds $B9$0

;;; {

$LN217:
        push      edi                                           ;547.1
        push      esi                                           ;547.1
        push      ebx                                           ;547.1
$LN218:
        mov       edi, DWORD PTR [esp+16]                       ;546.7
$LN219:

;;; 	char *q;
;;; 
;;; 	q = strchr(p, ':');

        push      58                                            ;550.16
        push      edi                                           ;550.16
$LN220:
        call      _strchr                                       ;550.6
                                ; LOE eax ebp edi
$B9$7:                          ; Preds $B9$1
        add       esp, 8                                        ;550.6
        mov       ebx, eax                                      ;550.6
$LN221:

;;; 	assert(q);

        test      ebx, ebx                                      ;551.2
        je        $B9$4         ; Prob 4%                       ;551.2
                                ; LOE ebx ebp edi
$B9$2:                          ; Preds $B9$8 $B9$7
$LN222:

;;; 	*q = '\0';

        mov       BYTE PTR [ebx], 0                             ;552.2
$LN223:

;;; 
;;; 	strcpy(curr_label, p);

        mov       esi, OFFSET FLAT: ?curr_label@@3PADA          ;554.2
$L8:                                                            ;554.2
        mov       dl, BYTE PTR [edi]                            ;554.2
        add       edi, 1                                        ;554.2
        mov       BYTE PTR [esi], dl                            ;554.2
        add       esi, 1                                        ;554.2
        test      dl, dl                                        ;554.2
        jne       $L8           ; Prob 50%                      ;554.2
                                ; LOE ebx ebp
$B9$3:                          ; Preds $B9$2
$LN224:

;;; 	array = 0;

        mov       DWORD PTR ?array@@3HA, 0                      ;555.2
$LN225:

;;; //	newlabel = 1;
;;; return q+1;

        add       ebx, 1                                        ;557.8
        mov       eax, ebx                                      ;557.8
        pop       ebx                                           ;557.8
        pop       esi                                           ;557.8
        pop       edi                                           ;557.8
        ret                                                     ;557.8
                                ; LOE
$B9$4:                          ; Preds $B9$7                   ; Infreq
$LN226:
        push      551                                           ;551.2
        push      OFFSET FLAT: ??_C@_0N@A@?4?2z80toC?4cpp?$AA@  ;551.2
        push      OFFSET FLAT: ??_C@_01A@q?$AA@                 ;551.2
        call      __assert                                      ;551.2
                                ; LOE ebx ebp edi
$B9$8:                          ; Preds $B9$4                   ; Infreq
        add       esp, 12                                       ;551.2
        jmp       $B9$2         ; Prob 100%                     ;551.2
        ALIGN     4
                                ; LOE ebx ebp edi
; mark_end;
?process_data@@YAPADPAD@Z ENDP
.LN?process_data@@YAPADPAD@Z:
;?process_data@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_data@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_subr@@YAPADPAD@Z
; -- Begin  ?process_subr@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_subr@@YAPADPAD@Z

?process_subr@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): 12 + esp
$B10$1:                         ; Preds $B10$0

;;; {

$LN227:
        push      edi                                           ;565.1
        push      ebp                                           ;565.1
$LN228:
        mov       ebp, DWORD PTR [esp+12]                       ;564.7
$LN229:

;;; 	char *q;
;;; 
;;; 	change_state(STATE_SUB);

        mov       eax, DWORD PTR ?state@@3HA                    ;568.2
        cmp       eax, 4                                        ;568.2
        je        $B10$12       ; Prob 50%                      ;568.2
                                ; LOE eax ebx ebp esi
$B10$2:                         ; Preds $B10$1
        je        $B10$21       ; Prob 16%                      ;568.2
                                ; LOE eax ebx ebp esi
$B10$3:                         ; Preds $B10$2
        cmp       eax, 1                                        ;568.2
        je        $B10$19       ; Prob 20%                      ;568.2
                                ; LOE eax ebx ebp esi
$B10$4:                         ; Preds $B10$3
        cmp       eax, 2                                        ;568.2
        je        $B10$8        ; Prob 25%                      ;568.2
                                ; LOE eax ebx ebp esi
$B10$5:                         ; Preds $B10$4
        cmp       eax, 3                                        ;568.2
        jne       $B10$10       ; Prob 67%                      ;568.2
                                ; LOE ebx ebp esi
$B10$6:                         ; Preds $B10$5
        mov       eax, DWORD PTR ?array@@3HA                    ;568.2
        test      eax, eax                                      ;568.2
        je        $B10$10       ; Prob 78%                      ;568.2
                                ; LOE ebx ebp esi
$B10$7:                         ; Preds $B10$6
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$26:                        ; Preds $B10$7
        add       esp, 8                                        ;568.2
        jmp       $B10$10       ; Prob 100%                     ;568.2
                                ; LOE ebx ebp esi
$B10$8:                         ; Preds $B10$4
        mov       eax, DWORD PTR ?array@@3HA                    ;568.2
        test      eax, eax                                      ;568.2
        je        $B10$10       ; Prob 78%                      ;568.2
                                ; LOE ebx ebp esi
$B10$9:                         ; Preds $B10$8
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$27:                        ; Preds $B10$9
        add       esp, 8                                        ;568.2
                                ; LOE ebx ebp esi
$B10$10:                        ; Preds $B10$32 $B10$31 $B10$27 $B10$26 $B10$5
                                ;       $B10$8 $B10$6 $B10$19
        push      OFFSET FLAT: ??_C@_01A@?6?$AA@                ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$28:                        ; Preds $B10$10
        add       esp, 8                                        ;568.2
                                ; LOE ebx ebp esi
$B10$11:                        ; Preds $B10$28
        mov       eax, DWORD PTR ?state@@3HA                    ;568.2
        mov       DWORD PTR ?state@@3HA, 4                      ;568.2
        mov       DWORD PTR ?last_state@@3HA, eax               ;568.2
        jmp       $B10$13       ; Prob 100%                     ;568.2
                                ; LOE ebx ebp esi
$B10$12:                        ; Preds $B10$1
        je        $B10$23       ; Prob 5%                       ;568.2
                                ; LOE ebx ebp esi
$B10$13:                        ; Preds $B10$34 $B10$11 $B10$12
$LN230:

;;; 
;;; 	q = strchr(p, ':');

        push      58                                            ;570.16
        push      ebp                                           ;570.16
$LN231:
        call      _strchr                                       ;570.6
                                ; LOE eax ebx ebp esi
$B10$29:                        ; Preds $B10$13
        add       esp, 8                                        ;570.6
        mov       edi, eax                                      ;570.6
$LN232:

;;; 	assert(q);

        test      edi, edi                                      ;571.2
        je        $B10$22       ; Prob 4%                       ;571.2
                                ; LOE ebx ebp esi edi
$B10$14:                        ; Preds $B10$33 $B10$29
$LN233:

;;; 	*q = '\0';

        mov       BYTE PTR [edi], 0                             ;572.2
$LN234:

;;; 
;;; 	sprintf(curr_out, "//--------------------------------------------------------------------------------------\n");

        push      OFFSET FLAT: ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@ ;574.20
        push      DWORD PTR ?curr_out@@3PADA                    ;574.20
$LN235:
        call      _sprintf                                      ;574.2
                                ; LOE ebx ebp esi edi
$B10$15:                        ; Preds $B10$14
$LN236:

;;; 	sprintf(curr_out, "//\n");

        push      OFFSET FLAT: ??_C@_03A@?1?1?6?$AA@            ;575.20
        push      DWORD PTR ?curr_out@@3PADA                    ;575.20
$LN237:
        call      _sprintf                                      ;575.2
                                ; LOE ebx ebp esi edi
$B10$16:                        ; Preds $B10$15
$LN238:

;;; 	sprintf(curr_out, "//--------------------------------------------------------------------------------------\n");

        push      OFFSET FLAT: ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@ ;576.20
        push      DWORD PTR ?curr_out@@3PADA                    ;576.20
$LN239:
        call      _sprintf                                      ;576.2
                                ; LOE ebx ebp esi edi
$B10$17:                        ; Preds $B10$16
$LN240:
        push      ebp                                           ;565.1
        push      OFFSET FLAT: ??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@ ;565.1
        push      DWORD PTR ?curr_out@@3PADA                    ;565.1
$LN241:

;;; 	sprintf(curr_out, "void _%s()\n{\n", p);

        call      _sprintf                                      ;577.2
                                ; LOE ebx esi edi
$B10$18:                        ; Preds $B10$17
$LN242:

;;; 
;;; 	p = q+1;

        add       edi, 1                                        ;579.6
$LN243:
        mov       eax, edi                                      ;579.2
$LN244:

;;; return p;

        add       esp, 36                                       ;580.8
        pop       ebp                                           ;580.8
        pop       edi                                           ;580.8
        ret                                                     ;580.8
                                ; LOE
$B10$19:                        ; Preds $B10$3                  ; Infreq
$LN245:
        mov       eax, DWORD PTR ?array@@3HA                    ;568.2
        test      eax, eax                                      ;568.2
        je        $B10$10       ; Prob 78%                      ;568.2
                                ; LOE ebx ebp esi
$B10$20:                        ; Preds $B10$19                 ; Infreq
        push      OFFSET FLAT: ??_C@_03A@?$HN?$DL?6?$AA@        ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$31:                        ; Preds $B10$20                 ; Infreq
        add       esp, 8                                        ;568.2
        jmp       $B10$10       ; Prob 100%                     ;568.2
                                ; LOE ebx ebp esi
$B10$21:                        ; Preds $B10$2                  ; Infreq
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$32:                        ; Preds $B10$21                 ; Infreq
        add       esp, 8                                        ;568.2
        jmp       $B10$10       ; Prob 100%                     ;568.2
                                ; LOE ebx ebp esi
$B10$22:                        ; Preds $B10$29                 ; Infreq
$LN246:
        push      571                                           ;571.2
        push      OFFSET FLAT: ??_C@_0N@A@?4?2z80toC?4cpp?$AA@  ;571.2
        push      OFFSET FLAT: ??_C@_01A@q?$AA@                 ;571.2
        call      __assert                                      ;571.2
                                ; LOE ebx ebp esi edi
$B10$33:                        ; Preds $B10$22                 ; Infreq
        add       esp, 12                                       ;571.2
        jmp       $B10$14       ; Prob 100%                     ;571.2
                                ; LOE ebx ebp esi edi
$B10$23:                        ; Preds $B10$12                 ; Infreq
$LN247:
        push      OFFSET FLAT: ??_C@_0L@A@return?$DL?6?$HN?6?$AA@ ;568.2
        push      DWORD PTR ?curr_out@@3PADA                    ;568.2
        call      _sprintf                                      ;568.2
                                ; LOE ebx ebp esi
$B10$34:                        ; Preds $B10$23                 ; Infreq
        add       esp, 8                                        ;568.2
        jmp       $B10$13       ; Prob 100%                     ;568.2
        ALIGN     4
                                ; LOE ebx ebp esi
; mark_end;
?process_subr@@YAPADPAD@Z ENDP
.LN?process_subr@@YAPADPAD@Z:
;?process_subr@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_subr@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?getretcallflags@@YAXPADH@Z
; -- Begin  ?getretcallflags@@YAXPADH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?getretcallflags@@YAXPADH@Z

?getretcallflags@@YAXPADH@Z	PROC NEAR
; parameter 1(p): 268 + esp
; parameter 2(is_call): 272 + esp
$B11$1:                         ; Preds $B11$0

;;; {

$LN248:
        push      edi                                           ;759.1
        push      esi                                           ;759.1
        sub       esp, 256                                      ;759.1
$LN249:
        mov       edi, DWORD PTR [esp+268]                      ;758.6
$LN250:

;;; 	char flags[256];
;;; 	char *q;
;;; 
;;; 	if (!isalpha(*p))

        movsx     eax, BYTE PTR [edi]                           ;763.16
        push      eax                                           ;763.16
$LN251:
        call      _isalpha                                      ;763.7
                                ; LOE eax ebx ebp edi
$B11$17:                        ; Preds $B11$1
        pop       ecx                                           ;763.7
                                ; LOE eax ebx ebp edi
$B11$2:                         ; Preds $B11$17
$LN252:
        test      eax, eax                                      ;763.2
        jne       $B11$4        ; Prob 43%                      ;763.2
                                ; LOE ebx ebp edi
$B11$3:                         ; Preds $B11$2
$LN253:

;;; 		return;

        add       esp, 256                                      ;764.3
        pop       esi                                           ;764.3
        pop       edi                                           ;764.3
        ret                                                     ;764.3
                                ; LOE
$B11$4:                         ; Preds $B11$2
$LN254:

;;; 
;;; 	strcpy(flags, p);

        lea       esi, DWORD PTR [esp]                          ;766.2
$L9:                                                            ;766.2
        mov       dl, BYTE PTR [edi]                            ;766.2
        add       edi, 1                                        ;766.2
        mov       BYTE PTR [esi], dl                            ;766.2
        add       esi, 1                                        ;766.2
        test      dl, dl                                        ;766.2
        jne       $L9           ; Prob 50%                      ;766.2
                                ; LOE ebx ebp
$B11$5:                         ; Preds $B11$4
$LN255:

;;; 	_strupr(flags);

        lea       eax, DWORD PTR [esp]                          ;767.10
        push      eax                                           ;767.10
$LN256:
        call      __strupr                                      ;767.2
                                ; LOE ebx ebp
$B11$18:                        ; Preds $B11$5
        pop       ecx                                           ;767.2
                                ; LOE ebx ebp
$B11$6:                         ; Preds $B11$18
$LN257:

;;; 
;;; 	if (is_call)

        mov       eax, DWORD PTR [esp+272]                      ;769.2
        test      eax, eax                                      ;769.2
        je        $B11$9        ; Prob 22%                      ;769.2
                                ; LOE ebx ebp
$B11$7:                         ; Preds $B11$6
$LN258:

;;; 	{
;;; 		q = strchr(flags, ',');

        lea       eax, DWORD PTR [esp]                          ;771.14
$LN259:
        push      44                                            ;771.21
        push      eax                                           ;771.21
$LN260:
        call      _strchr                                       ;771.7
                                ; LOE eax ebx ebp
$B11$19:                        ; Preds $B11$7
        add       esp, 8                                        ;771.7
$LN261:

;;; 		if (!q)

        test      eax, eax                                      ;772.3
        je        $B11$12       ; Prob 5%                       ;772.3
                                ; LOE eax ebx ebp
$B11$8:                         ; Preds $B11$19
$LN262:

;;; 			return;
;;; 		*q = '\0';

        mov       BYTE PTR [eax], 0                             ;774.3
                                ; LOE ebx ebp
$B11$9:                         ; Preds $B11$8 $B11$6
$LN263:

;;; 	}
;;; 
;;; #ifndef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();\n");

        push      OFFSET FLAT: ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@ ;778.20
        push      DWORD PTR ?curr_out@@3PADA                    ;778.20
$LN264:
        call      _sprintf                                      ;778.2
                                ; LOE ebx ebp
$B11$20:                        ; Preds $B11$9
        add       esp, 8                                        ;778.2
                                ; LOE ebx ebp
$B11$10:                        ; Preds $B11$20
$LN265:

;;; #endif
;;; 
;;; 	if (flags[0] == 'N')

        movsx     eax, BYTE PTR [esp]                           ;781.6
$LN266:
        cmp       eax, 78                                       ;781.2
        je        $B11$13       ; Prob 16%                      ;781.2
                                ; LOE ebx ebp
$B11$11:                        ; Preds $B11$10
$LN267:

;;; 	{
;;; 		sprintf(curr_out, 
;;; 			"\tif (!(regs.f & FLAGS_%sF))\n"
;;; 			"\t\t", flags+1);
;;; 	}
;;; 	else
;;; 	{
;;; 		sprintf(curr_out, 
;;; 			"\tif (regs.f & FLAGS_%sF)\n"
;;; 			"\t\t", flags);

        lea       eax, DWORD PTR [esp]                          ;791.12
        push      eax                                           ;791.12
        push      OFFSET FLAT: ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@ ;791.12
        push      DWORD PTR ?curr_out@@3PADA                    ;791.12
$LN268:
        call      _sprintf                                      ;789.3
                                ; LOE ebx ebp
$B11$21:                        ; Preds $B11$11
        add       esp, 12                                       ;789.3
                                ; LOE ebx ebp
$B11$12:                        ; Preds $B11$21 $B11$19
$LN269:

;;; 	}
;;; return;

        add       esp, 256                                      ;793.1
        pop       esi                                           ;793.1
        pop       edi                                           ;793.1
        ret                                                     ;793.1
                                ; LOE
$B11$13:                        ; Preds $B11$10                 ; Infreq
$LN270:
        lea       eax, DWORD PTR [esp+1]                        ;783.3
        push      eax                                           ;783.3
        push      OFFSET FLAT: ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@ ;783.3
        push      DWORD PTR ?curr_out@@3PADA                    ;783.3
        call      _sprintf                                      ;783.3
                                ; LOE ebx ebp
$B11$22:                        ; Preds $B11$13                 ; Infreq
        add       esp, 12                                       ;783.3
        add       esp, 256                                      ;783.3
        pop       esi                                           ;783.3
        pop       edi                                           ;783.3
        ret                                                     ;783.3
        ALIGN     4
                                ; LOE ebx ebp
; mark_end;
?getretcallflags@@YAXPADH@Z ENDP
.LN?getretcallflags@@YAXPADH@Z:
;?getretcallflags@@YAXPADH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?getretcallflags@@YAXPADH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ld@@YAXPAD@Z
; -- Begin  ?process_ld@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ld@@YAXPAD@Z

?process_ld@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 16 + esp
$B12$1:                         ; Preds $B12$0

;;; {

$LN271:
        push      edi                                           ;800.1
        push      esi                                           ;800.1
        push      esi                                           ;800.1
$LN272:
        mov       edi, DWORD PTR [esp+16]                       ;799.6
$LN273:

;;; 	char *dst;
;;; 	char *src;
;;; 	char *q;
;;; 
;;; 	q = strchr(p, ',');

        push      44                                            ;805.16
        push      edi                                           ;805.16
$LN274:
        call      _strchr                                       ;805.6
                                ; LOE eax ebx ebp edi
$B12$9:                         ; Preds $B12$1
        add       esp, 8                                        ;805.6
        mov       esi, eax                                      ;805.6
$LN275:

;;; 	assert(q);

        test      esi, esi                                      ;806.2
        je        $B12$6        ; Prob 4%                       ;806.2
                                ; LOE ebx ebp esi edi
$B12$2:                         ; Preds $B12$13 $B12$9
$LN276:

;;; 	*q = '\0';

        mov       BYTE PTR [esi], 0                             ;807.2
$LN277:

;;; 	dst = get_dst(p);

        mov       eax, edi                                      ;808.8
        call      ?get_dst$@@YAPADPAD@Z                         ;808.8
                                ; LOE eax ebx ebp esi
$B12$10:                        ; Preds $B12$2
        mov       edi, eax                                      ;808.8
                                ; LOE ebx ebp esi edi
$B12$3:                         ; Preds $B12$10
$LN278:

;;; 	p = q+1;

        add       esi, 1                                        ;809.6
$LN279:

;;; 	src = get_src(p);

        mov       eax, esi                                      ;810.8
        call      ?get_src$@@YAPADPAD@Z                         ;810.8
                                ; LOE eax ebx ebp edi
$B12$4:                         ; Preds $B12$3
        push      eax                                           ;810.8
        push      edi                                           ;810.8
        push      OFFSET FLAT: ??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@ ;810.8
        push      DWORD PTR ?curr_out@@3PADA                    ;810.8
$LN280:

;;; 
;;; 	sprintf(curr_out, "\t%s = %s;", dst, src);

        call      _sprintf                                      ;812.2
                                ; LOE ebx ebp
$B12$5:                         ; Preds $B12$4
$LN281:

;;; 
;;; return;

        add       esp, 20                                       ;814.1
        pop       esi                                           ;814.1
        pop       edi                                           ;814.1
        ret                                                     ;814.1
                                ; LOE
$B12$6:                         ; Preds $B12$9                  ; Infreq
$LN282:
        push      806                                           ;806.2
        push      OFFSET FLAT: ??_C@_0N@A@?4?2z80toC?4cpp?$AA@  ;806.2
        push      OFFSET FLAT: ??_C@_01A@q?$AA@                 ;806.2
        call      __assert                                      ;806.2
                                ; LOE ebx ebp esi edi
$B12$13:                        ; Preds $B12$6                  ; Infreq
        add       esp, 12                                       ;806.2
        jmp       $B12$2        ; Prob 100%                     ;806.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?process_ld@@YAXPAD@Z ENDP
.LN?process_ld@@YAXPAD@Z:
;?process_ld@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ld@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_dst@@YAPADPAD@Z
; -- Begin  ?get_dst@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_dst@@YAPADPAD@Z

?get_dst@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): eax
$B13$1:                         ; Preds $B13$0

;;; {

$LN283:
        mov       eax, DWORD PTR [esp+4]                        ;722.1
	PUBLIC   ?get_dst$@@YAPADPAD@Z
?get_dst$@@YAPADPAD@Z::                                         ;
        sub       esp, 8                                        ;722.1
$LN284:

;;; return get_reg(p, reg_dst_wks);

        mov       edx, OFFSET FLAT: ?reg_dst_wks@@3PADA         ;723.8
        call      ?get_reg$@@YAPADPAD0@Z                        ;723.8
                                ; LOE eax ebx ebp esi edi
$B13$2:                         ; Preds $B13$1
        add       esp, 8                                        ;723.8
        ret                                                     ;723.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_dst@@YAPADPAD@Z ENDP
.LN?get_dst@@YAPADPAD@Z:
;?get_dst@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_dst@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_reg@@YAPADPAD0@Z
; -- Begin  ?get_reg@@YAPADPAD0@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_reg@@YAPADPAD0@Z

?get_reg@@YAPADPAD0@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(dest): edx
$B14$1:                         ; Preds $B14$0

;;; {

$LN285:
        mov       eax, DWORD PTR [esp+4]                        ;637.1
        mov       edx, DWORD PTR [esp+8]                        ;637.1
	PUBLIC   ?get_reg$@@YAPADPAD0@Z
?get_reg$@@YAPADPAD0@Z::                                        ;
        push      edi                                           ;637.1
        push      esi                                           ;637.1
        push      ebp                                           ;637.1
        push      ebx                                           ;637.1
        push      esi                                           ;637.1
        mov       ebp, edx                                      ;637.1
        mov       edi, eax                                      ;637.1
$LN286:

;;; 	int dst;
;;; 	char *reg;
;;; 
;;; 	dst = 0;
;;; 	if (p[0] == '(')

        movsx     ecx, BYTE PTR [edi]                           ;642.6
$LN287:
        cmp       ecx, 40                                       ;642.2
        je        $B14$31       ; Prob 16%                      ;642.2
                                ; LOE ebp edi
$B14$2:                         ; Preds $B14$1
        xor       ebx, ebx                                      ;
                                ; LOE ebx ebp edi
$B14$3:                         ; Preds $B14$31 $B14$2
$LN288:

;;; 	{
;;; 		p++;
;;; 		dst = 1;
;;; 	}
;;; 
;;; 	reg = find_reg(p);

        mov       eax, edi                                      ;648.8
        call      ?find_reg$@@YAPADPAD@Z                        ;648.8
                                ; LOE eax ebx ebp edi
$B14$34:                        ; Preds $B14$3
$LN289:

;;; 	if (reg)

        test      eax, eax                                      ;649.2
        je        $B14$8        ; Prob 4%                       ;649.2
                                ; LOE eax ebx ebp edi
$B14$4:                         ; Preds $B14$34
$LN290:

;;; 	{
;;; 		if (dst)

        test      ebx, ebx                                      ;651.3
        je        $B14$6        ; Prob 50%                      ;651.3
                                ; LOE eax ebp
$B14$5:                         ; Preds $B14$4
$LN291:
        push      eax                                           ;648.8
        push      OFFSET FLAT: ??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@ ;648.8
        push      ebp                                           ;648.8
$LN292:

;;; 		{
;;; 			sprintf(dest, "memory[%s]", reg);

        call      _sprintf                                      ;653.4
                                ; LOE ebp
$B14$35:                        ; Preds $B14$5
        add       esp, 12                                       ;653.4
        jmp       $B14$7        ; Prob 100%                     ;653.4
                                ; LOE ebp
$B14$6:                         ; Preds $B14$4
$LN293:
        push      eax                                           ;648.8
        push      OFFSET FLAT: ??_C@_02A@?$CFs?$AA@             ;648.8
        push      ebp                                           ;648.8
$LN294:

;;; 		}
;;; 		else
;;; 		{
;;; 			sprintf(dest, "%s", reg);

        call      _sprintf                                      ;657.4
                                ; LOE ebp
$B14$36:                        ; Preds $B14$6
        add       esp, 12                                       ;657.4
                                ; LOE ebp
$B14$7:                         ; Preds $B14$26 $B14$46 $B14$43 $B14$42 $B14$40
                                ;       $B14$36 $B14$35 $B14$28 $B14$22
$LN295:
        mov       eax, ebp                                      ;637.1
$LN296:

;;; 		}
;;; 	}
;;; 	else
;;; 	{
;;; 		int x, l, n;
;;; 		int fecked = 0;
;;; 
;;; 		strcpy(dest, p);
;;; 		if (dst)
;;; 		{
;;; 			l = strlen(dest);
;;; 			dest[--l] = '\0';
;;; 		}
;;; 		
;;; 		l = strlen(dest);
;;; 		for (x = 0; x < l; x++)
;;; 		{
;;; 			if (!isxdigit(dest[x]) && dest[x] != 'h')
;;; 			{
;;; 				fecked = 1;
;;; 				break;
;;; 			}
;;; 		}
;;; 		if (!fecked)
;;; 		{
;;; 			l = strlen(dest);
;;; 			if (dest[l-1] == 'h')
;;; 			{
;;; 				dest[l-1] = '\0';
;;; 				n = strtoul(dest, NULL, 16);
;;; 				sprintf(dest, "0x%x", n);
;;; 			}
;;; 			
;;; 		}
;;; 		else
;;; 		{
;;; 			//ok, do we have a sum
;;; 			l = strlen(dest);
;;; 			if (dest[l-1] == 'h')
;;; 			{
;;; 				for (x = l-2; x > 0; x--)
;;; 				{
;;; 					if (!isxdigit(dest[x]))
;;; 					{
;;; 						//what is it?
;;; 
;;; 						if (dest[x] == '+')
;;; 						{
;;; 							dest[l-1] = '\0';
;;; 							n = strtoul(dest+x+1, NULL, 16);
;;; 							sprintf(dest+x+1,"0x%x", n);
;;; 						}
;;; 
;;; 						break;
;;; 					}
;;; 				}
;;; 			}
;;; 		}
;;; 	}
;;; 
;;; return dest;

        pop       ecx                                           ;718.8
        pop       ebx                                           ;718.8
        pop       ebp                                           ;718.8
        pop       esi                                           ;718.8
        pop       edi                                           ;718.8
        ret                                                     ;718.8
                                ; LOE
$B14$8:                         ; Preds $B14$34                 ; Infreq
$LN297:
        mov       esi, ebp                                      ;665.3
$L10:                                                           ;665.3
        mov       dl, BYTE PTR [edi]                            ;665.3
        add       edi, 1                                        ;665.3
        mov       BYTE PTR [esi], dl                            ;665.3
        add       esi, 1                                        ;665.3
        test      dl, dl                                        ;665.3
        jne       $L10          ; Prob 50%                      ;665.3
                                ; LOE ebx ebp
$B14$9:                         ; Preds $B14$8                  ; Infreq
$LN298:
        test      ebx, ebx                                      ;666.3
        je        $B14$11       ; Prob 50%                      ;666.3
                                ; LOE ebp
$B14$10:                        ; Preds $B14$9                  ; Infreq
$LN299:
        mov       edi, ebp                                      ;668.8
        xor       eax, eax                                      ;668.8
        mov       dh, BYTE PTR [edi]                            ;668.8
        mov       ecx, edi                                      ;668.8
        test      dh, dh                                        ;668.8
        je        $L11          ; Prob 50%                      ;668.8
$L12:                                                           ;
        add       ecx, 1                                        ;668.8
        add       eax, 1                                        ;668.8
        mov       dl, BYTE PTR [ecx]                            ;668.8
        test      dl, dl                                        ;668.8
        jne       $L12          ; Prob 50%                      ;668.8
$L11:                                                           ;
                                ; LOE eax ebp
$B14$37:                        ; Preds $B14$10                 ; Infreq
$LN300:
        mov       BYTE PTR [eax+ebp-1], 0                       ;669.4
                                ; LOE ebp
$B14$11:                        ; Preds $B14$37 $B14$9          ; Infreq
$LN301:
        mov       edi, ebp                                      ;672.7
        xor       eax, eax                                      ;672.7
        mov       dh, BYTE PTR [edi]                            ;672.7
        mov       ecx, edi                                      ;672.7
        test      dh, dh                                        ;672.7
        je        $L13          ; Prob 50%                      ;672.7
$L14:                                                           ;
        add       ecx, 1                                        ;672.7
        add       eax, 1                                        ;672.7
        mov       dl, BYTE PTR [ecx]                            ;672.7
        test      dl, dl                                        ;672.7
        jne       $L14          ; Prob 50%                      ;672.7
$L13:                                                           ;
                                ; LOE eax ebp
$B14$38:                        ; Preds $B14$11                 ; Infreq
        mov       esi, eax                                      ;672.7
$LN302:
        test      esi, esi                                      ;673.3
        jle       $B14$18       ; Prob 2%                       ;673.3
                                ; LOE ebp esi
$B14$12:                        ; Preds $B14$38                 ; Infreq
        xor       ebx, ebx                                      ;
        
                                ; LOE ebx ebp esi
$B14$13:                        ; Preds $B14$16 $B14$12         ; Infreq
$LN303:
        movsx     ecx, BYTE PTR [ebx+ebp]                       ;675.18
        push      ecx                                           ;675.18
$LN304:
        call      _isxdigit                                     ;675.9
                                ; LOE eax ebx ebp esi
$B14$39:                        ; Preds $B14$13                 ; Infreq
        pop       ecx                                           ;675.9
                                ; LOE eax ebx ebp esi
$B14$14:                        ; Preds $B14$39                 ; Infreq
$LN305:
        test      eax, eax                                      ;675.4
        jne       $B14$16       ; Prob 50%                      ;675.4
                                ; LOE ebx ebp esi
$B14$15:                        ; Preds $B14$14                 ; Infreq
$LN306:
        movsx     ecx, BYTE PTR [ebx+ebp]                       ;675.30
$LN307:
        cmp       ecx, 104                                      ;675.4
        jne       $B14$21       ; Prob 10%                      ;675.4
                                ; LOE ebx ebp esi
$B14$16:                        ; Preds $B14$15 $B14$14         ; Infreq
$LN308:
        add       ebx, 1                                        ;673.22
$LN309:
        cmp       ebx, esi                                      ;673.3
        jl        $B14$13       ; Prob 90%                      ;673.3
                                ; LOE ebx ebp esi
$B14$18:                        ; Preds $B14$16 $B14$38         ; Infreq
$LN310:
        mov       edi, ebp                                      ;683.8
        xor       eax, eax                                      ;683.8
        mov       dh, BYTE PTR [edi]                            ;683.8
        mov       ecx, edi                                      ;683.8
        test      dh, dh                                        ;683.8
        je        $L15          ; Prob 50%                      ;683.8
$L16:                                                           ;
        add       ecx, 1                                        ;683.8
        add       eax, 1                                        ;683.8
        mov       dl, BYTE PTR [ecx]                            ;683.8
        test      dl, dl                                        ;683.8
        jne       $L16          ; Prob 50%                      ;683.8
$L15:                                                           ;
                                ; LOE eax ebp
$B14$40:                        ; Preds $B14$18                 ; Infreq
$LN311:
        movsx     ecx, BYTE PTR [eax+ebp-1]                     ;684.8
$LN312:
        cmp       ecx, 104                                      ;684.4
        jne       $B14$7        ; Prob 95%                      ;684.4
                                ; LOE eax ebp
$B14$19:                        ; Preds $B14$40                 ; Infreq
$LN313:
        push      16                                            ;687.29
$LN314:
        xor       ecx, ecx                                      ;686.5
        mov       BYTE PTR [eax+ebp-1], cl                      ;686.5
$LN315:
        push      ecx                                           ;687.29
        push      ebp                                           ;687.29
$LN316:
        call      _strtoul                                      ;687.9
                                ; LOE eax ebp
$B14$20:                        ; Preds $B14$19                 ; Infreq
        push      eax                                           ;687.9
        push      OFFSET FLAT: ??_C@_04A@0x?$CFx?$AA@           ;687.9
        push      ebp                                           ;687.9
$LN317:
        call      _sprintf                                      ;688.5
                                ; LOE ebp
$B14$42:                        ; Preds $B14$20                 ; Infreq
        add       esp, 24                                       ;688.5
        jmp       $B14$7        ; Prob 100%                     ;688.5
                                ; LOE ebp
$B14$21:                        ; Preds $B14$15                 ; Infreq
$LN318:
        mov       edi, ebp                                      ;695.8
        xor       eax, eax                                      ;695.8
        mov       dh, BYTE PTR [edi]                            ;695.8
        mov       ecx, edi                                      ;695.8
        test      dh, dh                                        ;695.8
        je        $L17          ; Prob 50%                      ;695.8
$L18:                                                           ;
        add       ecx, 1                                        ;695.8
        add       eax, 1                                        ;695.8
        mov       dl, BYTE PTR [ecx]                            ;695.8
        test      dl, dl                                        ;695.8
        jne       $L18          ; Prob 50%                      ;695.8
$L17:                                                           ;
                                ; LOE eax ebp
$B14$43:                        ; Preds $B14$21                 ; Infreq
        mov       esi, eax                                      ;695.8
$LN319:
        movsx     ecx, BYTE PTR [esi+ebp-1]                     ;696.8
$LN320:
        cmp       ecx, 104                                      ;696.4
        jne       $B14$7        ; Prob 84%                      ;696.4
                                ; LOE ebp esi
$B14$22:                        ; Preds $B14$43                 ; Infreq
$LN321:
        lea       ebx, DWORD PTR [esi-2]                        ;698.16
$LN322:
        test      ebx, ebx                                      ;698.5
        jle       $B14$7        ; Prob 2%                       ;698.5
        
                                ; LOE ebx ebp esi
$B14$24:                        ; Preds $B14$22 $B14$26         ; Infreq
$LN323:
        lea       edi, DWORD PTR [ebp+ebx]                      ;700.20
        movsx     ecx, BYTE PTR [edi]                           ;700.20
        push      ecx                                           ;700.20
$LN324:
        call      _isxdigit                                     ;700.11
                                ; LOE eax ebx ebp esi edi
$B14$44:                        ; Preds $B14$24                 ; Infreq
        pop       ecx                                           ;700.11
                                ; LOE eax ebx ebp esi edi
$B14$25:                        ; Preds $B14$44                 ; Infreq
$LN325:
        test      eax, eax                                      ;700.6
        je        $B14$28       ; Prob 10%                      ;700.6
                                ; LOE ebx ebp esi edi
$B14$26:                        ; Preds $B14$25                 ; Infreq
$LN326:
        add       ebx, -1                                       ;698.26
$LN327:
        test      ebx, ebx                                      ;698.5
        jg        $B14$24       ; Prob 90%                      ;698.5
        jmp       $B14$7        ; Prob 100%                     ;698.5
        ALIGN     4
                                ; LOE ebx ebp esi
$B14$28:                        ; Preds $B14$25                 ; Infreq
$LN328:
        movsx     ecx, BYTE PTR [ebx+ebp]                       ;704.11
$LN329:
        cmp       ecx, 43                                       ;704.7
        jne       $B14$7        ; Prob 95%                      ;704.7
                                ; LOE ebp esi edi
$B14$29:                        ; Preds $B14$28                 ; Infreq
$LN330:
        push      16                                            ;707.36
$LN331:
        xor       ecx, ecx                                      ;706.8
        mov       BYTE PTR [esi+ebp-1], cl                      ;706.8
$LN332:
        add       edi, 1                                        ;707.20
$LN333:
        push      ecx                                           ;707.36
        push      edi                                           ;707.36
$LN334:
        call      _strtoul                                      ;707.12
                                ; LOE eax ebp edi
$B14$30:                        ; Preds $B14$29                 ; Infreq
        push      eax                                           ;707.12
        push      OFFSET FLAT: ??_C@_04A@0x?$CFx?$AA@           ;707.12
        push      edi                                           ;707.12
$LN335:
        call      _sprintf                                      ;708.8
                                ; LOE ebp
$B14$46:                        ; Preds $B14$30                 ; Infreq
        add       esp, 24                                       ;708.8
        jmp       $B14$7        ; Prob 100%                     ;708.8
                                ; LOE ebp
$B14$31:                        ; Preds $B14$1                  ; Infreq
$LN336:
        add       edi, 1                                        ;644.3
$LN337:
        mov       ebx, 1                                        ;645.3
        jmp       $B14$3        ; Prob 100%                     ;645.3
        ALIGN     4
                                ; LOE ebx ebp edi
; mark_end;
?get_reg@@YAPADPAD0@Z ENDP
.LN?get_reg@@YAPADPAD0@Z:
;?get_reg@@YAPADPAD0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_reg@@YAPADPAD0@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?find_reg@@YAPADPAD@Z
; -- Begin  ?find_reg@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?find_reg@@YAPADPAD@Z

?find_reg@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): eax
$B15$1:                         ; Preds $B15$0

;;; {

$LN338:
        mov       eax, DWORD PTR [esp+4]                        ;618.1
	PUBLIC   ?find_reg$@@YAPADPAD@Z
?find_reg$@@YAPADPAD@Z::                                        ;
        push      edi                                           ;618.1
        push      esi                                           ;618.1
        push      ebx                                           ;618.1
        mov       edx, eax                                      ;618.1
$LN339:

;;; 	REG_THING *r = regs;
;;; 
;;; 	int len = strlen(p);
;;; 
;;; 	while (r->reg)

        mov       eax, DWORD PTR ?regs@@3PAUREG_THING@@A        ;623.9
$LN340:
        mov       ecx, OFFSET FLAT: ?regs@@3PAUREG_THING@@A     ;619.13
$LN341:
        test      eax, eax                                      ;623.2
        je        $B15$6        ; Prob 1%                       ;623.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B15$2:                         ; Preds $B15$1
        mov       ebx, edx                                      ;
        
                                ; LOE eax ecx ebx ebp
$B15$3:                         ; Preds $B15$4 $B15$2
$LN342:

;;; 	{
;;; 		//if (!strncmp(p, r->reg, strlen(r->reg)))
;;; 		if (!strcmp(p, r->reg))

        mov       edi, ebx                                      ;626.8
        mov       esi, eax                                      ;626.8
$L19:                                                           ;626.8
        mov       dl, BYTE PTR [edi]                            ;626.8
        cmp       dl, BYTE PTR [esi]                            ;626.8
        jne       $L21          ; Prob 50%                      ;626.8
        or        dl, dl                                        ;626.8
        je        $L20          ; Prob 50%                      ;626.8
        mov       dl, BYTE PTR [edi+1]                          ;626.8
        cmp       dl, BYTE PTR [esi+1]                          ;626.8
        jne       $L21          ; Prob 50%                      ;626.8
        add       edi, 2                                        ;626.8
        add       esi, 2                                        ;626.8
        or        dl, dl                                        ;626.8
        jne       $L19          ; Prob 50%                      ;626.8
$L20:                                                           ;
        xor       eax, eax                                      ;626.8
        jmp       $L22          ; Prob 100%                     ;626.8
$L21:                                                           ;
        sbb       eax, eax                                      ;626.8
        or        eax, 1                                        ;626.8
$L22:                                                           ;
                                ; LOE eax ecx ebx ebp
$B15$10:                        ; Preds $B15$3
$LN343:
        test      eax, eax                                      ;626.3
        je        $B15$7        ; Prob 4%                       ;626.3
                                ; LOE ecx ebx ebp
$B15$4:                         ; Preds $B15$10
$LN344:
        mov       eax, DWORD PTR [ecx+8]                        ;623.9
$LN345:

;;; 			return r->rep;
;;; 		r++;

        add       ecx, 8                                        ;628.3
$LN346:
        test      eax, eax                                      ;623.2
        jne       $B15$3        ; Prob 98%                      ;623.2
                                ; LOE eax ecx ebx ebp
$B15$6:                         ; Preds $B15$4 $B15$1
$LN347:

;;; 	}
;;; return NULL;

        xor       eax, eax                                      ;630.8
        pop       ebx                                           ;630.8
        pop       esi                                           ;630.8
        pop       edi                                           ;630.8
        ret                                                     ;630.8
                                ; LOE
$B15$7:                         ; Preds $B15$10                 ; Infreq
$LN348:
        mov       eax, DWORD PTR [ecx+4]                        ;627.11
        pop       ebx                                           ;627.11
        pop       esi                                           ;627.11
        pop       edi                                           ;627.11
        ret                                                     ;627.11
        ALIGN     4
                                ; LOE
; mark_end;
?find_reg@@YAPADPAD@Z ENDP
.LN?find_reg@@YAPADPAD@Z:
;?find_reg@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?find_reg@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_call@@YAXPAD@Z
; -- Begin  ?process_call@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_call@@YAXPAD@Z

?process_call@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 272 + esp
$B16$1:                         ; Preds $B16$0

;;; {

$LN349:
        push      edi                                           ;821.1
        push      esi                                           ;821.1
        push      ebp                                           ;821.1
        sub       esp, 256                                      ;821.1
$LN350:
        mov       ebp, DWORD PTR [esp+272]                      ;820.6
$LN351:

;;; //	fprintf(protoout, "void _%s(void);\n", p);
;;; 	getretcallflags(p, 1);

        movsx     eax, BYTE PTR [ebp]                           ;823.2
        push      eax                                           ;823.2
        call      _isalpha                                      ;823.2
                                ; LOE eax ebx ebp
$B16$14:                        ; Preds $B16$1
        pop       ecx                                           ;823.2
                                ; LOE eax ebx ebp
$B16$2:                         ; Preds $B16$14
        test      eax, eax                                      ;823.2
        je        $B16$9        ; Prob 57%                      ;823.2
                                ; LOE ebx ebp
$B16$3:                         ; Preds $B16$2
        lea       esi, DWORD PTR [esp]                          ;823.2
        mov       edi, ebp                                      ;823.2
$L23:                                                           ;823.2
        mov       dl, BYTE PTR [edi]                            ;823.2
        add       edi, 1                                        ;823.2
        mov       BYTE PTR [esi], dl                            ;823.2
        add       esi, 1                                        ;823.2
        test      dl, dl                                        ;823.2
        jne       $L23          ; Prob 50%                      ;823.2
                                ; LOE ebx ebp
$B16$4:                         ; Preds $B16$3
        lea       eax, DWORD PTR [esp]                          ;823.2
        push      eax                                           ;823.2
        call      __strupr                                      ;823.2
                                ; LOE ebx ebp
$B16$5:                         ; Preds $B16$4
        lea       eax, DWORD PTR [esp+4]                        ;823.2
        push      44                                            ;823.2
        push      eax                                           ;823.2
        call      _strchr                                       ;823.2
                                ; LOE eax ebx ebp
$B16$15:                        ; Preds $B16$5
        add       esp, 12                                       ;823.2
        test      eax, eax                                      ;823.2
        je        $B16$9        ; Prob 5%                       ;823.2
                                ; LOE eax ebx ebp
$B16$6:                         ; Preds $B16$15
        mov       BYTE PTR [eax], 0                             ;823.2
        push      OFFSET FLAT: ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@ ;823.2
        push      DWORD PTR ?curr_out@@3PADA                    ;823.2
        call      _sprintf                                      ;823.2
                                ; LOE ebx ebp
$B16$16:                        ; Preds $B16$6
        add       esp, 8                                        ;823.2
                                ; LOE ebx ebp
$B16$7:                         ; Preds $B16$16
        movsx     eax, BYTE PTR [esp]                           ;823.2
        cmp       eax, 78                                       ;823.2
        je        $B16$11       ; Prob 16%                      ;823.2
                                ; LOE ebx ebp
$B16$8:                         ; Preds $B16$7
        lea       eax, DWORD PTR [esp]                          ;823.2
        push      eax                                           ;823.2
        push      OFFSET FLAT: ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@ ;823.2
        push      DWORD PTR ?curr_out@@3PADA                    ;823.2
        call      _sprintf                                      ;823.2
                                ; LOE ebx ebp
$B16$17:                        ; Preds $B16$8
        add       esp, 12                                       ;823.2
                                ; LOE ebx ebp
$B16$9:                         ; Preds $B16$19 $B16$17 $B16$15 $B16$2
$LN352:
        push      ebp                                           ;821.1
        push      OFFSET FLAT: ??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@ ;821.1
        push      DWORD PTR ?curr_out@@3PADA                    ;821.1
$LN353:

;;; 	sprintf(curr_out, "\t_%s();", p);

        call      _sprintf                                      ;824.2
                                ; LOE ebx
$B16$10:                        ; Preds $B16$9
$LN354:

;;; return;

        add       esp, 268                                      ;825.1
        pop       ebp                                           ;825.1
        pop       esi                                           ;825.1
        pop       edi                                           ;825.1
        ret                                                     ;825.1
                                ; LOE
$B16$11:                        ; Preds $B16$7                  ; Infreq
$LN355:
        lea       eax, DWORD PTR [esp+1]                        ;823.2
        push      eax                                           ;823.2
        push      OFFSET FLAT: ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@ ;823.2
        push      DWORD PTR ?curr_out@@3PADA                    ;823.2
        call      _sprintf                                      ;823.2
                                ; LOE ebx ebp
$B16$19:                        ; Preds $B16$11                 ; Infreq
        add       esp, 12                                       ;823.2
        jmp       $B16$9        ; Prob 100%                     ;823.2
        ALIGN     4
                                ; LOE ebx ebp
; mark_end;
?process_call@@YAXPAD@Z ENDP
.LN?process_call@@YAXPAD@Z:
;?process_call@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_call@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ldir@@YAXPAD@Z
; -- Begin  ?process_ldir@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ldir@@YAXPAD@Z

?process_ldir@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B17$1:                         ; Preds $B17$0

;;; {

$LN356:
$LN357:

;;; 	sprintf(curr_out,
;;; 		"\twhile (regs.bc--)\n"

        push      OFFSET FLAT: ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@ ;834.3
        push      DWORD PTR ?curr_out@@3PADA                    ;834.3
$LN358:
        call      _sprintf                                      ;833.2
                                ; LOE ebx ebp esi edi
$B17$5:                         ; Preds $B17$1
        add       esp, 8                                        ;833.2
                                ; LOE ebx ebp esi edi
$B17$2:                         ; Preds $B17$5

;;; 		"\t\tmemory[regs.de++] = memory[regs.hl++];");
;;; return;

$LN359:
        ret                                                     ;836.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_ldir@@YAXPAD@Z ENDP
.LN?process_ldir@@YAXPAD@Z:
;?process_ldir@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ldir@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_lddr@@YAXPAD@Z
; -- Begin  ?process_lddr@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_lddr@@YAXPAD@Z

?process_lddr@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B18$1:                         ; Preds $B18$0

;;; {

$LN360:
$LN361:

;;; 	sprintf(curr_out,
;;; 		"\twhile (regs.bc--)\n"

        push      OFFSET FLAT: ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@ ;845.3
        push      DWORD PTR ?curr_out@@3PADA                    ;845.3
$LN362:
        call      _sprintf                                      ;844.2
                                ; LOE ebx ebp esi edi
$B18$5:                         ; Preds $B18$1
        add       esp, 8                                        ;844.2
                                ; LOE ebx ebp esi edi
$B18$2:                         ; Preds $B18$5

;;; 		"\t\tmemory[regs.de--] = memory[regs.hl--];");
;;; return;

$LN363:
        ret                                                     ;847.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_lddr@@YAXPAD@Z ENDP
.LN?process_lddr@@YAXPAD@Z:
;?process_lddr@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_lddr@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_inc@@YAXPAD@Z
; -- Begin  ?process_inc@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_inc@@YAXPAD@Z

?process_inc@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B19$1:                         ; Preds $B19$0

;;; {

$LN364:
        push      esi                                           ;854.1
$LN365:

;;; 	char *reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;855.14
        call      ?get_src$@@YAPADPAD@Z                         ;855.14
                                ; LOE eax ebx ebp esi edi
$B19$2:                         ; Preds $B19$1
        push      eax                                           ;855.14
        push      OFFSET FLAT: ??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@ ;855.14
        push      DWORD PTR ?curr_out@@3PADA                    ;855.14
$LN366:

;;; 	sprintf(curr_out, "\t%s++;", reg);

        call      _sprintf                                      ;856.2
                                ; LOE ebx ebp esi edi
$B19$3:                         ; Preds $B19$2
$LN367:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 16                                       ;860.1
        ret                                                     ;860.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_inc@@YAXPAD@Z ENDP
.LN?process_inc@@YAXPAD@Z:
;?process_inc@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_inc@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_dec@@YAXPAD@Z
; -- Begin  ?process_dec@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_dec@@YAXPAD@Z

?process_dec@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B20$1:                         ; Preds $B20$0

;;; {

$LN368:
        push      esi                                           ;867.1
$LN369:

;;; 	char *reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;868.14
        call      ?get_src$@@YAPADPAD@Z                         ;868.14
                                ; LOE eax ebx ebp esi edi
$B20$2:                         ; Preds $B20$1
        push      eax                                           ;868.14
        push      OFFSET FLAT: ??_C@_06A@?7?$CFs?9?9?$DL?$AA@   ;868.14
        push      DWORD PTR ?curr_out@@3PADA                    ;868.14
$LN370:

;;; 	sprintf(curr_out, "\t%s--;", reg);

        call      _sprintf                                      ;869.2
                                ; LOE ebx ebp esi edi
$B20$3:                         ; Preds $B20$2
$LN371:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 16                                       ;873.1
        ret                                                     ;873.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_dec@@YAXPAD@Z ENDP
.LN?process_dec@@YAXPAD@Z:
;?process_dec@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_dec@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_neg@@YAXPAD@Z
; -- Begin  ?process_neg@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_neg@@YAXPAD@Z

?process_neg@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B21$1:                         ; Preds $B21$0

;;; {

$LN372:
        push      esi                                           ;880.1
$LN373:

;;; 	char *reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;881.14
        call      ?get_src$@@YAPADPAD@Z                         ;881.14
                                ; LOE eax ebx ebp esi edi
$B21$2:                         ; Preds $B21$1
$LN374:

;;; 
;;; 	if (reg[0] == '\0')

        movsx     edx, BYTE PTR [eax]                           ;883.6
$LN375:
        test      edx, edx                                      ;883.2
        jne       $B21$4        ; Prob 50%                      ;883.2
                                ; LOE eax ebx ebp esi edi
$B21$3:                         ; Preds $B21$2
$LN376:

;;; 		sprintf(curr_out, "\tregs.a = -regs.a;");//, reg, reg);

        push      OFFSET FLAT: ??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@ ;884.21
        push      DWORD PTR ?curr_out@@3PADA                    ;884.21
$LN377:
        call      _sprintf                                      ;884.3
                                ; LOE ebx ebp esi edi
$B21$9:                         ; Preds $B21$3
        add       esp, 8                                        ;884.3
        pop       ecx                                           ;884.3
        ret                                                     ;884.3
                                ; LOE ebx ebp esi edi
$B21$4:                         ; Preds $B21$2
$LN378:
        push      eax                                           ;881.14
        push      eax                                           ;881.14
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@ ;881.14
        push      DWORD PTR ?curr_out@@3PADA                    ;881.14
$LN379:

;;; 	else
;;; 		sprintf(curr_out, "\t%s = -%s;", reg, reg);

        call      _sprintf                                      ;886.3
                                ; LOE ebx ebp esi edi
$B21$10:                        ; Preds $B21$4
        add       esp, 16                                       ;886.3
                                ; LOE ebx ebp esi edi
$B21$5:                         ; Preds $B21$10
$LN380:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        pop       ecx                                           ;890.1
        ret                                                     ;890.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_neg@@YAXPAD@Z ENDP
.LN?process_neg@@YAXPAD@Z:
;?process_neg@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_neg@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_add@@YAXPAD@Z
; -- Begin  ?process_add@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_add@@YAXPAD@Z

?process_add@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B22$1:                         ; Preds $B22$0

;;; {

$LN381:
        sub       esp, 20                                       ;897.1
$LN382:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;900.2
        lea       edx, DWORD PTR [esp+16]                       ;900.2
        lea       ecx, DWORD PTR [esp+12]                       ;900.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;900.2
                                ; LOE ebx ebp esi edi
$B22$2:                         ; Preds $B22$1
$LN383:

;;; 	sprintf(curr_out, "\t%s += %s;", dst, src);

        push      DWORD PTR [esp+12]                            ;901.40
        push      DWORD PTR [esp+20]                            ;901.40
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@ ;901.40
        push      DWORD PTR ?curr_out@@3PADA                    ;901.40
$LN384:
        call      _sprintf                                      ;901.2
                                ; LOE ebx ebp esi edi
$B22$3:                         ; Preds $B22$2
$LN385:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;905.1
        ret                                                     ;905.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_add@@YAXPAD@Z ENDP
.LN?process_add@@YAXPAD@Z:
;?process_add@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_add@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_both@@YAXPADPAPAD1@Z
; -- Begin  ?get_both@@YAXPADPAPAD1@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_both@@YAXPADPAPAD1@Z

?get_both@@YAXPADPAPAD1@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(dst): edx
; parameter 3(src): ecx
$B23$1:                         ; Preds $B23$0

;;; {

$LN386:
        mov       eax, DWORD PTR [esp+4]                        ;736.1
        mov       edx, DWORD PTR [esp+8]                        ;736.1
        mov       ecx, DWORD PTR [esp+12]                       ;736.1
	PUBLIC   ?get_both$@@YAXPADPAPAD1@Z
?get_both$@@YAXPADPAPAD1@Z::                                    ;
        push      edi                                           ;736.1
        push      esi                                           ;736.1
        push      ebp                                           ;736.1
        push      ebx                                           ;736.1
        push      esi                                           ;736.1
        mov       esi, ecx                                      ;736.1
        mov       ebx, edx                                      ;736.1
        mov       edi, eax                                      ;736.1
$LN387:

;;; 	char *q;
;;; 	q = strchr(p, ',');

        push      44                                            ;738.16
        push      edi                                           ;738.16
$LN388:
        call      _strchr                                       ;738.6
                                ; LOE eax ebx esi edi
$B23$11:                        ; Preds $B23$1
        add       esp, 8                                        ;738.6
        mov       ebp, eax                                      ;738.6
$LN389:

;;; 	if (q)

        test      ebp, ebp                                      ;739.2
        je        $B23$6        ; Prob 12%                      ;739.2
                                ; LOE ebx ebp esi edi
$B23$2:                         ; Preds $B23$11
$LN390:

;;; 	{
;;; 		*q = '\0';

        mov       BYTE PTR [ebp], 0                             ;741.3
$LN391:

;;; 		*dst = get_dst(p);

        mov       eax, edi                                      ;742.10
        call      ?get_dst$@@YAPADPAD@Z                         ;742.10
                                ; LOE eax ebx ebp esi
$B23$3:                         ; Preds $B23$2
$LN392:
        mov       DWORD PTR [ebx], eax                          ;742.3
$LN393:

;;; 		p = q+1;

        add       ebp, 1                                        ;743.7
$LN394:

;;; 		*src = get_src(p);

        mov       eax, ebp                                      ;744.10
        call      ?get_src$@@YAPADPAD@Z                         ;744.10
                                ; LOE eax esi
$B23$4:                         ; Preds $B23$3
$LN395:
        mov       DWORD PTR [esi], eax                          ;744.3
                                ; LOE
$B23$5:                         ; Preds $B23$4
$LN396:

;;; 	}
;;; 	else
;;; 	{
;;; 		sprintf(reg_dst_wks, "regs.a");//implied 'a'
;;; 		*dst = reg_dst_wks;
;;; 		*src = get_src(p);
;;; 	}
;;; return;

        pop       ecx                                           ;752.1
        pop       ebx                                           ;752.1
        pop       ebp                                           ;752.1
        pop       esi                                           ;752.1
        pop       edi                                           ;752.1
        ret                                                     ;752.1
                                ; LOE
$B23$6:                         ; Preds $B23$11                 ; Infreq
$LN397:
        push      OFFSET FLAT: ??_C@_06A@regs?4a?$AA@           ;748.24
        push      OFFSET FLAT: ?reg_dst_wks@@3PADA              ;748.24
$LN398:
        call      _sprintf                                      ;748.3
                                ; LOE ebx esi edi
$B23$14:                        ; Preds $B23$6                  ; Infreq
        add       esp, 8                                        ;748.3
                                ; LOE ebx esi edi
$B23$7:                         ; Preds $B23$14                 ; Infreq
$LN399:
        mov       DWORD PTR [ebx], OFFSET FLAT: ?reg_dst_wks@@3PADA ;749.3
$LN400:
        mov       eax, edi                                      ;750.10
        call      ?get_src$@@YAPADPAD@Z                         ;750.10
                                ; LOE eax esi
$B23$8:                         ; Preds $B23$7                  ; Infreq
$LN401:
        mov       DWORD PTR [esi], eax                          ;750.3
        pop       ecx                                           ;750.3
        pop       ebx                                           ;750.3
        pop       ebp                                           ;750.3
        pop       esi                                           ;750.3
        pop       edi                                           ;750.3
        ret                                                     ;750.3
        ALIGN     4
                                ; LOE
; mark_end;
?get_both@@YAXPADPAPAD1@Z ENDP
.LN?get_both@@YAXPADPAPAD1@Z:
;?get_both@@YAXPADPAPAD1@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_both@@YAXPADPAPAD1@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_src@@YAPADPAD@Z
; -- Begin  ?get_src@@YAPADPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_src@@YAPADPAD@Z

?get_src@@YAPADPAD@Z	PROC NEAR
; parameter 1(p): eax
$B24$1:                         ; Preds $B24$0

;;; {

$LN402:
        mov       eax, DWORD PTR [esp+4]                        ;727.1
	PUBLIC   ?get_src$@@YAPADPAD@Z
?get_src$@@YAPADPAD@Z::                                         ;
        sub       esp, 8                                        ;727.1
$LN403:

;;; return get_reg(p, reg_src_wks);

        mov       edx, OFFSET FLAT: ?reg_src_wks@@3PADA         ;728.8
        call      ?get_reg$@@YAPADPAD0@Z                        ;728.8
                                ; LOE eax ebx ebp esi edi
$B24$2:                         ; Preds $B24$1
        add       esp, 8                                        ;728.8
        ret                                                     ;728.8
        ALIGN     4
                                ; LOE
; mark_end;
?get_src@@YAPADPAD@Z ENDP
.LN?get_src@@YAPADPAD@Z:
;?get_src@@YAPADPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_src@@YAPADPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_sub@@YAXPAD@Z
; -- Begin  ?process_sub@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_sub@@YAXPAD@Z

?process_sub@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B25$1:                         ; Preds $B25$0

;;; {

$LN404:
        sub       esp, 20                                       ;912.1
$LN405:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;915.2
        lea       edx, DWORD PTR [esp+16]                       ;915.2
        lea       ecx, DWORD PTR [esp+12]                       ;915.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;915.2
                                ; LOE ebx ebp esi edi
$B25$2:                         ; Preds $B25$1
$LN406:

;;; 	sprintf(curr_out, "\t%s -= %s;", dst, src);

        push      DWORD PTR [esp+12]                            ;916.40
        push      DWORD PTR [esp+20]                            ;916.40
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@ ;916.40
        push      DWORD PTR ?curr_out@@3PADA                    ;916.40
$LN407:
        call      _sprintf                                      ;916.2
                                ; LOE ebx ebp esi edi
$B25$3:                         ; Preds $B25$2
$LN408:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;920.1
        ret                                                     ;920.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_sub@@YAXPAD@Z ENDP
.LN?process_sub@@YAXPAD@Z:
;?process_sub@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_sub@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_sbc@@YAXPAD@Z
; -- Begin  ?process_sbc@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_sbc@@YAXPAD@Z

?process_sbc@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B26$1:                         ; Preds $B26$0

;;; {

$LN409:
        sub       esp, 20                                       ;927.1
$LN410:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;930.2
        lea       edx, DWORD PTR [esp+16]                       ;930.2
        lea       ecx, DWORD PTR [esp+12]                       ;930.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;930.2
                                ; LOE ebx ebp esi edi
$B26$2:                         ; Preds $B26$1
$LN411:

;;; 	sprintf(curr_out, "\t%s -= %s + (regs.f&FLAGS_CF);", dst, src);

        push      DWORD PTR [esp+12]                            ;931.60
        push      DWORD PTR [esp+20]                            ;931.60
        push      OFFSET FLAT: ??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@ ;931.60
        push      DWORD PTR ?curr_out@@3PADA                    ;931.60
$LN412:
        call      _sprintf                                      ;931.2
                                ; LOE ebx ebp esi edi
$B26$3:                         ; Preds $B26$2
$LN413:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;935.1
        ret                                                     ;935.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_sbc@@YAXPAD@Z ENDP
.LN?process_sbc@@YAXPAD@Z:
;?process_sbc@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_sbc@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_adc@@YAXPAD@Z
; -- Begin  ?process_adc@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_adc@@YAXPAD@Z

?process_adc@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B27$1:                         ; Preds $B27$0

;;; {

$LN414:
        sub       esp, 20                                       ;942.1
$LN415:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;945.2
        lea       edx, DWORD PTR [esp+16]                       ;945.2
        lea       ecx, DWORD PTR [esp+12]                       ;945.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;945.2
                                ; LOE ebx ebp esi edi
$B27$2:                         ; Preds $B27$1
$LN416:

;;; 	sprintf(curr_out, "\t%s += %s + (regs.f&FLAGS_CF);", dst, src);

        push      DWORD PTR [esp+12]                            ;946.60
        push      DWORD PTR [esp+20]                            ;946.60
        push      OFFSET FLAT: ??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@ ;946.60
        push      DWORD PTR ?curr_out@@3PADA                    ;946.60
$LN417:
        call      _sprintf                                      ;946.2
                                ; LOE ebx ebp esi edi
$B27$3:                         ; Preds $B27$2
$LN418:

;;; 
;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;951.1
        ret                                                     ;951.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_adc@@YAXPAD@Z ENDP
.LN?process_adc@@YAXPAD@Z:
;?process_adc@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_adc@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_and@@YAXPAD@Z
; -- Begin  ?process_and@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_and@@YAXPAD@Z

?process_and@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B28$1:                         ; Preds $B28$0

;;; {

$LN419:
        sub       esp, 20                                       ;958.1
$LN420:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;961.2
        lea       edx, DWORD PTR [esp+16]                       ;961.2
        lea       ecx, DWORD PTR [esp+12]                       ;961.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;961.2
                                ; LOE ebx ebp esi edi
$B28$2:                         ; Preds $B28$1
$LN421:

;;; 	sprintf(curr_out, "\t%s &= %s;", dst, src);

        push      DWORD PTR [esp+12]                            ;962.40
        push      DWORD PTR [esp+20]                            ;962.40
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@ ;962.40
        push      DWORD PTR ?curr_out@@3PADA                    ;962.40
$LN422:
        call      _sprintf                                      ;962.2
                                ; LOE ebx ebp esi edi
$B28$3:                         ; Preds $B28$2
$LN423:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;966.1
        ret                                                     ;966.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_and@@YAXPAD@Z ENDP
.LN?process_and@@YAXPAD@Z:
;?process_and@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_and@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_or@@YAXPAD@Z
; -- Begin  ?process_or@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_or@@YAXPAD@Z

?process_or@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B29$1:                         ; Preds $B29$0

;;; {

$LN424:
        sub       esp, 20                                       ;973.1
$LN425:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;976.2
        lea       edx, DWORD PTR [esp+16]                       ;976.2
        lea       ecx, DWORD PTR [esp+12]                       ;976.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;976.2
                                ; LOE ebx ebp esi edi
$B29$2:                         ; Preds $B29$1
$LN426:

;;; 	sprintf(curr_out, "\t%s |= %s;", dst, src);

        push      DWORD PTR [esp+12]                            ;977.40
        push      DWORD PTR [esp+20]                            ;977.40
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@ ;977.40
        push      DWORD PTR ?curr_out@@3PADA                    ;977.40
$LN427:
        call      _sprintf                                      ;977.2
                                ; LOE ebx ebp esi edi
$B29$3:                         ; Preds $B29$2
$LN428:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;981.1
        ret                                                     ;981.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_or@@YAXPAD@Z ENDP
.LN?process_or@@YAXPAD@Z:
;?process_or@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_or@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_xor@@YAXPAD@Z
; -- Begin  ?process_xor@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_xor@@YAXPAD@Z

?process_xor@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B30$1:                         ; Preds $B30$0

;;; {

$LN429:
        sub       esp, 20                                       ;988.1
$LN430:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;991.2
        lea       edx, DWORD PTR [esp+16]                       ;991.2
        lea       ecx, DWORD PTR [esp+12]                       ;991.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;991.2
                                ; LOE ebx ebp esi edi
$B30$2:                         ; Preds $B30$1
$LN431:

;;; 	sprintf(curr_out, "\t%s ^= %s;", dst, src);

        push      DWORD PTR [esp+12]                            ;992.40
        push      DWORD PTR [esp+20]                            ;992.40
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@ ;992.40
        push      DWORD PTR ?curr_out@@3PADA                    ;992.40
$LN432:
        call      _sprintf                                      ;992.2
                                ; LOE ebx ebp esi edi
$B30$3:                         ; Preds $B30$2
$LN433:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 36                                       ;996.1
        ret                                                     ;996.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_xor@@YAXPAD@Z ENDP
.LN?process_xor@@YAXPAD@Z:
;?process_xor@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_xor@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_cp@@YAXPAD@Z
; -- Begin  ?process_cp@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_cp@@YAXPAD@Z

?process_cp@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B31$1:                         ; Preds $B31$0

;;; {

$LN434:
        sub       esp, 20                                       ;1003.1
$LN435:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;1006.2
        lea       edx, DWORD PTR [esp+16]                       ;1006.2
        lea       ecx, DWORD PTR [esp+12]                       ;1006.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;1006.2
                                ; LOE ebx ebp esi edi
$B31$2:                         ; Preds $B31$1
$LN436:

;;; 	sprintf(curr_out, "\tset_flags(%s, %s);", dst, src);

        push      DWORD PTR [esp+12]                            ;1007.49
        push      DWORD PTR [esp+20]                            ;1007.49
        push      OFFSET FLAT: ??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@ ;1007.49
        push      DWORD PTR ?curr_out@@3PADA                    ;1007.49
$LN437:
        call      _sprintf                                      ;1007.2
                                ; LOE ebx ebp esi edi
$B31$3:                         ; Preds $B31$2
$LN438:

;;; return;

        add       esp, 36                                       ;1008.1
        ret                                                     ;1008.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_cp@@YAXPAD@Z ENDP
.LN?process_cp@@YAXPAD@Z:
;?process_cp@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_cp@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_not@@YAXPAD@Z
; -- Begin  ?process_not@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_not@@YAXPAD@Z

?process_not@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B32$1:                         ; Preds $B32$0

;;; {

$LN439:
        push      esi                                           ;1015.1
$LN440:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1017.8
        call      ?get_src$@@YAPADPAD@Z                         ;1017.8
                                ; LOE eax ebx ebp esi edi
$B32$2:                         ; Preds $B32$1
        push      eax                                           ;1017.8
        push      eax                                           ;1017.8
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@ ;1017.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1017.8
$LN441:

;;; 	sprintf(curr_out, "\t%s = ~%s;", reg, reg);

        call      _sprintf                                      ;1018.2
                                ; LOE ebx ebp esi edi
$B32$3:                         ; Preds $B32$2
$LN442:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        add       esp, 20                                       ;1022.1
        ret                                                     ;1022.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_not@@YAXPAD@Z ENDP
.LN?process_not@@YAXPAD@Z:
;?process_not@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_not@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_rst@@YAXPAD@Z
; -- Begin  ?process_rst@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_rst@@YAXPAD@Z

?process_rst@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B33$1:                         ; Preds $B33$0

;;; {

$LN443:
        push      esi                                           ;1029.1
$LN444:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1031.8
        call      ?get_src$@@YAPADPAD@Z                         ;1031.8
                                ; LOE eax ebx ebp esi edi
$B33$2:                         ; Preds $B33$1
        push      eax                                           ;1031.8
        push      OFFSET FLAT: ??_C@_09A@?7?1?1rst?5?$CFs?$AA@  ;1031.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1031.8
$LN445:

;;; 	sprintf(curr_out, "\t//rst %s", reg);

        call      _sprintf                                      ;1032.2
                                ; LOE ebx ebp esi edi
$B33$3:                         ; Preds $B33$2
$LN446:

;;; return;

        add       esp, 16                                       ;1033.1
        ret                                                     ;1033.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_rst@@YAXPAD@Z ENDP
.LN?process_rst@@YAXPAD@Z:
;?process_rst@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_rst@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ret@@YAXPAD@Z
; -- Begin  ?process_ret@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ret@@YAXPAD@Z

?process_ret@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 268 + esp
$B34$1:                         ; Preds $B34$0

;;; {

$LN447:
        push      edi                                           ;1041.1
        push      esi                                           ;1041.1
        sub       esp, 256                                      ;1041.1
$LN448:
        mov       edi, DWORD PTR [esp+268]                      ;1040.6
$LN449:

;;; 	getretcallflags(p, 0);

        movsx     eax, BYTE PTR [edi]                           ;1042.2
        push      eax                                           ;1042.2
        call      _isalpha                                      ;1042.2
                                ; LOE eax ebx ebp edi
$B34$13:                        ; Preds $B34$1
        pop       ecx                                           ;1042.2
                                ; LOE eax ebx ebp edi
$B34$2:                         ; Preds $B34$13
        test      eax, eax                                      ;1042.2
        je        $B34$8        ; Prob 57%                      ;1042.2
                                ; LOE ebx ebp edi
$B34$3:                         ; Preds $B34$2
        lea       esi, DWORD PTR [esp]                          ;1042.2
$L24:                                                           ;1042.2
        mov       dl, BYTE PTR [edi]                            ;1042.2
        add       edi, 1                                        ;1042.2
        mov       BYTE PTR [esi], dl                            ;1042.2
        add       esi, 1                                        ;1042.2
        test      dl, dl                                        ;1042.2
        jne       $L24          ; Prob 50%                      ;1042.2
                                ; LOE ebx ebp
$B34$4:                         ; Preds $B34$3
        lea       eax, DWORD PTR [esp]                          ;1042.2
        push      eax                                           ;1042.2
        call      __strupr                                      ;1042.2
                                ; LOE ebx ebp
$B34$5:                         ; Preds $B34$4
        push      OFFSET FLAT: ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@ ;1042.2
        push      DWORD PTR ?curr_out@@3PADA                    ;1042.2
        call      _sprintf                                      ;1042.2
                                ; LOE ebx ebp
$B34$14:                        ; Preds $B34$5
        add       esp, 12                                       ;1042.2
                                ; LOE ebx ebp
$B34$6:                         ; Preds $B34$14
        movsx     eax, BYTE PTR [esp]                           ;1042.2
        cmp       eax, 78                                       ;1042.2
        je        $B34$10       ; Prob 16%                      ;1042.2
                                ; LOE ebx ebp
$B34$7:                         ; Preds $B34$6
        lea       eax, DWORD PTR [esp]                          ;1042.2
        push      eax                                           ;1042.2
        push      OFFSET FLAT: ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@ ;1042.2
        push      DWORD PTR ?curr_out@@3PADA                    ;1042.2
        call      _sprintf                                      ;1042.2
                                ; LOE ebx ebp
$B34$15:                        ; Preds $B34$7
        add       esp, 12                                       ;1042.2
                                ; LOE ebx ebp
$B34$8:                         ; Preds $B34$17 $B34$15 $B34$2
$LN450:

;;; 	sprintf(curr_out, "return;");

        push      OFFSET FLAT: ??_C@_07A@return?$DL?$AA@        ;1043.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1043.20
$LN451:
        call      _sprintf                                      ;1043.2
                                ; LOE ebx ebp
$B34$9:                         ; Preds $B34$8
$LN452:

;;; return;

        add       esp, 264                                      ;1044.1
        pop       esi                                           ;1044.1
        pop       edi                                           ;1044.1
        ret                                                     ;1044.1
                                ; LOE
$B34$10:                        ; Preds $B34$6                  ; Infreq
$LN453:
        lea       eax, DWORD PTR [esp+1]                        ;1042.2
        push      eax                                           ;1042.2
        push      OFFSET FLAT: ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@ ;1042.2
        push      DWORD PTR ?curr_out@@3PADA                    ;1042.2
        call      _sprintf                                      ;1042.2
                                ; LOE ebx ebp
$B34$17:                        ; Preds $B34$10                 ; Infreq
        add       esp, 12                                       ;1042.2
        jmp       $B34$8        ; Prob 100%                     ;1042.2
        ALIGN     4
                                ; LOE ebx ebp
; mark_end;
?process_ret@@YAXPAD@Z ENDP
.LN?process_ret@@YAXPAD@Z:
;?process_ret@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ret@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_jr@@YAXPAD@Z
; -- Begin  ?process_jr@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_jr@@YAXPAD@Z

?process_jr@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 20 + esp
$B35$1:                         ; Preds $B35$0

;;; {

$LN454:
        push      edi                                           ;1051.1
        push      esi                                           ;1051.1
        push      ebp                                           ;1051.1
        push      esi                                           ;1051.1
$LN455:
        mov       edi, DWORD PTR [esp+20]                       ;1050.6
$LN456:

;;; 	char flags[3];
;;; 	char *q;
;;; 
;;; 	q = strchr(p, ',');

        push      44                                            ;1055.16
        push      edi                                           ;1055.16
$LN457:
        call      _strchr                                       ;1055.6
                                ; LOE eax ebx edi
$B35$14:                        ; Preds $B35$1
        add       esp, 8                                        ;1055.6
        mov       ebp, eax                                      ;1055.6
$LN458:

;;; 
;;; 	if (!q)

        test      ebp, ebp                                      ;1057.2
        je        $B35$11       ; Prob 12%                      ;1057.2
                                ; LOE ebx ebp edi
$B35$2:                         ; Preds $B35$14
$LN459:

;;; 		sprintf(curr_out, "\tgoto %s;\n", p);
;;; 	else
;;; 	{
;;; 		*q = '\0';

        mov       BYTE PTR [ebp], 0                             ;1061.3
$LN460:

;;; 		strcpy(flags, p);

        lea       esi, DWORD PTR [esp]                          ;1062.3
$L25:                                                           ;1062.3
        mov       dl, BYTE PTR [edi]                            ;1062.3
        add       edi, 1                                        ;1062.3
        mov       BYTE PTR [esi], dl                            ;1062.3
        add       esi, 1                                        ;1062.3
        test      dl, dl                                        ;1062.3
        jne       $L25          ; Prob 50%                      ;1062.3
                                ; LOE ebx ebp
$B35$3:                         ; Preds $B35$2
$LN461:

;;; 		_strupr(flags);

        lea       edx, DWORD PTR [esp]                          ;1063.11
        push      edx                                           ;1063.11
$LN462:
        call      __strupr                                      ;1063.3
                                ; LOE ebx ebp
$B35$4:                         ; Preds $B35$3
$LN463:

;;; 
;;; #ifndef GET_FLAGS_AFTER
;;; 		sprintf(curr_out, "\tget_flags();\n");

        push      OFFSET FLAT: ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@ ;1066.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1066.21
$LN464:
        call      _sprintf                                      ;1066.3
                                ; LOE ebx ebp
$B35$15:                        ; Preds $B35$4
        add       esp, 12                                       ;1066.3
                                ; LOE ebx ebp
$B35$5:                         ; Preds $B35$15
$LN465:

;;; #endif
;;; 
;;; 		if (flags[0] == 'N')

        movsx     edx, BYTE PTR [esp]                           ;1069.7
$LN466:
        cmp       edx, 78                                       ;1069.3
        je        $B35$9        ; Prob 16%                      ;1069.3
                                ; LOE ebx ebp
$B35$6:                         ; Preds $B35$5
$LN467:

;;; 		{
;;; 			sprintf(curr_out, 
;;; 				"\tif (!(regs.f & FLAGS_%sF))\n"
;;; 				"\t\tgoto %s;", flags+1, q+1);
;;; 				*q = ',';
;;; 		}
;;; 		else
;;; 		{
;;; 			sprintf(curr_out, 
;;; 				"\tif (regs.f & FLAGS_%sF)\n"
;;; 				"\t\tgoto %s;", flags, q+1);

        lea       ecx, DWORD PTR [esp]                          ;1080.21
$LN468:
        lea       edx, DWORD PTR [ebp+1]                        ;1080.28
        push      edx                                           ;1080.28
        push      ecx                                           ;1080.28
        push      OFFSET FLAT: ??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@ ;1080.28
        push      DWORD PTR ?curr_out@@3PADA                    ;1080.28
$LN469:
        call      _sprintf                                      ;1078.4
                                ; LOE ebx ebp
$B35$16:                        ; Preds $B35$6
        add       esp, 16                                       ;1078.4
                                ; LOE ebx ebp
$B35$7:                         ; Preds $B35$16
$LN470:

;;; 				*q = ',';

        mov       BYTE PTR [ebp], 44                            ;1081.5
                                ; LOE ebx
$B35$8:                         ; Preds $B35$7
$LN471:

;;; 		}
;;; 	}
;;; 
;;; return;

        pop       ecx                                           ;1085.1
        pop       ebp                                           ;1085.1
        pop       esi                                           ;1085.1
        pop       edi                                           ;1085.1
        ret                                                     ;1085.1
                                ; LOE
$B35$9:                         ; Preds $B35$5                  ; Infreq
$LN472:
        lea       ecx, DWORD PTR [esp+1]                        ;1071.4
$LN473:
        lea       edx, DWORD PTR [ebp+1]                        ;1073.30
        push      edx                                           ;1073.30
        push      ecx                                           ;1073.30
        push      OFFSET FLAT: ??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@ ;1073.30
        push      DWORD PTR ?curr_out@@3PADA                    ;1073.30
$LN474:
        call      _sprintf                                      ;1071.4
                                ; LOE ebx ebp
$B35$17:                        ; Preds $B35$9                  ; Infreq
        add       esp, 16                                       ;1071.4
                                ; LOE ebx ebp
$B35$10:                        ; Preds $B35$17                 ; Infreq
$LN475:
        mov       BYTE PTR [ebp], 44                            ;1074.5
        pop       ecx                                           ;1074.5
        pop       ebp                                           ;1074.5
        pop       esi                                           ;1074.5
        pop       edi                                           ;1074.5
        ret                                                     ;1074.5
                                ; LOE ebx
$B35$11:                        ; Preds $B35$14                 ; Infreq
$LN476:
        push      edi                                           ;1051.1
        push      OFFSET FLAT: ??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@ ;1051.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1051.1
$LN477:
        call      _sprintf                                      ;1058.3
                                ; LOE ebx
$B35$18:                        ; Preds $B35$11                 ; Infreq
        add       esp, 12                                       ;1058.3
        pop       ecx                                           ;1058.3
        pop       ebp                                           ;1058.3
        pop       esi                                           ;1058.3
        pop       edi                                           ;1058.3
        ret                                                     ;1058.3
        ALIGN     4
                                ; LOE ebx
; mark_end;
?process_jr@@YAXPAD@Z ENDP
.LN?process_jr@@YAXPAD@Z:
;?process_jr@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_jr@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_jp@@YAXPAD@Z
; -- Begin  ?process_jp@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_jp@@YAXPAD@Z

?process_jp@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 20 + esp
$B36$1:                         ; Preds $B36$0

;;; {

$LN478:
        push      edi                                           ;1092.1
        push      esi                                           ;1092.1
        push      ebp                                           ;1092.1
        push      esi                                           ;1092.1
$LN479:
        mov       edi, DWORD PTR [esp+20]                       ;1091.6
$LN480:

;;; 	char flags[3];
;;; 	char *q;
;;; 
;;; 	q = strchr(p, ',');

        push      44                                            ;1096.16
        push      edi                                           ;1096.16
$LN481:
        call      _strchr                                       ;1096.6
                                ; LOE eax ebx edi
$B36$14:                        ; Preds $B36$1
        add       esp, 8                                        ;1096.6
        mov       ebp, eax                                      ;1096.6
$LN482:

;;; 
;;; 	if (!q)

        test      ebp, ebp                                      ;1098.2
        je        $B36$11       ; Prob 12%                      ;1098.2
                                ; LOE ebx ebp edi
$B36$2:                         ; Preds $B36$14
$LN483:

;;; 		sprintf(curr_out, "\tgoto %s;\n", p);
;;; 	else
;;; 	{
;;; 		*q = '\0';

        mov       BYTE PTR [ebp], 0                             ;1102.3
$LN484:

;;; 		strcpy(flags, p);

        lea       esi, DWORD PTR [esp]                          ;1103.3
$L26:                                                           ;1103.3
        mov       dl, BYTE PTR [edi]                            ;1103.3
        add       edi, 1                                        ;1103.3
        mov       BYTE PTR [esi], dl                            ;1103.3
        add       esi, 1                                        ;1103.3
        test      dl, dl                                        ;1103.3
        jne       $L26          ; Prob 50%                      ;1103.3
                                ; LOE ebx ebp
$B36$3:                         ; Preds $B36$2
$LN485:

;;; 		_strupr(flags);

        lea       edx, DWORD PTR [esp]                          ;1104.11
        push      edx                                           ;1104.11
$LN486:
        call      __strupr                                      ;1104.3
                                ; LOE ebx ebp
$B36$4:                         ; Preds $B36$3
$LN487:

;;; 
;;; #ifndef GET_FLAGS_AFTER
;;; 		sprintf(curr_out, "\tget_flags();\n");

        push      OFFSET FLAT: ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@ ;1107.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1107.21
$LN488:
        call      _sprintf                                      ;1107.3
                                ; LOE ebx ebp
$B36$15:                        ; Preds $B36$4
        add       esp, 12                                       ;1107.3
                                ; LOE ebx ebp
$B36$5:                         ; Preds $B36$15
$LN489:

;;; #endif
;;; 
;;; 		if (flags[0] == 'N')

        movsx     edx, BYTE PTR [esp]                           ;1110.7
$LN490:
        cmp       edx, 78                                       ;1110.3
        je        $B36$9        ; Prob 16%                      ;1110.3
                                ; LOE ebx ebp
$B36$6:                         ; Preds $B36$5
$LN491:

;;; 		{
;;; 			sprintf(curr_out, 
;;; 				"\tif (!(regs.f & FLAGS_%sF))\n"
;;; 				"\t\tgoto %s;", flags+1, q+1);
;;; 				*q = ',';
;;; 		}
;;; 		else
;;; 		{
;;; 			sprintf(curr_out, 
;;; 				"\tif (regs.f & FLAGS_%sF)\n"
;;; 				"\t\tgoto %s;", flags, q+1);

        lea       ecx, DWORD PTR [esp]                          ;1121.21
$LN492:
        lea       edx, DWORD PTR [ebp+1]                        ;1121.28
        push      edx                                           ;1121.28
        push      ecx                                           ;1121.28
        push      OFFSET FLAT: ??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@ ;1121.28
        push      DWORD PTR ?curr_out@@3PADA                    ;1121.28
$LN493:
        call      _sprintf                                      ;1119.4
                                ; LOE ebx ebp
$B36$16:                        ; Preds $B36$6
        add       esp, 16                                       ;1119.4
                                ; LOE ebx ebp
$B36$7:                         ; Preds $B36$16
$LN494:

;;; 				*q = ',';

        mov       BYTE PTR [ebp], 44                            ;1122.5
                                ; LOE ebx
$B36$8:                         ; Preds $B36$7
$LN495:

;;; 		}
;;; 	}
;;; 
;;; return;

        pop       ecx                                           ;1126.1
        pop       ebp                                           ;1126.1
        pop       esi                                           ;1126.1
        pop       edi                                           ;1126.1
        ret                                                     ;1126.1
                                ; LOE
$B36$9:                         ; Preds $B36$5                  ; Infreq
$LN496:
        lea       ecx, DWORD PTR [esp+1]                        ;1112.4
$LN497:
        lea       edx, DWORD PTR [ebp+1]                        ;1114.30
        push      edx                                           ;1114.30
        push      ecx                                           ;1114.30
        push      OFFSET FLAT: ??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@ ;1114.30
        push      DWORD PTR ?curr_out@@3PADA                    ;1114.30
$LN498:
        call      _sprintf                                      ;1112.4
                                ; LOE ebx ebp
$B36$17:                        ; Preds $B36$9                  ; Infreq
        add       esp, 16                                       ;1112.4
                                ; LOE ebx ebp
$B36$10:                        ; Preds $B36$17                 ; Infreq
$LN499:
        mov       BYTE PTR [ebp], 44                            ;1115.5
        pop       ecx                                           ;1115.5
        pop       ebp                                           ;1115.5
        pop       esi                                           ;1115.5
        pop       edi                                           ;1115.5
        ret                                                     ;1115.5
                                ; LOE ebx
$B36$11:                        ; Preds $B36$14                 ; Infreq
$LN500:
        push      edi                                           ;1092.1
        push      OFFSET FLAT: ??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@ ;1092.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1092.1
$LN501:
        call      _sprintf                                      ;1099.3
                                ; LOE ebx
$B36$18:                        ; Preds $B36$11                 ; Infreq
        add       esp, 12                                       ;1099.3
        pop       ecx                                           ;1099.3
        pop       ebp                                           ;1099.3
        pop       esi                                           ;1099.3
        pop       edi                                           ;1099.3
        ret                                                     ;1099.3
        ALIGN     4
                                ; LOE ebx
; mark_end;
?process_jp@@YAXPAD@Z ENDP
.LN?process_jp@@YAXPAD@Z:
;?process_jp@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_jp@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ei@@YAXPAD@Z
; -- Begin  ?process_ei@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ei@@YAXPAD@Z

?process_ei@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B37$1:                         ; Preds $B37$0

;;; {

$LN502:
$LN503:

;;; 	sprintf(curr_out, "\t//ei");

        push      OFFSET FLAT: ??_C@_05A@?7?1?1ei?$AA@          ;1134.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1134.20
$LN504:
        call      _sprintf                                      ;1134.2
                                ; LOE ebx ebp esi edi
$B37$5:                         ; Preds $B37$1
        add       esp, 8                                        ;1134.2
                                ; LOE ebx ebp esi edi
$B37$2:                         ; Preds $B37$5

;;; return;

$LN505:
        ret                                                     ;1135.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_ei@@YAXPAD@Z ENDP
.LN?process_ei@@YAXPAD@Z:
;?process_ei@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ei@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_di@@YAXPAD@Z
; -- Begin  ?process_di@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_di@@YAXPAD@Z

?process_di@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B38$1:                         ; Preds $B38$0

;;; {

$LN506:
$LN507:

;;; 	sprintf(curr_out, "\t//di");

        push      OFFSET FLAT: ??_C@_05A@?7?1?1di?$AA@          ;1143.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1143.20
$LN508:
        call      _sprintf                                      ;1143.2
                                ; LOE ebx ebp esi edi
$B38$5:                         ; Preds $B38$1
        add       esp, 8                                        ;1143.2
                                ; LOE ebx ebp esi edi
$B38$2:                         ; Preds $B38$5

;;; return;

$LN509:
        ret                                                     ;1144.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_di@@YAXPAD@Z ENDP
.LN?process_di@@YAXPAD@Z:
;?process_di@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_di@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_im@@YAXPAD@Z
; -- Begin  ?process_im@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_im@@YAXPAD@Z

?process_im@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B39$1:                         ; Preds $B39$0

;;; {

$LN510:
        push      esi                                           ;1151.1
$LN511:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1153.8
        call      ?get_src$@@YAPADPAD@Z                         ;1153.8
                                ; LOE eax ebx ebp esi edi
$B39$2:                         ; Preds $B39$1
        push      eax                                           ;1153.8
        push      OFFSET FLAT: ??_C@_08A@?7?1?1im?5?$CFs?$AA@   ;1153.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1153.8
$LN512:

;;; 	sprintf(curr_out, "\t//im %s", reg);

        call      _sprintf                                      ;1154.2
                                ; LOE ebx ebp esi edi
$B39$3:                         ; Preds $B39$2
$LN513:

;;; return;

        add       esp, 16                                       ;1155.1
        ret                                                     ;1155.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_im@@YAXPAD@Z ENDP
.LN?process_im@@YAXPAD@Z:
;?process_im@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_im@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_rrc@@YAXPAD@Z
; -- Begin  ?process_rrc@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_rrc@@YAXPAD@Z

?process_rrc@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B40$1:                         ; Preds $B40$0

;;; {

$LN514:
        push      esi                                           ;1162.1
$LN515:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1164.8
        call      ?get_src$@@YAPADPAD@Z                         ;1164.8
                                ; LOE eax ebx ebp esi edi
$B40$2:                         ; Preds $B40$1
$LN516:

;;; 	if (reg[0] == '\0')

        movsx     edx, BYTE PTR [eax]                           ;1165.6
$LN517:
        test      edx, edx                                      ;1165.2
        jne       $B40$4        ; Prob 50%                      ;1165.2
                                ; LOE eax ebx ebp esi edi
$B40$3:                         ; Preds $B40$2
$LN518:

;;; 		sprintf(curr_out, "\trorc(&regs.a);");//, reg);

        push      OFFSET FLAT: ??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@ ;1166.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1166.21
$LN519:
        call      _sprintf                                      ;1166.3
                                ; LOE ebx ebp esi edi
$B40$9:                         ; Preds $B40$3
        add       esp, 8                                        ;1166.3
        pop       ecx                                           ;1166.3
        ret                                                     ;1166.3
                                ; LOE ebx ebp esi edi
$B40$4:                         ; Preds $B40$2
$LN520:
        push      eax                                           ;1164.8
        push      OFFSET FLAT: ??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@ ;1164.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1164.8
$LN521:

;;; 	else
;;; 		sprintf(curr_out, "\trorc(&%s);", reg);

        call      _sprintf                                      ;1168.3
                                ; LOE ebx ebp esi edi
$B40$10:                        ; Preds $B40$4
        add       esp, 12                                       ;1168.3
                                ; LOE ebx ebp esi edi
$B40$5:                         ; Preds $B40$10
$LN522:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        pop       ecx                                           ;1172.1
        ret                                                     ;1172.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_rrc@@YAXPAD@Z ENDP
.LN?process_rrc@@YAXPAD@Z:
;?process_rrc@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_rrc@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_rlc@@YAXPAD@Z
; -- Begin  ?process_rlc@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_rlc@@YAXPAD@Z

?process_rlc@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B41$1:                         ; Preds $B41$0

;;; {

$LN523:
        push      esi                                           ;1179.1
$LN524:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1181.8
        call      ?get_src$@@YAPADPAD@Z                         ;1181.8
                                ; LOE eax ebx ebp esi edi
$B41$2:                         ; Preds $B41$1
$LN525:

;;; 	if (reg[0] == '\0')

        movsx     edx, BYTE PTR [eax]                           ;1182.6
$LN526:
        test      edx, edx                                      ;1182.2
        jne       $B41$4        ; Prob 50%                      ;1182.2
                                ; LOE eax ebx ebp esi edi
$B41$3:                         ; Preds $B41$2
$LN527:

;;; 		sprintf(curr_out, "\trolc(&regs.a);");//, reg);

        push      OFFSET FLAT: ??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@ ;1183.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1183.21
$LN528:
        call      _sprintf                                      ;1183.3
                                ; LOE ebx ebp esi edi
$B41$9:                         ; Preds $B41$3
        add       esp, 8                                        ;1183.3
        pop       ecx                                           ;1183.3
        ret                                                     ;1183.3
                                ; LOE ebx ebp esi edi
$B41$4:                         ; Preds $B41$2
$LN529:
        push      eax                                           ;1181.8
        push      OFFSET FLAT: ??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@ ;1181.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1181.8
$LN530:

;;; 	else
;;; 		sprintf(curr_out, "\trolc(&%s);", reg);

        call      _sprintf                                      ;1185.3
                                ; LOE ebx ebp esi edi
$B41$10:                        ; Preds $B41$4
        add       esp, 12                                       ;1185.3
                                ; LOE ebx ebp esi edi
$B41$5:                         ; Preds $B41$10
$LN531:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        pop       ecx                                           ;1189.1
        ret                                                     ;1189.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_rlc@@YAXPAD@Z ENDP
.LN?process_rlc@@YAXPAD@Z:
;?process_rlc@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_rlc@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_rr@@YAXPAD@Z
; -- Begin  ?process_rr@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_rr@@YAXPAD@Z

?process_rr@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B42$1:                         ; Preds $B42$0

;;; {

$LN532:
        push      esi                                           ;1196.1
$LN533:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1198.8
        call      ?get_src$@@YAPADPAD@Z                         ;1198.8
                                ; LOE eax ebx ebp esi edi
$B42$2:                         ; Preds $B42$1
$LN534:

;;; 	if (reg[0] == '\0')

        movsx     edx, BYTE PTR [eax]                           ;1199.6
$LN535:
        test      edx, edx                                      ;1199.2
        jne       $B42$4        ; Prob 50%                      ;1199.2
                                ; LOE eax ebx ebp esi edi
$B42$3:                         ; Preds $B42$2
$LN536:

;;; 		sprintf(curr_out, "\tror(&regs.a);");//, reg);

        push      OFFSET FLAT: ??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@ ;1200.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1200.21
$LN537:
        call      _sprintf                                      ;1200.3
                                ; LOE ebx ebp esi edi
$B42$9:                         ; Preds $B42$3
        add       esp, 8                                        ;1200.3
        pop       ecx                                           ;1200.3
        ret                                                     ;1200.3
                                ; LOE ebx ebp esi edi
$B42$4:                         ; Preds $B42$2
$LN538:
        push      eax                                           ;1198.8
        push      OFFSET FLAT: ??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@ ;1198.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1198.8
$LN539:

;;; 	else
;;; 		sprintf(curr_out, "\tror(&%s);", reg);

        call      _sprintf                                      ;1202.3
                                ; LOE ebx ebp esi edi
$B42$10:                        ; Preds $B42$4
        add       esp, 12                                       ;1202.3
                                ; LOE ebx ebp esi edi
$B42$5:                         ; Preds $B42$10
$LN540:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        pop       ecx                                           ;1206.1
        ret                                                     ;1206.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_rr@@YAXPAD@Z ENDP
.LN?process_rr@@YAXPAD@Z:
;?process_rr@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_rr@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_rl@@YAXPAD@Z
; -- Begin  ?process_rl@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_rl@@YAXPAD@Z

?process_rl@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B43$1:                         ; Preds $B43$0

;;; {

$LN541:
        push      esi                                           ;1213.1
$LN542:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1215.8
        call      ?get_src$@@YAPADPAD@Z                         ;1215.8
                                ; LOE eax ebx ebp esi edi
$B43$2:                         ; Preds $B43$1
$LN543:

;;; 	if (reg[0] == '\0')

        movsx     edx, BYTE PTR [eax]                           ;1216.6
$LN544:
        test      edx, edx                                      ;1216.2
        jne       $B43$4        ; Prob 50%                      ;1216.2
                                ; LOE eax ebx ebp esi edi
$B43$3:                         ; Preds $B43$2
$LN545:

;;; 		sprintf(curr_out, "\trol(&regs.a);");//, reg);

        push      OFFSET FLAT: ??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@ ;1217.21
        push      DWORD PTR ?curr_out@@3PADA                    ;1217.21
$LN546:
        call      _sprintf                                      ;1217.3
                                ; LOE ebx ebp esi edi
$B43$9:                         ; Preds $B43$3
        add       esp, 8                                        ;1217.3
        pop       ecx                                           ;1217.3
        ret                                                     ;1217.3
                                ; LOE ebx ebp esi edi
$B43$4:                         ; Preds $B43$2
$LN547:
        push      eax                                           ;1215.8
        push      OFFSET FLAT: ??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@ ;1215.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1215.8
$LN548:

;;; 	else
;;; 		sprintf(curr_out, "\trol(&%s);", reg);

        call      _sprintf                                      ;1219.3
                                ; LOE ebx ebp esi edi
$B43$10:                        ; Preds $B43$4
        add       esp, 12                                       ;1219.3
                                ; LOE ebx ebp esi edi
$B43$5:                         ; Preds $B43$10
$LN549:

;;; #ifdef GET_FLAGS_AFTER
;;; 	sprintf(curr_out, "\tget_flags();");
;;; #endif
;;; return;

        pop       ecx                                           ;1223.1
        ret                                                     ;1223.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_rl@@YAXPAD@Z ENDP
.LN?process_rl@@YAXPAD@Z:
;?process_rl@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_rl@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_djnz@@YAXPAD@Z
; -- Begin  ?process_djnz@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_djnz@@YAXPAD@Z

?process_djnz@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B44$1:                         ; Preds $B44$0

;;; {

$LN550:
        push      DWORD PTR [esp+4]                             ;1231.1
        push      OFFSET FLAT: ??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@ ;1231.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1231.1
$LN551:

;;; 	sprintf(curr_out, "\tif (--regs.b)\n\t\tgoto %s;", p);

        call      _sprintf                                      ;1232.2
                                ; LOE ebx ebp esi edi
$B44$5:                         ; Preds $B44$1
        add       esp, 12                                       ;1232.2
                                ; LOE ebx ebp esi edi
$B44$2:                         ; Preds $B44$5

;;; return;

$LN552:
        ret                                                     ;1233.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_djnz@@YAXPAD@Z ENDP
.LN?process_djnz@@YAXPAD@Z:
;?process_djnz@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_djnz@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_push@@YAXPAD@Z
; -- Begin  ?process_push@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_push@@YAXPAD@Z

?process_push@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B45$1:                         ; Preds $B45$0

;;; {

$LN553:
        push      esi                                           ;1240.1
$LN554:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1242.8
        call      ?get_src$@@YAPADPAD@Z                         ;1242.8
                                ; LOE eax ebx ebp esi edi
$B45$2:                         ; Preds $B45$1
        push      eax                                           ;1242.8
        push      OFFSET FLAT: ??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@ ;1242.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1242.8
$LN555:

;;; 	sprintf(curr_out, "\tpush(%s);", reg);

        call      _sprintf                                      ;1243.2
                                ; LOE ebx ebp esi edi
$B45$3:                         ; Preds $B45$2
$LN556:

;;; return;

        add       esp, 16                                       ;1244.1
        ret                                                     ;1244.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_push@@YAXPAD@Z ENDP
.LN?process_push@@YAXPAD@Z:
;?process_push@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_push@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_nop@@YAXPAD@Z
; -- Begin  ?process_nop@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_nop@@YAXPAD@Z

?process_nop@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B46$1:                         ; Preds $B46$0

;;; {

$LN557:

;;; return;

$LN558:
        ret                                                     ;1252.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_nop@@YAXPAD@Z ENDP
.LN?process_nop@@YAXPAD@Z:
;?process_nop@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_nop@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_pop@@YAXPAD@Z
; -- Begin  ?process_pop@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_pop@@YAXPAD@Z

?process_pop@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B47$1:                         ; Preds $B47$0

;;; {

$LN559:
        push      esi                                           ;1259.1
$LN560:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1261.8
        call      ?get_src$@@YAPADPAD@Z                         ;1261.8
                                ; LOE eax ebx ebp esi edi
$B47$2:                         ; Preds $B47$1
        push      eax                                           ;1261.8
        push      OFFSET FLAT: ??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@ ;1261.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1261.8
$LN561:

;;; 	sprintf(curr_out, "\t%s = pop();", reg);

        call      _sprintf                                      ;1262.2
                                ; LOE ebx ebp esi edi
$B47$3:                         ; Preds $B47$2
$LN562:

;;; return;

        add       esp, 16                                       ;1263.1
        ret                                                     ;1263.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_pop@@YAXPAD@Z ENDP
.LN?process_pop@@YAXPAD@Z:
;?process_pop@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_pop@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_out@@YAXPAD@Z
; -- Begin  ?process_out@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_out@@YAXPAD@Z

?process_out@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B48$1:                         ; Preds $B48$0

;;; {

$LN563:
        push      DWORD PTR [esp+4]                             ;1271.1
        push      OFFSET FLAT: ??_C@_09A@?7?1?1out?5?$CFs?$AA@  ;1271.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1271.1
$LN564:

;;; 	sprintf(curr_out, "\t//out %s", p);

        call      _sprintf                                      ;1272.2
                                ; LOE ebx ebp esi edi
$B48$5:                         ; Preds $B48$1
        add       esp, 12                                       ;1272.2
                                ; LOE ebx ebp esi edi
$B48$2:                         ; Preds $B48$5

;;; }

$LN565:
        ret                                                     ;1273.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_out@@YAXPAD@Z ENDP
.LN?process_out@@YAXPAD@Z:
;?process_out@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_out@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_in@@YAXPAD@Z
; -- Begin  ?process_in@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_in@@YAXPAD@Z

?process_in@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B49$1:                         ; Preds $B49$0

;;; {

$LN566:
        push      DWORD PTR [esp+4]                             ;1279.1
        push      OFFSET FLAT: ??_C@_08A@?7?1?1in?5?$CFs?$AA@   ;1279.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1279.1
$LN567:

;;; 	sprintf(curr_out, "\t//in %s", p);

        call      _sprintf                                      ;1280.2
                                ; LOE ebx ebp esi edi
$B49$5:                         ; Preds $B49$1
        add       esp, 12                                       ;1280.2
                                ; LOE ebx ebp esi edi
$B49$2:                         ; Preds $B49$5

;;; }

$LN568:
        ret                                                     ;1281.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_in@@YAXPAD@Z ENDP
.LN?process_in@@YAXPAD@Z:
;?process_in@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_in@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_exx@@YAXPAD@Z
; -- Begin  ?process_exx@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_exx@@YAXPAD@Z

?process_exx@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B50$1:                         ; Preds $B50$0

;;; {

$LN569:
$LN570:

;;; 	sprintf(curr_out, "\texx();");

        push      OFFSET FLAT: ??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@ ;1288.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1288.20
$LN571:
        call      _sprintf                                      ;1288.2
                                ; LOE ebx ebp esi edi
$B50$5:                         ; Preds $B50$1
        add       esp, 8                                        ;1288.2
                                ; LOE ebx ebp esi edi
$B50$2:                         ; Preds $B50$5

;;; }

$LN572:
        ret                                                     ;1289.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_exx@@YAXPAD@Z ENDP
.LN?process_exx@@YAXPAD@Z:
;?process_exx@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_exx@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ex@@YAXPAD@Z
; -- Begin  ?process_ex@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ex@@YAXPAD@Z

?process_ex@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B51$1:                         ; Preds $B51$0

;;; {

$LN573:
        sub       esp, 20                                       ;1295.1
$LN574:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;1298.2
        lea       edx, DWORD PTR [esp+16]                       ;1298.2
        lea       ecx, DWORD PTR [esp+12]                       ;1298.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;1298.2
                                ; LOE ebx ebp esi edi
$B51$2:                         ; Preds $B51$1
$LN575:

;;; 	sprintf(curr_out, "\t{\n");

        push      OFFSET FLAT: ??_C@_03A@?7?$HL?6?$AA@          ;1299.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1299.20
$LN576:
        call      _sprintf                                      ;1299.2
                                ; LOE ebx ebp esi edi
$B51$3:                         ; Preds $B51$2
$LN577:

;;; 	sprintf(curr_out, "\tint tmp=%s;\n", dst);

        push      DWORD PTR [esp+24]                            ;1300.39
        push      OFFSET FLAT: ??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@ ;1300.39
        push      DWORD PTR ?curr_out@@3PADA                    ;1300.39
$LN578:
        call      _sprintf                                      ;1300.2
                                ; LOE ebx ebp esi edi
$B51$4:                         ; Preds $B51$3
$LN579:

;;; 	sprintf(curr_out, "\t%s = %s;\n", dst, src);

        push      DWORD PTR [esp+32]                            ;1301.41
        push      DWORD PTR [esp+40]                            ;1301.41
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@ ;1301.41
        push      DWORD PTR ?curr_out@@3PADA                    ;1301.41
$LN580:
        call      _sprintf                                      ;1301.2
                                ; LOE ebx ebp esi edi
$B51$5:                         ; Preds $B51$4
$LN581:

;;; 	sprintf(curr_out, "\t%s = tmp;\n", src);

        push      DWORD PTR [esp+48]                            ;1302.37
        push      OFFSET FLAT: ??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@ ;1302.37
        push      DWORD PTR ?curr_out@@3PADA                    ;1302.37
$LN582:
        call      _sprintf                                      ;1302.2
                                ; LOE ebx ebp esi edi
$B51$6:                         ; Preds $B51$5
$LN583:

;;; 	sprintf(curr_out, "\t}");

        push      OFFSET FLAT: ??_C@_02A@?7?$HN?$AA@            ;1303.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1303.20
$LN584:
        call      _sprintf                                      ;1303.2
                                ; LOE ebx ebp esi edi
$B51$7:                         ; Preds $B51$6
$LN585:

;;; return;

        add       esp, 76                                       ;1304.1
        ret                                                     ;1304.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_ex@@YAXPAD@Z ENDP
.LN?process_ex@@YAXPAD@Z:
;?process_ex@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ex@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_scf@@YAXPAD@Z
; -- Begin  ?process_scf@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_scf@@YAXPAD@Z

?process_scf@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B52$1:                         ; Preds $B52$0

;;; {

$LN586:
$LN587:

;;; 	sprintf(curr_out, "\tregs.f |= FLAGS_CF;");

        push      OFFSET FLAT: ??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@ ;1312.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1312.20
$LN588:
        call      _sprintf                                      ;1312.2
                                ; LOE ebx ebp esi edi
$B52$5:                         ; Preds $B52$1
        add       esp, 8                                        ;1312.2
                                ; LOE ebx ebp esi edi
$B52$2:                         ; Preds $B52$5

;;; return;

$LN589:
        ret                                                     ;1313.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_scf@@YAXPAD@Z ENDP
.LN?process_scf@@YAXPAD@Z:
;?process_scf@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_scf@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_ccf@@YAXPAD@Z
; -- Begin  ?process_ccf@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_ccf@@YAXPAD@Z

?process_ccf@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B53$1:                         ; Preds $B53$0

;;; {

$LN590:
$LN591:

;;; 	sprintf(curr_out, "\tregs.f &= ~FLAGS_CF;");

        push      OFFSET FLAT: ??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@ ;1321.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1321.20
$LN592:
        call      _sprintf                                      ;1321.2
                                ; LOE ebx ebp esi edi
$B53$5:                         ; Preds $B53$1
        add       esp, 8                                        ;1321.2
                                ; LOE ebx ebp esi edi
$B53$2:                         ; Preds $B53$5

;;; return;

$LN593:
        ret                                                     ;1322.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_ccf@@YAXPAD@Z ENDP
.LN?process_ccf@@YAXPAD@Z:
;?process_ccf@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_ccf@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_sra@@YAXPAD@Z
; -- Begin  ?process_sra@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_sra@@YAXPAD@Z

?process_sra@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B54$1:                         ; Preds $B54$0

;;; {

$LN594:
        push      esi                                           ;1329.1
$LN595:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1331.8
        call      ?get_src$@@YAPADPAD@Z                         ;1331.8
                                ; LOE eax ebx ebp esi edi
$B54$2:                         ; Preds $B54$1
        push      eax                                           ;1331.8
        push      eax                                           ;1331.8
        push      OFFSET FLAT: ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@ ;1331.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1331.8
$LN596:

;;; 	sprintf(curr_out, "\t%s = (int)%s>>1;", reg, reg);

        call      _sprintf                                      ;1332.2
                                ; LOE ebx ebp esi edi
$B54$3:                         ; Preds $B54$2
$LN597:

;;; return;

        add       esp, 20                                       ;1333.1
        ret                                                     ;1333.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_sra@@YAXPAD@Z ENDP
.LN?process_sra@@YAXPAD@Z:
;?process_sra@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_sra@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_sla@@YAXPAD@Z
; -- Begin  ?process_sla@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_sla@@YAXPAD@Z

?process_sla@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B55$1:                         ; Preds $B55$0

;;; {

$LN598:
        push      esi                                           ;1340.1
$LN599:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1342.8
        call      ?get_src$@@YAPADPAD@Z                         ;1342.8
                                ; LOE eax ebx ebp esi edi
$B55$2:                         ; Preds $B55$1
        push      eax                                           ;1342.8
        push      eax                                           ;1342.8
        push      OFFSET FLAT: ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@ ;1342.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1342.8
$LN600:

;;; 	sprintf(curr_out, "\t%s = (int)%s<<1;", reg, reg);

        call      _sprintf                                      ;1343.2
                                ; LOE ebx ebp esi edi
$B55$3:                         ; Preds $B55$2
$LN601:

;;; return;

        add       esp, 20                                       ;1344.1
        ret                                                     ;1344.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_sla@@YAXPAD@Z ENDP
.LN?process_sla@@YAXPAD@Z:
;?process_sla@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_sla@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_srl@@YAXPAD@Z
; -- Begin  ?process_srl@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_srl@@YAXPAD@Z

?process_srl@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B56$1:                         ; Preds $B56$0

;;; {

$LN602:
        push      esi                                           ;1351.1
$LN603:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1353.8
        call      ?get_src$@@YAPADPAD@Z                         ;1353.8
                                ; LOE eax ebx ebp esi edi
$B56$2:                         ; Preds $B56$1
        push      eax                                           ;1353.8
        push      eax                                           ;1353.8
        push      OFFSET FLAT: ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@ ;1353.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1353.8
$LN604:

;;; 	sprintf(curr_out, "\t%s = %s>>1;", reg, reg);

        call      _sprintf                                      ;1354.2
                                ; LOE ebx ebp esi edi
$B56$3:                         ; Preds $B56$2
$LN605:

;;; return;

        add       esp, 20                                       ;1355.1
        ret                                                     ;1355.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_srl@@YAXPAD@Z ENDP
.LN?process_srl@@YAXPAD@Z:
;?process_srl@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_srl@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_sll@@YAXPAD@Z
; -- Begin  ?process_sll@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_sll@@YAXPAD@Z

?process_sll@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 8 + esp
$B57$1:                         ; Preds $B57$0

;;; {

$LN606:
        push      esi                                           ;1362.1
$LN607:

;;; 	char *reg;
;;; 	reg = get_src(p);

        mov       eax, DWORD PTR [esp+8]                        ;1364.8
        call      ?get_src$@@YAPADPAD@Z                         ;1364.8
                                ; LOE eax ebx ebp esi edi
$B57$2:                         ; Preds $B57$1
        push      eax                                           ;1364.8
        push      eax                                           ;1364.8
        push      OFFSET FLAT: ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@ ;1364.8
        push      DWORD PTR ?curr_out@@3PADA                    ;1364.8
$LN608:

;;; 	sprintf(curr_out, "\t%s = %s<<1;", reg, reg);

        call      _sprintf                                      ;1365.2
                                ; LOE ebx ebp esi edi
$B57$3:                         ; Preds $B57$2
$LN609:

;;; return;

        add       esp, 20                                       ;1366.1
        ret                                                     ;1366.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_sll@@YAXPAD@Z ENDP
.LN?process_sll@@YAXPAD@Z:
;?process_sll@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_sll@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_daa@@YAXPAD@Z
; -- Begin  ?process_daa@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_daa@@YAXPAD@Z

?process_daa@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B58$1:                         ; Preds $B58$0

;;; {

$LN610:
$LN611:

;;; 	sprintf(curr_out, "\tassert(0);");

        push      OFFSET FLAT: ??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@ ;1374.20
        push      DWORD PTR ?curr_out@@3PADA                    ;1374.20
$LN612:
        call      _sprintf                                      ;1374.2
                                ; LOE ebx ebp esi edi
$B58$5:                         ; Preds $B58$1
        add       esp, 8                                        ;1374.2
                                ; LOE ebx ebp esi edi
$B58$2:                         ; Preds $B58$5

;;; return;

$LN613:
        ret                                                     ;1375.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_daa@@YAXPAD@Z ENDP
.LN?process_daa@@YAXPAD@Z:
;?process_daa@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_daa@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_bit@@YAXPAD@Z
; -- Begin  ?process_bit@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_bit@@YAXPAD@Z

?process_bit@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B59$1:                         ; Preds $B59$0

;;; {

$LN614:
        sub       esp, 20                                       ;1382.1
$LN615:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;1385.2
        lea       edx, DWORD PTR [esp+16]                       ;1385.2
        lea       ecx, DWORD PTR [esp+12]                       ;1385.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;1385.2
                                ; LOE ebx ebp esi edi
$B59$2:                         ; Preds $B59$1
$LN616:

;;; 	sprintf(curr_out, "\tif (%s & (1<<%s))\n"
;;; 		         "\t\tregs.f |= FLAGS_CF;\n"
;;; 				 "\telse\n"
;;; 				 "\t\tregs.f &= ~FLAGS_CF;\n" , dst, src);

        push      DWORD PTR [esp+12]                            ;1389.42
        push      DWORD PTR [esp+20]                            ;1389.42
        push      OFFSET FLAT: ??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@ ;1389.42
        push      DWORD PTR ?curr_out@@3PADA                    ;1389.42
$LN617:
        call      _sprintf                                      ;1386.2
                                ; LOE ebx ebp esi edi
$B59$3:                         ; Preds $B59$2
$LN618:

;;; return;

        add       esp, 36                                       ;1390.1
        ret                                                     ;1390.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_bit@@YAXPAD@Z ENDP
.LN?process_bit@@YAXPAD@Z:
;?process_bit@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_bit@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_res@@YAXPAD@Z
; -- Begin  ?process_res@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_res@@YAXPAD@Z

?process_res@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B60$1:                         ; Preds $B60$0

;;; {

$LN619:
        sub       esp, 20                                       ;1397.1
$LN620:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;1400.2
        lea       edx, DWORD PTR [esp+16]                       ;1400.2
        lea       ecx, DWORD PTR [esp+12]                       ;1400.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;1400.2
                                ; LOE ebx ebp esi edi
$B60$2:                         ; Preds $B60$1
$LN621:

;;; 	sprintf(curr_out, "\t%s &= ~(1<<%s);\n", dst, src);

        push      DWORD PTR [esp+12]                            ;1401.48
        push      DWORD PTR [esp+20]                            ;1401.48
        push      OFFSET FLAT: ??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@ ;1401.48
        push      DWORD PTR ?curr_out@@3PADA                    ;1401.48
$LN622:
        call      _sprintf                                      ;1401.2
                                ; LOE ebx ebp esi edi
$B60$3:                         ; Preds $B60$2
$LN623:

;;; return;

        add       esp, 36                                       ;1402.1
        ret                                                     ;1402.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_res@@YAXPAD@Z ENDP
.LN?process_res@@YAXPAD@Z:
;?process_res@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_res@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_set@@YAXPAD@Z
; -- Begin  ?process_set@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_set@@YAXPAD@Z

?process_set@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 24 + esp
$B61$1:                         ; Preds $B61$0

;;; {

$LN624:
        sub       esp, 20                                       ;1409.1
$LN625:

;;; 	char *src;
;;; 	char *dst;
;;; 	get_both(p, &dst, &src);

        mov       eax, DWORD PTR [esp+24]                       ;1412.2
        lea       edx, DWORD PTR [esp+16]                       ;1412.2
        lea       ecx, DWORD PTR [esp+12]                       ;1412.2
        call      ?get_both$@@YAXPADPAPAD1@Z                    ;1412.2
                                ; LOE ebx ebp esi edi
$B61$2:                         ; Preds $B61$1
$LN626:

;;; 	sprintf(curr_out, "\t%s |= 1<<%s;\n", dst, src);

        push      DWORD PTR [esp+12]                            ;1413.45
        push      DWORD PTR [esp+20]                            ;1413.45
        push      OFFSET FLAT: ??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@ ;1413.45
        push      DWORD PTR ?curr_out@@3PADA                    ;1413.45
$LN627:
        call      _sprintf                                      ;1413.2
                                ; LOE ebx ebp esi edi
$B61$3:                         ; Preds $B61$2
$LN628:

;;; return;

        add       esp, 36                                       ;1414.1
        ret                                                     ;1414.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_set@@YAXPAD@Z ENDP
.LN?process_set@@YAXPAD@Z:
;?process_set@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_set@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_null@@YAXPAD@Z
; -- Begin  ?process_null@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_null@@YAXPAD@Z

?process_null@@YAXPAD@Z	PROC NEAR
; parameter 1(p): 4 + esp
$B62$1:                         ; Preds $B62$0

;;; {

$LN629:

;;; return;

$LN630:
        ret                                                     ;1422.1
        ALIGN     4
                                ; LOE
; mark_end;
?process_null@@YAXPAD@Z ENDP
.LN?process_null@@YAXPAD@Z:
;?process_null@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_null@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?stripit@@YAXPAD@Z
; -- Begin  ?stripit@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?stripit@@YAXPAD@Z

?stripit@@YAXPAD@Z	PROC NEAR
; parameter 1(line): 16 + esp
$B63$1:                         ; Preds $B63$0

;;; {

$LN631:
        push      edi                                           ;1531.1
        sub       esp, 8                                        ;1531.1
$LN632:
        mov       edi, DWORD PTR [esp+16]                       ;1530.6
$LN633:

;;; 	char *s;
;;; 	char *d;
;;; 	int l;
;;; 
;;; 	l = strlen(line);

        xor       eax, eax                                      ;1536.6
        mov       dh, BYTE PTR [edi]                            ;1536.6
        mov       ecx, edi                                      ;1536.6
        test      dh, dh                                        ;1536.6
        je        $L27          ; Prob 50%                      ;1536.6
$L28:                                                           ;
        add       ecx, 1                                        ;1536.6
        add       eax, 1                                        ;1536.6
        mov       dl, BYTE PTR [ecx]                            ;1536.6
        test      dl, dl                                        ;1536.6
        jne       $L28          ; Prob 50%                      ;1536.6
$L27:                                                           ;
                                ; LOE eax ebx ebp esi edi
$B63$19:                        ; Preds $B63$1
        mov       ecx, eax                                      ;1536.6
$LN634:
        mov       eax, edi                                      ;1531.1
$LN635:

;;; 
;;; 	s = line;
;;; 	d = line;
;;; 
;;; 	while (l--)

        lea       edx, DWORD PTR [ecx-1]                        ;1541.9
$LN636:
        test      ecx, ecx                                      ;1541.2
        je        $B63$14       ; Prob 10%                      ;1541.2
                                ; LOE eax edx ebx ebp esi edi
$B63$2:                         ; Preds $B63$19
$LN637:

;;; 	{
;;; 		if (*s == 0xd || *s == 0xa || *s == ';')

        movsx     ecx, BYTE PTR [edi]                           ;1543.8
$LN638:
        cmp       ecx, 13                                       ;1543.3
        je        $B63$13       ; Prob 1%                       ;1543.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B63$3:                         ; Preds $B63$2
        mov       DWORD PTR [esp+4], ebx                        ;
        mov       ebx, eax                                      ;
        mov       DWORD PTR [esp], esi                          ;
        mov       esi, edx                                      ;
        
                                ; LOE ecx ebx ebp esi edi
$B63$4:                         ; Preds $B63$10 $B63$3
        cmp       ecx, 10                                       ;1543.3
        je        $B63$16       ; Prob 10%                      ;1543.3
                                ; LOE ecx ebx ebp esi edi
$B63$5:                         ; Preds $B63$4
        cmp       ecx, 59                                       ;1543.3
        je        $B63$22       ; Prob 28%                      ;1543.3
                                ; LOE ecx ebx ebp esi edi
$B63$6:                         ; Preds $B63$5
        push      ecx                                           ;1543.3
$LN639:

;;; 		{
;;; 			*d = '\0';
;;; 			break;
;;; 		}
;;; 
;;; 		if (!isspace(*s))

        call      _isspace                                      ;1549.8
                                ; LOE eax ebx ebp esi edi
$B63$20:                        ; Preds $B63$6
        pop       ecx                                           ;1549.8
                                ; LOE eax ebx ebp esi edi
$B63$7:                         ; Preds $B63$20
$LN640:
        test      eax, eax                                      ;1549.3
        jne       $B63$9        ; Prob 50%                      ;1549.3
                                ; LOE ebx ebp esi edi
$B63$8:                         ; Preds $B63$7
$LN641:

;;; 			*d++ = *s;

        movzx     eax, BYTE PTR [edi]                           ;1550.12
$LN642:
        mov       ecx, ebx                                      ;1543.3
$LN643:
        add       ebx, 1                                        ;1550.5
        mov       BYTE PTR [ecx], al                            ;1550.5
                                ; LOE ebx ebp esi edi
$B63$9:                         ; Preds $B63$8 $B63$7
$LN644:

;;; 		s++;

        add       edi, 1                                        ;1551.3
$LN645:
        mov       ecx, esi                                      ;1543.3
$LN646:
        add       esi, -1                                       ;1541.9
$LN647:
        test      ecx, ecx                                      ;1541.2
        je        $B63$15       ; Prob 10%                      ;1541.2
                                ; LOE ebx ebp esi edi
$B63$10:                        ; Preds $B63$9
$LN648:
        movsx     ecx, BYTE PTR [edi]                           ;1543.8
$LN649:
        cmp       ecx, 13                                       ;1543.3
        jne       $B63$4        ; Prob 90%                      ;1543.3
        jmp       $B63$21       ; Prob 100%                     ;1543.3
        ALIGN     4
                                ; LOE ecx ebx ebp esi edi
$B63$22:                        ; Preds $B63$5
        mov       esi, DWORD PTR [esp]                          ;
        mov       eax, ebx                                      ;
        mov       ebx, DWORD PTR [esp+4]                        ;
                                ; LOE eax ebx ebp esi bl bh
$B63$13:                        ; Preds $B63$21 $B63$22 $B63$16 $B63$2
$LN650:
        mov       BYTE PTR [eax], 0                             ;1545.4
                                ; LOE ebx ebp esi
$B63$14:                        ; Preds $B63$19 $B63$15 $B63$13

;;; 	}
;;; return;

$LN651:
        add       esp, 8                                        ;1553.1
        pop       edi                                           ;1553.1
        ret                                                     ;1553.1
                                ; LOE
$B63$15:                        ; Preds $B63$9                  ; Infreq
        mov       ebx, DWORD PTR [esp+4]                        ;
        mov       esi, DWORD PTR [esp]                          ;
        jmp       $B63$14       ; Prob 100%                     ;
                                ; LOE ebx ebp esi
$B63$16:                        ; Preds $B63$4                  ; Infreq
        mov       esi, DWORD PTR [esp]                          ;
        mov       eax, ebx                                      ;
        mov       ebx, DWORD PTR [esp+4]                        ;
        jmp       $B63$13       ; Prob 100%                     ;
                                ; LOE eax ebx ebp esi
$B63$21:                        ; Preds $B63$10                 ; Infreq
        mov       esi, DWORD PTR [esp]                          ;
        mov       eax, ebx                                      ;
        mov       ebx, DWORD PTR [esp+4]                        ;
        jmp       $B63$13       ; Prob 100%                     ;
        ALIGN     4
                                ; LOE eax ebx ebp esi bl bh
; mark_end;
?stripit@@YAXPAD@Z ENDP
.LN?stripit@@YAXPAD@Z:
;?stripit@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?stripit@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?stripit2@@YAXPAD@Z
; -- Begin  ?stripit2@@YAXPAD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?stripit2@@YAXPAD@Z

?stripit2@@YAXPAD@Z	PROC NEAR
; parameter 1(line): 8 + esp
$B64$1:                         ; Preds $B64$0

;;; {

$LN652:
        push      edi                                           ;1560.1
$LN653:
        mov       edi, DWORD PTR [esp+8]                        ;1559.6
$LN654:

;;; 	char *s;
;;; 	char *d;
;;; 	int l;
;;; 
;;; 	l = strlen(line);

        xor       eax, eax                                      ;1565.6
        mov       dh, BYTE PTR [edi]                            ;1565.6
        mov       ecx, edi                                      ;1565.6
        test      dh, dh                                        ;1565.6
        je        $L29          ; Prob 50%                      ;1565.6
$L30:                                                           ;
        add       ecx, 1                                        ;1565.6
        add       eax, 1                                        ;1565.6
        mov       dl, BYTE PTR [ecx]                            ;1565.6
        test      dl, dl                                        ;1565.6
        jne       $L30          ; Prob 50%                      ;1565.6
$L29:                                                           ;
                                ; LOE eax ebx ebp esi edi
$B64$16:                        ; Preds $B64$1
$LN655:
        mov       ecx, edi                                      ;1560.1
$LN656:

;;; 
;;; 	s = line;
;;; 	d = line;
;;; 
;;; 	while (l--)

        lea       edx, DWORD PTR [eax-1]                        ;1570.9
$LN657:
        test      eax, eax                                      ;1570.2
        je        $B64$10       ; Prob 10%                      ;1570.2
                                ; LOE edx ecx ebx ebp esi edi
$B64$2:                         ; Preds $B64$16
$LN658:

;;; 	{
;;; 		if (*s == 0xd || *s == 0xa || *s == ';')

        movsx     eax, BYTE PTR [edi]                           ;1572.8
$LN659:
        cmp       eax, 13                                       ;1572.3
        je        $B64$9        ; Prob 1%                       ;1572.3
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B64$4:                         ; Preds $B64$2 $B64$7
        cmp       eax, 10                                       ;1572.3
        je        $B64$9        ; Prob 10%                      ;1572.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B64$5:                         ; Preds $B64$4
        cmp       eax, 59                                       ;1572.3
        je        $B64$9        ; Prob 10%                      ;1572.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B64$6:                         ; Preds $B64$5
$LN660:

;;; 		{
;;; 			*d = '\0';
;;; 			break;
;;; 		}
;;; 
;;; //		if (!isspace(*s))
;;; 			*d++ = *s;

        mov       BYTE PTR [ecx], al                            ;1579.5
$LN661:

;;; 		s++;

        add       edi, 1                                        ;1580.3
$LN662:
        mov       eax, edx                                      ;1572.3
$LN663:
        add       ecx, 1                                        ;1579.5
$LN664:
        add       edx, -1                                       ;1570.9
$LN665:
        test      eax, eax                                      ;1570.2
        je        $B64$10       ; Prob 10%                      ;1570.2
                                ; LOE edx ecx ebx ebp esi edi
$B64$7:                         ; Preds $B64$6
$LN666:
        movsx     eax, BYTE PTR [edi]                           ;1572.8
$LN667:
        cmp       eax, 13                                       ;1572.3
        jne       $B64$4        ; Prob 90%                      ;1572.3
                                ; LOE eax edx ecx ebx ebp esi edi
$B64$9:                         ; Preds $B64$4 $B64$5 $B64$7 $B64$2
$LN668:
        mov       BYTE PTR [ecx], 0                             ;1574.4
                                ; LOE ebx ebp esi
$B64$10:                        ; Preds $B64$6 $B64$16 $B64$9

;;; 	}
;;; return;

$LN669:
        pop       edi                                           ;1582.1
        ret                                                     ;1582.1
        ALIGN     4
                                ; LOE
; mark_end;
?stripit2@@YAXPAD@Z ENDP
.LN?stripit2@@YAXPAD@Z:
;?stripit2@@YAXPAD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?stripit2@@YAXPAD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?GetC@@YAXPAD0@Z
; -- Begin  ?GetC@@YAXPAD0@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?GetC@@YAXPAD0@Z

?GetC@@YAXPAD0@Z	PROC NEAR
; parameter 1(ins): 2076 + esp
; parameter 2(output): 2080 + esp
$B65$1:                         ; Preds $B65$0

;;; {

$LN670:
        push      edi                                           ;1710.1
        push      esi                                           ;1710.1
        sub       esp, 2064                                     ;1710.1
$LN671:

;;; 	char line[2050];
;;; 	unsigned int x;
;;; 	state = STATE_SUB;
;;; 	strcpy(line, ins);

        mov       edi, DWORD PTR [esp+2076]                     ;1714.2
$LN672:
        mov       DWORD PTR ?state@@3HA, 4                      ;1713.2
$LN673:
        lea       esi, DWORD PTR [esp+8]                        ;1714.2
$L31:                                                           ;1714.2
        mov       dl, BYTE PTR [edi]                            ;1714.2
        add       edi, 1                                        ;1714.2
        mov       BYTE PTR [esi], dl                            ;1714.2
        add       esi, 1                                        ;1714.2
        test      dl, dl                                        ;1714.2
        jne       $L31          ; Prob 50%                      ;1714.2
                                ; LOE ebx ebp
$B65$2:                         ; Preds $B65$1
$LN674:

;;; 	curr_out = curr_output;

        mov       DWORD PTR ?curr_out@@3PADA, OFFSET FLAT: ?curr_output@@3PADA ;1715.2
$LN675:

;;; 	curr_output[0]='\0';
;;; 	process_code(line, line);

        lea       eax, DWORD PTR [esp+8]                        ;1717.2
        lea       edx, DWORD PTR [esp+8]                        ;1717.2
$LN676:
        mov       BYTE PTR ?curr_output@@3PADA, 0               ;1716.2
$LN677:
        call      ?process_code$@@YAPADPAD0@Z                   ;1717.2
                                ; LOE ebx ebp
$B65$3:                         ; Preds $B65$2
$LN678:

;;; 	for (x = 0; x < strlen(curr_output); x++)

        mov       edi, OFFSET FLAT: ?curr_output@@3PADA         ;1718.18
        xor       eax, eax                                      ;1718.18
        mov       dh, BYTE PTR [edi]                            ;1718.18
        mov       ecx, edi                                      ;1718.18
        test      dh, dh                                        ;1718.18
        je        $L32          ; Prob 50%                      ;1718.18
$L33:                                                           ;
        add       ecx, 1                                        ;1718.18
        add       eax, 1                                        ;1718.18
        mov       dl, BYTE PTR [ecx]                            ;1718.18
        test      dl, dl                                        ;1718.18
        jne       $L33          ; Prob 50%                      ;1718.18
$L32:                                                           ;
                                ; LOE eax ebx ebp
$B65$13:                        ; Preds $B65$3
$LN679:
        test      eax, eax                                      ;1718.2
        jbe       $B65$9        ; Prob 2%                       ;1718.2
                                ; LOE ebx ebp
$B65$4:                         ; Preds $B65$13
        mov       DWORD PTR [esp+2060], ebx                     ;
        xor       esi, esi                                      ;
        
                                ; LOE ebp esi
$B65$5:                         ; Preds $B65$14 $B65$4
$LN680:

;;; 	{
;;; 		if (curr_output[x]=='\n')

        movsx     eax, BYTE PTR ?curr_output@@3PADA[esi]        ;1720.7
$LN681:
        cmp       eax, 10                                       ;1720.3
        jne       $B65$7        ; Prob 10%                      ;1720.3
                                ; LOE ebp esi
$B65$6:                         ; Preds $B65$5
$LN682:

;;; 			curr_output[x] = ' ';

        mov       BYTE PTR ?curr_output@@3PADA[esi], 32         ;1721.4
                                ; LOE ebp esi
$B65$7:                         ; Preds $B65$6 $B65$5
$LN683:
        add       esi, 1                                        ;1718.39
$LN684:
        mov       edi, OFFSET FLAT: ?curr_output@@3PADA         ;1718.18
        xor       eax, eax                                      ;1718.18
        mov       dh, BYTE PTR [edi]                            ;1718.18
        mov       ecx, edi                                      ;1718.18
        test      dh, dh                                        ;1718.18
        je        $L34          ; Prob 50%                      ;1718.18
$L35:                                                           ;
        add       ecx, 1                                        ;1718.18
        add       eax, 1                                        ;1718.18
        mov       dl, BYTE PTR [ecx]                            ;1718.18
        test      dl, dl                                        ;1718.18
        jne       $L35          ; Prob 50%                      ;1718.18
$L34:                                                           ;
                                ; LOE eax ebp esi
$B65$14:                        ; Preds $B65$7
$LN685:
        cmp       esi, eax                                      ;1718.2
        jb        $B65$5        ; Prob 90%                      ;1718.2
                                ; LOE ebp esi
$B65$8:                         ; Preds $B65$14
        mov       ebx, DWORD PTR [esp+2060]                     ;
                                ; LOE ebx ebp
$B65$9:                         ; Preds $B65$13 $B65$8
$LN686:

;;; 	}
;;; 	strcpy(output, curr_output);

        mov       esi, DWORD PTR [esp+2080]                     ;1723.2
        mov       edi, OFFSET FLAT: ?curr_output@@3PADA         ;1723.2
$L36:                                                           ;1723.2
        mov       dl, BYTE PTR [edi]                            ;1723.2
        add       edi, 1                                        ;1723.2
        mov       BYTE PTR [esi], dl                            ;1723.2
        add       esi, 1                                        ;1723.2
        test      dl, dl                                        ;1723.2
        jne       $L36          ; Prob 50%                      ;1723.2
                                ; LOE ebx ebp
$B65$10:                        ; Preds $B65$9

;;; return;

$LN687:
        add       esp, 2064                                     ;1724.1
        pop       esi                                           ;1724.1
        pop       edi                                           ;1724.1
        ret                                                     ;1724.1
        ALIGN     4
                                ; LOE
; mark_end;
?GetC@@YAXPAD0@Z ENDP
.LN?GetC@@YAXPAD0@Z:
;?GetC@@YAXPAD0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?GetC@@YAXPAD0@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?process_code@@YAPADPAD0@Z
; -- Begin  ?process_code@@YAPADPAD0@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?process_code@@YAPADPAD0@Z

?process_code@@YAPADPAD0@Z	PROC NEAR
; parameter 1(p): eax
; parameter 2(q): edx
$B66$1:                         ; Preds $B66$0

;;; {

$LN688:
        mov       eax, DWORD PTR [esp+4]                        ;1439.1
        mov       edx, DWORD PTR [esp+8]                        ;1439.1
	PUBLIC   ?process_code$@@YAPADPAD0@Z
?process_code$@@YAPADPAD0@Z::                                   ;
        sub       esp, 12                                       ;1439.1
$LN689:

;;; 	INS_JUMP *j;
;;; 	int done;
;;; 	static INS_JUMP jump_tab[]=
;;; 	{
;;; 		{"segment", 7, process_null},
;;; 		{"ldir", 4, process_ldir},
;;; 		{"lddr", 4, process_lddr},
;;; 		{"djnz", 4, process_djnz},
;;; 		{"call", 4, process_call},
;;; 		{"push", 4, process_push},
;;; 		{"exx", 3, process_exx},
;;; 		{"inc", 3, process_inc},
;;; 		{"dec", 3, process_dec},
;;; 		{"neg", 3, process_neg},
;;; 		{"add", 3, process_add},
;;; 		{"sub", 3, process_sub},
;;; 		{"xor", 3, process_xor},
;;; 		{"and", 3, process_and},
;;; 		{"not", 3, process_not},
;;; 		{"ret", 3, process_ret},
;;; 		{"rst", 3, process_rst},
;;; 		{"pop", 3, process_pop},
;;; 		{"nop", 3, process_nop},
;;; 		{"out", 3, process_out},
;;; 		{"sbc", 3, process_sbc},
;;; 		{"adc", 3, process_adc},
;;; 		{"scf", 3, process_scf},
;;; 		{"ccf", 3, process_ccf},
;;; 		{"sra", 3, process_sra},
;;; 		{"sla", 3, process_sla},
;;; 		{"srl", 3, process_srl},
;;; 		{"sll", 3, process_sll},
;;; 		{"daa", 3, process_daa},
;;; 		{"end", 3, process_null},
;;; 		{"org", 3, process_null},
;;; 		{"rrc", 3, process_rrc},
;;; 		{"rlc", 3, process_rlc},
;;; 		{"bit", 3, process_bit},
;;; 		{"res", 3, process_res},
;;; 		{"set", 3, process_set},
;;; 		{"rr", 2, process_rr},
;;; 		{"rl", 2, process_rl},
;;; 		{"or", 2, process_or},
;;; 		{"ld", 2, process_ld},
;;; 		{"jr", 2, process_jr},
;;; 		{"jp", 2, process_jp},
;;; 		{"cp", 2, process_cp},
;;; 		{"ei", 2, process_ei},
;;; 		{"di", 2, process_di},
;;; 		{"im", 2, process_im},
;;; 		{"in", 2, process_in},
;;; 		{"ex", 2, process_ex},
;;; 
;;; 		{NULL, 0, NULL},
;;; 	};
;;; 
;;; 	if (state != STATE_SUB)//don't output code in non-code area

        mov       ecx, DWORD PTR ?state@@3HA                    ;1496.6
$LN690:
        cmp       ecx, 4                                        ;1496.2
        je        $B66$3        ; Prob 33%                      ;1496.2
                                ; LOE eax ebx ebp esi edi
$B66$2:                         ; Preds $B66$1
$LN691:

;;; 		return NULL;

        xor       eax, eax                                      ;1497.10
        add       esp, 12                                       ;1497.10
        ret                                                     ;1497.10
                                ; LOE
$B66$3:                         ; Preds $B66$1
$LN692:

;;; 
;;; 	j = jump_tab;

        mov       edx, OFFSET FLAT: jump_tab$541$0$62           ;1499.6
$LN693:

;;; 	done = 0;
;;; 	while (j->ins)

        mov       ecx, DWORD PTR [edx]                          ;1501.9
$LN694:
        test      ecx, ecx                                      ;1501.2
        je        $B66$8        ; Prob 1%                       ;1501.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B66$4:                         ; Preds $B66$3
        mov       DWORD PTR [esp+8], ebx                        ;
        mov       ebx, eax                                      ;
        mov       DWORD PTR [esp+4], esi                        ;
        mov       DWORD PTR [esp], edi                          ;
        mov       eax, ecx                                      ;
        mov       edi, edx                                      ;
        
                                ; LOE eax ebx ebp edi
$B66$5:                         ; Preds $B66$6 $B66$4
$LN695:

;;; 	{
;;; 		if (!strncmp(p, j->ins, j->len))

        mov       esi, DWORD PTR [edi+4]                        ;1503.27
        push      esi                                           ;1503.27
        push      eax                                           ;1503.27
        push      ebx                                           ;1503.27
$LN696:
        call      _strncmp                                      ;1503.8
                                ; LOE eax ebx ebp esi edi
$B66$13:                        ; Preds $B66$5
        add       esp, 12                                       ;1503.8
$LN697:
        test      eax, eax                                      ;1503.3
        je        $B66$10       ; Prob 3%                       ;1503.3
                                ; LOE ebx ebp esi edi
$B66$6:                         ; Preds $B66$13
$LN698:
        mov       eax, DWORD PTR [edi+12]                       ;1501.9
$LN699:

;;; 		{
;;; 			j->decode(p+j->len);
;;; 			done = 1;
;;; 			break;
;;; 		}
;;; 		j++;

        add       edi, 12                                       ;1509.3
$LN700:
        test      eax, eax                                      ;1501.2
        jne       $B66$5        ; Prob 98%                      ;1501.2
                                ; LOE eax ebx ebp edi
$B66$7:                         ; Preds $B66$6
        mov       esi, DWORD PTR [esp+4]                        ;
        mov       edi, DWORD PTR [esp]                          ;
        mov       eax, ebx                                      ;
        mov       ebx, DWORD PTR [esp+8]                        ;
                                ; LOE eax ebx ebp esi edi
$B66$8:                         ; Preds $B66$7 $B66$3
$LN701:
        push      eax                                           ;1439.1
        push      OFFSET FLAT: ??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@ ;1439.1
        push      DWORD PTR ?curr_out@@3PADA                    ;1439.1
$LN702:

;;; 	}
;;; 
;;; 	if (!done)
;;; 	{
;;; 		sprintf(curr_out, "UNKNOWN INSTRUCTION %s;\n", p);

        call      _sprintf                                      ;1514.3
                                ; LOE ebx ebp esi edi
$B66$14:                        ; Preds $B66$8
        add       esp, 12                                       ;1514.3
                                ; LOE ebx ebp esi edi
$B66$9:                         ; Preds $B66$15 $B66$14
$LN703:

;;; //		fflush(out);
;;; //		fflush(protoout);
;;; //		assert(0);
;;; 	}
;;; 	else
;;; 	{
;;; //		sprintf(curr_out, "\t// %s\n", q);
;;; 	}
;;; 
;;; return NULL;

        xor       eax, eax                                      ;1524.8
        add       esp, 12                                       ;1524.8
        ret                                                     ;1524.8
                                ; LOE
$B66$10:                        ; Preds $B66$13                 ; Infreq
        mov       eax, ebx                                      ;
        mov       ebx, DWORD PTR [esp+8]                        ;
        mov       ecx, esi                                      ;
        mov       esi, DWORD PTR [esp+4]                        ;
        mov       edx, edi                                      ;
$LN704:
        add       eax, ecx                                      ;1505.14
        mov       edi, DWORD PTR [esp]                          ;
        push      eax                                           ;1505.14
$LN705:
        call      DWORD PTR [edx+8]                             ;1505.4
                                ; LOE ebx ebp esi edi bl bh
$B66$15:                        ; Preds $B66$10                 ; Infreq
        pop       ecx                                           ;1505.4
        jmp       $B66$9        ; Prob 100%                     ;1505.4
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?process_code@@YAPADPAD0@Z ENDP
.LN?process_code@@YAPADPAD0@Z:
;?process_code@@YAPADPAD0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
jump_tab$541$0$62	DD	OFFSET FLAT: ??_C@_07A@segment?$AA@
	DD	7
	DD	OFFSET FLAT: ?process_null@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_04A@ldir?$AA@
	DD	4
	DD	OFFSET FLAT: ?process_ldir@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_04A@lddr?$AA@
	DD	4
	DD	OFFSET FLAT: ?process_lddr@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_04A@djnz?$AA@
	DD	4
	DD	OFFSET FLAT: ?process_djnz@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_04A@call?$AA@
	DD	4
	DD	OFFSET FLAT: ?process_call@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_04A@push?$AA@
	DD	4
	DD	OFFSET FLAT: ?process_push@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@exx?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_exx@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@inc?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_inc@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@dec?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_dec@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@neg?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_neg@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@add?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_add@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@sub?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_sub@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@xor?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_xor@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@and?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_and@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@not?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_not@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@ret?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_ret@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@rst?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_rst@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@pop?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_pop@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@nop?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_nop@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@out?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_out@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@sbc?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_sbc@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@adc?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_adc@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@scf?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_scf@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@ccf?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_ccf@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@sra?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_sra@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@sla?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_sla@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@srl?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_srl@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@sll?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_sll@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@daa?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_daa@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@end?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_null@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@org?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_null@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@rrc?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_rrc@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@rlc?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_rlc@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@bit?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_bit@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@res?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_res@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_03A@set?$AA@
	DD	3
	DD	OFFSET FLAT: ?process_set@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@rr?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_rr@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@rl?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_rl@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@or?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_or@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@ld?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_ld@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@jr?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_jr@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@jp?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_jp@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@cp?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_cp@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@ei?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_ei@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@di?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_di@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@im?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_im@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@in?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_in@@YAXPAD@Z
	DD	OFFSET FLAT: ??_C@_02A@ex?$AA@
	DD	2
	DD	OFFSET FLAT: ?process_ex@@YAXPAD@Z
	DD	0
	DD	0
	DD	0
_DATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?process_code@@YAPADPAD0@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
	ALIGN 004H
	PUBLIC ?curr_label@@3PADA
?curr_label@@3PADA	DB ?	; pad
	ORG $+2048	; pad
	DB ?	; pad
	DD 7 DUP (?)	; pad
	DB 2 DUP (?)	; pad
	PUBLIC ?curr_output@@3PADA
?curr_output@@3PADA	DB ?	; pad
	ORG $+16382	; pad
	DB ?	; pad
	DB ?	; pad
	ORG $+510	; pad
	DB ?	; pad
	PUBLIC ?reg_dst_wks@@3PADA
?reg_dst_wks@@3PADA	DB ?	; pad
	ORG $+254	; pad
	DB ?	; pad
	PUBLIC ?reg_src_wks@@3PADA
?reg_src_wks@@3PADA	DB ?	; pad
	ORG $+254	; pad
	DB ?	; pad
	PUBLIC ?curr_out@@3PADA
?curr_out@@3PADA	DD 1 DUP (?)	; pad
	PUBLIC ?label_line@@3HA
?label_line@@3HA	DD 1 DUP (?)	; pad
	PUBLIC ?state@@3HA
?state@@3HA	DD 1 DUP (?)	; pad
	PUBLIC ?array@@3HA
?array@@3HA	DD 1 DUP (?)	; pad
	PUBLIC ?glob_array@@3HA
?glob_array@@3HA	DD 1 DUP (?)	; pad
	PUBLIC ?last_state@@3HA
?last_state@@3HA	DD 1 DUP (?)	; pad
	PUBLIC ?fixnum_wks@@3PADA
?fixnum_wks@@3PADA	DD 8 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
	DD 5 DUP (0)	; pad
	PUBLIC ?regs@@3PAUREG_THING@@A
?regs@@3PAUREG_THING@@A	DD	OFFSET FLAT: ??_C@_03A@af?8?$AA@
	DD	OFFSET FLAT: ??_C@_09A@exregs?4af?$AA@
	DD	OFFSET FLAT: ??_C@_02A@af?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4af?$AA@
	DD	OFFSET FLAT: ??_C@_03A@bc?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4bc?$AA@
	DD	OFFSET FLAT: ??_C@_03A@de?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4de?$AA@
	DD	OFFSET FLAT: ??_C@_03A@hl?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4hl?$AA@
	DD	OFFSET FLAT: ??_C@_03A@sp?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4sp?$AA@
	DD	OFFSET FLAT: ??_C@_02A@bc?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4bc?$AA@
	DD	OFFSET FLAT: ??_C@_02A@de?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4de?$AA@
	DD	OFFSET FLAT: ??_C@_02A@hl?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4hl?$AA@
	DD	OFFSET FLAT: ??_C@_02A@sp?$AA@
	DD	OFFSET FLAT: ??_C@_07A@regs?4sp?$AA@
	DD	OFFSET FLAT: ??_C@_02A@ix?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@ixiyregs?4ix?$AA@
	DD	OFFSET FLAT: ??_C@_02A@iy?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@ixiyregs?4iy?$AA@
	DD	OFFSET FLAT: ??_C@_01A@a?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4a?$AA@
	DD	OFFSET FLAT: ??_C@_01A@f?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4f?$AA@
	DD	OFFSET FLAT: ??_C@_01A@b?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4b?$AA@
	DD	OFFSET FLAT: ??_C@_01A@c?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4c?$AA@
	DD	OFFSET FLAT: ??_C@_01A@d?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4d?$AA@
	DD	OFFSET FLAT: ??_C@_01A@e?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4e?$AA@
	DD	OFFSET FLAT: ??_C@_01A@h?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4h?$AA@
	DD	OFFSET FLAT: ??_C@_01A@l?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4l?$AA@
	DD	OFFSET FLAT: ??_C@_01A@i?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4i?$AA@
	DD	OFFSET FLAT: ??_C@_01A@r?$AA@
	DD	OFFSET FLAT: ??_C@_06A@regs?4r?$AA@
	DD	0
	DD	0
_DATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@af?8?$AA@
;??_C@_03A@af?8?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@af?8?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@af?8?$AA@
??_C@_03A@af?8?$AA@	DB	97
	DB	102
	DB	39
	DB	0
;??_C@_03A@af?8?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@exregs?4af?$AA@
;??_C@_09A@exregs?4af?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@exregs?4af?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@exregs?4af?$AA@
??_C@_09A@exregs?4af?$AA@	DB	101
	DB	120
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	102
	DB	0
;??_C@_09A@exregs?4af?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@af?$AA@
;??_C@_02A@af?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@af?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@af?$AA@
??_C@_02A@af?$AA@	DB	97
	DB	102
	DB	0
;??_C@_02A@af?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4af?$AA@
;??_C@_07A@regs?4af?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@regs?4af?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4af?$AA@
??_C@_07A@regs?4af?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	102
	DB	0
;??_C@_07A@regs?4af?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bc?$CJ?$AA@
;??_C@_03A@bc?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@bc?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bc?$CJ?$AA@
??_C@_03A@bc?$CJ?$AA@	DB	98
	DB	99
	DB	41
	DB	0
;??_C@_03A@bc?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4bc?$AA@
;??_C@_07A@regs?4bc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@regs?4bc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4bc?$AA@
??_C@_07A@regs?4bc?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	98
	DB	99
	DB	0
;??_C@_07A@regs?4bc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@de?$CJ?$AA@
;??_C@_03A@de?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@de?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@de?$CJ?$AA@
??_C@_03A@de?$CJ?$AA@	DB	100
	DB	101
	DB	41
	DB	0
;??_C@_03A@de?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4de?$AA@
;??_C@_07A@regs?4de?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@regs?4de?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4de?$AA@
??_C@_07A@regs?4de?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	100
	DB	101
	DB	0
;??_C@_07A@regs?4de?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@hl?$CJ?$AA@
;??_C@_03A@hl?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@hl?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@hl?$CJ?$AA@
??_C@_03A@hl?$CJ?$AA@	DB	104
	DB	108
	DB	41
	DB	0
;??_C@_03A@hl?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4hl?$AA@
;??_C@_07A@regs?4hl?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@regs?4hl?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4hl?$AA@
??_C@_07A@regs?4hl?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	104
	DB	108
	DB	0
;??_C@_07A@regs?4hl?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sp?$CJ?$AA@
;??_C@_03A@sp?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sp?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sp?$CJ?$AA@
??_C@_03A@sp?$CJ?$AA@	DB	115
	DB	112
	DB	41
	DB	0
;??_C@_03A@sp?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4sp?$AA@
;??_C@_07A@regs?4sp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@regs?4sp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@regs?4sp?$AA@
??_C@_07A@regs?4sp?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	115
	DB	112
	DB	0
;??_C@_07A@regs?4sp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@bc?$AA@
;??_C@_02A@bc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@bc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@bc?$AA@
??_C@_02A@bc?$AA@	DB	98
	DB	99
	DB	0
;??_C@_02A@bc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@de?$AA@
;??_C@_02A@de?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@de?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@de?$AA@
??_C@_02A@de?$AA@	DB	100
	DB	101
	DB	0
;??_C@_02A@de?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@hl?$AA@
;??_C@_02A@hl?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@hl?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@hl?$AA@
??_C@_02A@hl?$AA@	DB	104
	DB	108
	DB	0
;??_C@_02A@hl?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@sp?$AA@
;??_C@_02A@sp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@sp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@sp?$AA@
??_C@_02A@sp?$AA@	DB	115
	DB	112
	DB	0
;??_C@_02A@sp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ix?$AA@
;??_C@_02A@ix?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@ix?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ix?$AA@
??_C@_02A@ix?$AA@	DB	105
	DB	120
	DB	0
;??_C@_02A@ix?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ixiyregs?4ix?$AA@
;??_C@_0M@A@ixiyregs?4ix?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@ixiyregs?4ix?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ixiyregs?4ix?$AA@
??_C@_0M@A@ixiyregs?4ix?$AA@	DB	105
	DB	120
	DB	105
	DB	121
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	105
	DB	120
	DB	0
;??_C@_0M@A@ixiyregs?4ix?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@iy?$AA@
;??_C@_02A@iy?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@iy?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@iy?$AA@
??_C@_02A@iy?$AA@	DB	105
	DB	121
	DB	0
;??_C@_02A@iy?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ixiyregs?4iy?$AA@
;??_C@_0M@A@ixiyregs?4iy?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@ixiyregs?4iy?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ixiyregs?4iy?$AA@
??_C@_0M@A@ixiyregs?4iy?$AA@	DB	105
	DB	120
	DB	105
	DB	121
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	105
	DB	121
	DB	0
;??_C@_0M@A@ixiyregs?4iy?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@a?$AA@
;??_C@_01A@a?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@a?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@a?$AA@
??_C@_01A@a?$AA@	DB	97
	DB	0
;??_C@_01A@a?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4a?$AA@
;??_C@_06A@regs?4a?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4a?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4a?$AA@
??_C@_06A@regs?4a?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	0
;??_C@_06A@regs?4a?$AA@	ENDS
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
;	COMDAT ??_C@_06A@regs?4f?$AA@
;??_C@_06A@regs?4f?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4f?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4f?$AA@
??_C@_06A@regs?4f?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	0
;??_C@_06A@regs?4f?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@b?$AA@
;??_C@_01A@b?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@b?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@b?$AA@
??_C@_01A@b?$AA@	DB	98
	DB	0
;??_C@_01A@b?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4b?$AA@
;??_C@_06A@regs?4b?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4b?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4b?$AA@
??_C@_06A@regs?4b?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	98
	DB	0
;??_C@_06A@regs?4b?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@c?$AA@
;??_C@_01A@c?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@c?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@c?$AA@
??_C@_01A@c?$AA@	DB	99
	DB	0
;??_C@_01A@c?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4c?$AA@
;??_C@_06A@regs?4c?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4c?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4c?$AA@
??_C@_06A@regs?4c?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	99
	DB	0
;??_C@_06A@regs?4c?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@d?$AA@
;??_C@_01A@d?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@d?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@d?$AA@
??_C@_01A@d?$AA@	DB	100
	DB	0
;??_C@_01A@d?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4d?$AA@
;??_C@_06A@regs?4d?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4d?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4d?$AA@
??_C@_06A@regs?4d?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	100
	DB	0
;??_C@_06A@regs?4d?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@e?$AA@
;??_C@_01A@e?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@e?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@e?$AA@
??_C@_01A@e?$AA@	DB	101
	DB	0
;??_C@_01A@e?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4e?$AA@
;??_C@_06A@regs?4e?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4e?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4e?$AA@
??_C@_06A@regs?4e?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	101
	DB	0
;??_C@_06A@regs?4e?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@h?$AA@
;??_C@_01A@h?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@h?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@h?$AA@
??_C@_01A@h?$AA@	DB	104
	DB	0
;??_C@_01A@h?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4h?$AA@
;??_C@_06A@regs?4h?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4h?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4h?$AA@
??_C@_06A@regs?4h?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	104
	DB	0
;??_C@_06A@regs?4h?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@l?$AA@
;??_C@_01A@l?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@l?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@l?$AA@
??_C@_01A@l?$AA@	DB	108
	DB	0
;??_C@_01A@l?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4l?$AA@
;??_C@_06A@regs?4l?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4l?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4l?$AA@
??_C@_06A@regs?4l?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	108
	DB	0
;??_C@_06A@regs?4l?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@i?$AA@
;??_C@_01A@i?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@i?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@i?$AA@
??_C@_01A@i?$AA@	DB	105
	DB	0
;??_C@_01A@i?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4i?$AA@
;??_C@_06A@regs?4i?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4i?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4i?$AA@
??_C@_06A@regs?4i?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	105
	DB	0
;??_C@_06A@regs?4i?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@r?$AA@
;??_C@_01A@r?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@r?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@r?$AA@
??_C@_01A@r?$AA@	DB	114
	DB	0
;??_C@_01A@r?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4r?$AA@
;??_C@_06A@regs?4r?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@regs?4r?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@regs?4r?$AA@
??_C@_06A@regs?4r?$AA@	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	114
	DB	0
;??_C@_06A@regs?4r?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@locret_?$AA@
;??_C@_07A@locret_?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@locret_?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@locret_?$AA@
??_C@_07A@locret_?$AA@	DB	108
	DB	111
	DB	99
	DB	114
	DB	101
	DB	116
	DB	95
	DB	0
;??_C@_07A@locret_?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@sub_?$AA@
;??_C@_04A@sub_?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@sub_?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@sub_?$AA@
??_C@_04A@sub_?$AA@	DB	115
	DB	117
	DB	98
	DB	95
	DB	0
;??_C@_04A@sub_?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@loc_?$AA@
;??_C@_04A@loc_?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@loc_?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@loc_?$AA@
??_C@_04A@loc_?$AA@	DB	108
	DB	111
	DB	99
	DB	95
	DB	0
;??_C@_04A@loc_?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@return?$DL?6?$HN?6?$AA@
;??_C@_0L@A@return?$DL?6?$HN?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@return?$DL?6?$HN?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@return?$DL?6?$HN?6?$AA@
??_C@_0L@A@return?$DL?6?$HN?6?$AA@	DB	114
	DB	101
	DB	116
	DB	117
	DB	114
	DB	110
	DB	59
	DB	10
	DB	125
	DB	10
	DB	0
;??_C@_0L@A@return?$DL?6?$HN?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?$HN?$DL?6?$AA@
;??_C@_03A@?$HN?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?$HN?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?$HN?$DL?6?$AA@
??_C@_03A@?$HN?$DL?6?$AA@	DB	125
	DB	59
	DB	10
	DB	0
;??_C@_03A@?$HN?$DL?6?$AA@	ENDS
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
;	COMDAT ??_C@_04A@0x?$CFx?$AA@
;??_C@_04A@0x?$CFx?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@0x?$CFx?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@0x?$CFx?$AA@
??_C@_04A@0x?$CFx?$AA@	DB	48
	DB	120
	DB	37
	DB	120
	DB	0
;??_C@_04A@0x?$CFx?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@0x?$CF0?$CKX?$AA@
;??_C@_06A@0x?$CF0?$CKX?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@0x?$CF0?$CKX?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@0x?$CF0?$CKX?$AA@
??_C@_06A@0x?$CF0?$CKX?$AA@	DB	48
	DB	120
	DB	37
	DB	48
	DB	42
	DB	88
	DB	0
;??_C@_06A@0x?$CF0?$CKX?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@p?$AA@
;??_C@_01A@p?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@p?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@p?$AA@
??_C@_01A@p?$AA@	DB	112
	DB	0
;??_C@_01A@p?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?4?2z80toC?4cpp?$AA@
;??_C@_0N@A@?4?2z80toC?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@?4?2z80toC?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?4?2z80toC?4cpp?$AA@
??_C@_0N@A@?4?2z80toC?4cpp?$AA@	DB	46
	DB	92
	DB	122
	DB	56
	DB	48
	DB	116
	DB	111
	DB	67
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0N@A@?4?2z80toC?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$HN?$DL?6?6?$AA@
;??_C@_04A@?$HN?$DL?6?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?$HN?$DL?6?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$HN?$DL?6?6?$AA@
??_C@_04A@?$HN?$DL?6?6?$AA@	DB	125
	DB	59
	DB	10
	DB	10
	DB	0
;??_C@_04A@?$HN?$DL?6?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@
;??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@
??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@	DB	117
	DB	110
	DB	115
	DB	105
	DB	103
	DB	110
	DB	101
	DB	100
	DB	32
	DB	37
	DB	115
	DB	32
	DB	37
	DB	115
	DB	91
	DB	37
	DB	115
	DB	93
	DB	32
	DB	61
	DB	10
	DB	9
	DB	123
	DB	0
;??_C@_0BI@A@unsigned?5?$CFs?5?$CFs?$FL?$CFs?$FN?5?$DN?6?7?$HL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?7?$AA@
;??_C@_01A@?7?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@?7?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@?7?$AA@
??_C@_01A@?7?$AA@	DB	9
	DB	0
;??_C@_01A@?7?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?$CFs?0?$AA@
;??_C@_03A@?$CFs?0?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?$CFs?0?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?$CFs?0?$AA@
??_C@_03A@?$CFs?0?$AA@	DB	37
	DB	115
	DB	44
	DB	0
;??_C@_03A@?$CFs?0?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?1?1?$CFs?0?$AA@
;??_C@_05A@?1?1?$CFs?0?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?1?1?$CFs?0?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?1?1?$CFs?0?$AA@
??_C@_05A@?1?1?$CFs?0?$AA@	DB	47
	DB	47
	DB	37
	DB	115
	DB	44
	DB	0
;??_C@_05A@?1?1?$CFs?0?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@
;??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@
??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@	DB	117
	DB	110
	DB	115
	DB	105
	DB	103
	DB	110
	DB	101
	DB	100
	DB	32
	DB	37
	DB	115
	DB	32
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	0
;??_C@_0BC@A@unsigned?5?$CFs?5?$CFs?5?$DN?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?0?6?$AA@
;??_C@_04A@?$CFs?0?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?$CFs?0?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?0?6?$AA@
??_C@_04A@?$CFs?0?6?$AA@	DB	37
	DB	115
	DB	44
	DB	10
	DB	0
;??_C@_04A@?$CFs?0?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?$DL?6?$AA@
;??_C@_04A@?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CFs?$DL?6?$AA@
??_C@_04A@?$CFs?$DL?6?$AA@	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_04A@?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?1?1?$CFs?$DL?6?$AA@
;??_C@_06A@?1?1?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@?1?1?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?1?1?$CFs?$DL?6?$AA@
??_C@_06A@?1?1?$CFs?$DL?6?$AA@	DB	47
	DB	47
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_06A@?1?1?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@char?5?$AA@
;??_C@_05A@char?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@char?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@char?5?$AA@
??_C@_05A@char?5?$AA@	DB	99
	DB	104
	DB	97
	DB	114
	DB	32
	DB	0
;??_C@_05A@char?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@db?$AA@
;??_C@_02A@db?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@db?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@db?$AA@
??_C@_02A@db?$AA@	DB	100
	DB	98
	DB	0
;??_C@_02A@db?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@short?$AA@
;??_C@_05A@short?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@short?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@short?$AA@
??_C@_05A@short?$AA@	DB	115
	DB	104
	DB	111
	DB	114
	DB	116
	DB	0
;??_C@_05A@short?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@dw?$AA@
;??_C@_02A@dw?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@dw?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@dw?$AA@
??_C@_02A@dw?$AA@	DB	100
	DB	119
	DB	0
;??_C@_02A@dw?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@int?5?5?$AA@
;??_C@_05A@int?5?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@int?5?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@int?5?5?$AA@
??_C@_05A@int?5?5?$AA@	DB	105
	DB	110
	DB	116
	DB	32
	DB	32
	DB	0
;??_C@_05A@int?5?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@dd?$AA@
;??_C@_02A@dd?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@dd?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@dd?$AA@
??_C@_02A@dd?$AA@	DB	100
	DB	100
	DB	0
;??_C@_02A@dd?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@q?$AA@
;??_C@_01A@q?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_01A@q?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_01A@q?$AA@
??_C@_01A@q?$AA@	DB	113
	DB	0
;??_C@_01A@q?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@
;??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@
??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@	DB	47
	DB	47
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	45
	DB	10
	DB	0
;??_C@_0FK@A@?1?1?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?9?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?1?1?6?$AA@
;??_C@_03A@?1?1?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?1?1?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?1?1?6?$AA@
??_C@_03A@?1?1?6?$AA@	DB	47
	DB	47
	DB	10
	DB	0
;??_C@_03A@?1?1?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@
;??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@
??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@	DB	118
	DB	111
	DB	105
	DB	100
	DB	32
	DB	95
	DB	37
	DB	115
	DB	40
	DB	41
	DB	10
	DB	123
	DB	10
	DB	0
;??_C@_0O@A@void?5_?$CFs?$CI?$CJ?6?$HL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?6?$CFs?3?6?$AA@
;??_C@_05A@?6?$CFs?3?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?6?$CFs?3?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?6?$CFs?3?6?$AA@
??_C@_05A@?6?$CFs?3?6?$AA@	DB	10
	DB	37
	DB	115
	DB	58
	DB	10
	DB	0
;??_C@_05A@?6?$CFs?3?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@
;??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@
??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	91
	DB	37
	DB	115
	DB	93
	DB	0
;??_C@_0L@A@memory?$FL?$CFs?$FN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CFs?$AA@
;??_C@_02A@?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?$CFs?$AA@
??_C@_02A@?$CFs?$AA@	DB	37
	DB	115
	DB	0
;??_C@_02A@?$CFs?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@
;??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@
??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@	DB	9
	DB	103
	DB	101
	DB	116
	DB	95
	DB	102
	DB	108
	DB	97
	DB	103
	DB	115
	DB	40
	DB	41
	DB	59
	DB	10
	DB	0
;??_C@_0P@A@?7get_flags?$CI?$CJ?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@
;??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@
??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	33
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	37
	DB	115
	DB	70
	DB	41
	DB	41
	DB	10
	DB	9
	DB	9
	DB	0
;??_C@_0BP@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@
;??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@
??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	37
	DB	115
	DB	70
	DB	41
	DB	10
	DB	9
	DB	9
	DB	0
;??_C@_0BM@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@
;??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@
??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_09A@?7?$CFs?5?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@
;??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@
??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@	DB	9
	DB	95
	DB	37
	DB	115
	DB	40
	DB	41
	DB	59
	DB	0
;??_C@_07A@?7_?$CFs?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@
;??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@
??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@	DB	9
	DB	119
	DB	104
	DB	105
	DB	108
	DB	101
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	98
	DB	99
	DB	45
	DB	45
	DB	41
	DB	10
	DB	9
	DB	9
	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	91
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	100
	DB	101
	DB	43
	DB	43
	DB	93
	DB	32
	DB	61
	DB	32
	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	91
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	104
	DB	108
	DB	43
	DB	43
	DB	93
	DB	59
	DB	0
;??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?$CL?$CL?$FN?5?$DN?5memory?$FLregs?4hl?$CL?$CL?$FN?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@
;??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@
??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@	DB	9
	DB	119
	DB	104
	DB	105
	DB	108
	DB	101
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	98
	DB	99
	DB	45
	DB	45
	DB	41
	DB	10
	DB	9
	DB	9
	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	91
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	100
	DB	101
	DB	45
	DB	45
	DB	93
	DB	32
	DB	61
	DB	32
	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	91
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	104
	DB	108
	DB	45
	DB	45
	DB	93
	DB	59
	DB	0
;??_C@_0DM@A@?7while?5?$CIregs?4bc?9?9?$CJ?6?7?7memory?$FLregs?4de?9?9?$FN?5?$DN?5memory?$FLregs?4hl?9?9?$FN?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@
;??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@
??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	43
	DB	43
	DB	59
	DB	0
;??_C@_06A@?7?$CFs?$CL?$CL?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CFs?9?9?$DL?$AA@
;??_C@_06A@?7?$CFs?9?9?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@?7?$CFs?9?9?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CFs?9?9?$DL?$AA@
??_C@_06A@?7?$CFs?9?9?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	45
	DB	45
	DB	59
	DB	0
;??_C@_06A@?7?$CFs?9?9?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@
;??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@
??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@	DB	9
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	32
	DB	61
	DB	32
	DB	45
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	59
	DB	0
;??_C@_0BD@A@?7regs?4a?5?$DN?5?9regs?4a?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	45
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$DN?5?9?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	43
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$CL?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	45
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?9?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
;??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	45
	DB	61
	DB	32
	DB	37
	DB	115
	DB	32
	DB	43
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	38
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	41
	DB	59
	DB	0
;??_C@_0BP@A@?7?$CFs?5?9?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
;??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@
??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	43
	DB	61
	DB	32
	DB	37
	DB	115
	DB	32
	DB	43
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	38
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	41
	DB	59
	DB	0
;??_C@_0BP@A@?7?$CFs?5?$CL?$DN?5?$CFs?5?$CL?5?$CIregs?4f?$CGFLAGS_CF?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	38
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$CG?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	124
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$HM?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	94
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$FO?$DN?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@
;??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@
??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@	DB	9
	DB	115
	DB	101
	DB	116
	DB	95
	DB	102
	DB	108
	DB	97
	DB	103
	DB	115
	DB	40
	DB	37
	DB	115
	DB	44
	DB	32
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0BE@A@?7set_flags?$CI?$CFs?0?5?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@
;??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@
??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	126
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0L@A@?7?$CFs?5?$DN?5?$HO?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?1?1rst?5?$CFs?$AA@
;??_C@_09A@?7?1?1rst?5?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@?7?1?1rst?5?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?1?1rst?5?$CFs?$AA@
??_C@_09A@?7?1?1rst?5?$CFs?$AA@	DB	9
	DB	47
	DB	47
	DB	114
	DB	115
	DB	116
	DB	32
	DB	37
	DB	115
	DB	0
;??_C@_09A@?7?1?1rst?5?$CFs?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@return?$DL?$AA@
;??_C@_07A@return?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@return?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@return?$DL?$AA@
??_C@_07A@return?$DL?$AA@	DB	114
	DB	101
	DB	116
	DB	117
	DB	114
	DB	110
	DB	59
	DB	0
;??_C@_07A@return?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@
;??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@
??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@	DB	9
	DB	103
	DB	111
	DB	116
	DB	111
	DB	32
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_0L@A@?7goto?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
;??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	33
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	37
	DB	115
	DB	70
	DB	41
	DB	41
	DB	10
	DB	9
	DB	9
	DB	103
	DB	111
	DB	116
	DB	111
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0CH@A@?7if?5?$CI?$CB?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
;??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	37
	DB	115
	DB	70
	DB	41
	DB	10
	DB	9
	DB	9
	DB	103
	DB	111
	DB	116
	DB	111
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0CE@A@?7if?5?$CIregs?4f?5?$CG?5FLAGS_?$CFsF?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?7?1?1ei?$AA@
;??_C@_05A@?7?1?1ei?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?7?1?1ei?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?7?1?1ei?$AA@
??_C@_05A@?7?1?1ei?$AA@	DB	9
	DB	47
	DB	47
	DB	101
	DB	105
	DB	0
;??_C@_05A@?7?1?1ei?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?7?1?1di?$AA@
;??_C@_05A@?7?1?1di?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@?7?1?1di?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@?7?1?1di?$AA@
??_C@_05A@?7?1?1di?$AA@	DB	9
	DB	47
	DB	47
	DB	100
	DB	105
	DB	0
;??_C@_05A@?7?1?1di?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?7?1?1im?5?$CFs?$AA@
;??_C@_08A@?7?1?1im?5?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@?7?1?1im?5?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?7?1?1im?5?$CFs?$AA@
??_C@_08A@?7?1?1im?5?$CFs?$AA@	DB	9
	DB	47
	DB	47
	DB	105
	DB	109
	DB	32
	DB	37
	DB	115
	DB	0
;??_C@_08A@?7?1?1im?5?$CFs?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@
;??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@
??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	114
	DB	99
	DB	40
	DB	38
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	41
	DB	59
	DB	0
;??_C@_0BA@A@?7rorc?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@
;??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@
??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	114
	DB	99
	DB	40
	DB	38
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0M@A@?7rorc?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@
;??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@
??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	108
	DB	99
	DB	40
	DB	38
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	41
	DB	59
	DB	0
;??_C@_0BA@A@?7rolc?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@
;??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@
??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	108
	DB	99
	DB	40
	DB	38
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0M@A@?7rolc?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@
;??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@
??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	114
	DB	40
	DB	38
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	41
	DB	59
	DB	0
;??_C@_0P@A@?7ror?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@
;??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@
??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	114
	DB	40
	DB	38
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0L@A@?7ror?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@
;??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@
??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	108
	DB	40
	DB	38
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	97
	DB	41
	DB	59
	DB	0
;??_C@_0P@A@?7rol?$CI?$CGregs?4a?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@
;??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@
??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@	DB	9
	DB	114
	DB	111
	DB	108
	DB	40
	DB	38
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0L@A@?7rol?$CI?$CG?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
;??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@
??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	45
	DB	45
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	98
	DB	41
	DB	10
	DB	9
	DB	9
	DB	103
	DB	111
	DB	116
	DB	111
	DB	32
	DB	37
	DB	115
	DB	59
	DB	0
;??_C@_0BK@A@?7if?5?$CI?9?9regs?4b?$CJ?6?7?7goto?5?$CFs?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@
;??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@
??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@	DB	9
	DB	112
	DB	117
	DB	115
	DB	104
	DB	40
	DB	37
	DB	115
	DB	41
	DB	59
	DB	0
;??_C@_0L@A@?7push?$CI?$CFs?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@
;??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@
??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	112
	DB	111
	DB	112
	DB	40
	DB	41
	DB	59
	DB	0
;??_C@_0N@A@?7?$CFs?5?$DN?5pop?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?1?1out?5?$CFs?$AA@
;??_C@_09A@?7?1?1out?5?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@?7?1?1out?5?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?1?1out?5?$CFs?$AA@
??_C@_09A@?7?1?1out?5?$CFs?$AA@	DB	9
	DB	47
	DB	47
	DB	111
	DB	117
	DB	116
	DB	32
	DB	37
	DB	115
	DB	0
;??_C@_09A@?7?1?1out?5?$CFs?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?7?1?1in?5?$CFs?$AA@
;??_C@_08A@?7?1?1in?5?$CFs?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@?7?1?1in?5?$CFs?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?7?1?1in?5?$CFs?$AA@
??_C@_08A@?7?1?1in?5?$CFs?$AA@	DB	9
	DB	47
	DB	47
	DB	105
	DB	110
	DB	32
	DB	37
	DB	115
	DB	0
;??_C@_08A@?7?1?1in?5?$CFs?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@
;??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@
??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@	DB	9
	DB	101
	DB	120
	DB	120
	DB	40
	DB	41
	DB	59
	DB	0
;??_C@_07A@?7exx?$CI?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?7?$HL?6?$AA@
;??_C@_03A@?7?$HL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@?7?$HL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@?7?$HL?6?$AA@
??_C@_03A@?7?$HL?6?$AA@	DB	9
	DB	123
	DB	10
	DB	0
;??_C@_03A@?7?$HL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@
;??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@
??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@	DB	9
	DB	105
	DB	110
	DB	116
	DB	32
	DB	116
	DB	109
	DB	112
	DB	61
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_0O@A@?7int?5tmp?$DN?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@
;??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@
??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_0L@A@?7?$CFs?5?$DN?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@
;??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@
??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	116
	DB	109
	DB	112
	DB	59
	DB	10
	DB	0
;??_C@_0M@A@?7?$CFs?5?$DN?5tmp?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?7?$HN?$AA@
;??_C@_02A@?7?$HN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@?7?$HN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@?7?$HN?$AA@
??_C@_02A@?7?$HN?$AA@	DB	9
	DB	125
	DB	0
;??_C@_02A@?7?$HN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@
;??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@
??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@	DB	9
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	124
	DB	61
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	59
	DB	0
;??_C@_0BF@A@?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@
;??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@
??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@	DB	9
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	61
	DB	32
	DB	126
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	59
	DB	0
;??_C@_0BG@A@?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@
;??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@
??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	40
	DB	105
	DB	110
	DB	116
	DB	41
	DB	37
	DB	115
	DB	62
	DB	62
	DB	49
	DB	59
	DB	0
;??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DO?$DO1?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@
;??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@
??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	40
	DB	105
	DB	110
	DB	116
	DB	41
	DB	37
	DB	115
	DB	60
	DB	60
	DB	49
	DB	59
	DB	0
;??_C@_0BC@A@?7?$CFs?5?$DN?5?$CIint?$CJ?$CFs?$DM?$DM1?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@
;??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@
??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	37
	DB	115
	DB	62
	DB	62
	DB	49
	DB	59
	DB	0
;??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DO?$DO1?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@
;??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@
??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	61
	DB	32
	DB	37
	DB	115
	DB	60
	DB	60
	DB	49
	DB	59
	DB	0
;??_C@_0N@A@?7?$CFs?5?$DN?5?$CFs?$DM?$DM1?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@
;??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@
??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@	DB	9
	DB	97
	DB	115
	DB	115
	DB	101
	DB	114
	DB	116
	DB	40
	DB	48
	DB	41
	DB	59
	DB	0
;??_C@_0M@A@?7assert?$CI0?$CJ?$DL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@
;??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@
??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@	DB	9
	DB	105
	DB	102
	DB	32
	DB	40
	DB	37
	DB	115
	DB	32
	DB	38
	DB	32
	DB	40
	DB	49
	DB	60
	DB	60
	DB	37
	DB	115
	DB	41
	DB	41
	DB	10
	DB	9
	DB	9
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	124
	DB	61
	DB	32
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	59
	DB	10
	DB	9
	DB	101
	DB	108
	DB	115
	DB	101
	DB	10
	DB	9
	DB	9
	DB	114
	DB	101
	DB	103
	DB	115
	DB	46
	DB	102
	DB	32
	DB	38
	DB	61
	DB	32
	DB	126
	DB	70
	DB	76
	DB	65
	DB	71
	DB	83
	DB	95
	DB	67
	DB	70
	DB	59
	DB	10
	DB	0
;??_C@_0EH@A@?7if?5?$CI?$CFs?5?$CG?5?$CI1?$DM?$DM?$CFs?$CJ?$CJ?6?7?7regs?4f?5?$HM?$DN?5FLAGS_CF?$DL?6?7else?6?7?7regs?4f?5?$CG?$DN?5?$HOFLAGS_CF?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@
;??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@
??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	38
	DB	61
	DB	32
	DB	126
	DB	40
	DB	49
	DB	60
	DB	60
	DB	37
	DB	115
	DB	41
	DB	59
	DB	10
	DB	0
;??_C@_0BC@A@?7?$CFs?5?$CG?$DN?5?$HO?$CI1?$DM?$DM?$CFs?$CJ?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@
;??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@
??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	124
	DB	61
	DB	32
	DB	49
	DB	60
	DB	60
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_0P@A@?7?$CFs?5?$HM?$DN?51?$DM?$DM?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@segment?$AA@
;??_C@_07A@segment?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@segment?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@segment?$AA@
??_C@_07A@segment?$AA@	DB	115
	DB	101
	DB	103
	DB	109
	DB	101
	DB	110
	DB	116
	DB	0
;??_C@_07A@segment?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@ldir?$AA@
;??_C@_04A@ldir?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@ldir?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@ldir?$AA@
??_C@_04A@ldir?$AA@	DB	108
	DB	100
	DB	105
	DB	114
	DB	0
;??_C@_04A@ldir?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@lddr?$AA@
;??_C@_04A@lddr?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@lddr?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@lddr?$AA@
??_C@_04A@lddr?$AA@	DB	108
	DB	100
	DB	100
	DB	114
	DB	0
;??_C@_04A@lddr?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@djnz?$AA@
;??_C@_04A@djnz?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@djnz?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@djnz?$AA@
??_C@_04A@djnz?$AA@	DB	100
	DB	106
	DB	110
	DB	122
	DB	0
;??_C@_04A@djnz?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@call?$AA@
;??_C@_04A@call?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@call?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@call?$AA@
??_C@_04A@call?$AA@	DB	99
	DB	97
	DB	108
	DB	108
	DB	0
;??_C@_04A@call?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@push?$AA@
;??_C@_04A@push?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@push?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@push?$AA@
??_C@_04A@push?$AA@	DB	112
	DB	117
	DB	115
	DB	104
	DB	0
;??_C@_04A@push?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@exx?$AA@
;??_C@_03A@exx?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@exx?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@exx?$AA@
??_C@_03A@exx?$AA@	DB	101
	DB	120
	DB	120
	DB	0
;??_C@_03A@exx?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@inc?$AA@
;??_C@_03A@inc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@inc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@inc?$AA@
??_C@_03A@inc?$AA@	DB	105
	DB	110
	DB	99
	DB	0
;??_C@_03A@inc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@dec?$AA@
;??_C@_03A@dec?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@dec?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@dec?$AA@
??_C@_03A@dec?$AA@	DB	100
	DB	101
	DB	99
	DB	0
;??_C@_03A@dec?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@neg?$AA@
;??_C@_03A@neg?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@neg?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@neg?$AA@
??_C@_03A@neg?$AA@	DB	110
	DB	101
	DB	103
	DB	0
;??_C@_03A@neg?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@add?$AA@
;??_C@_03A@add?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@add?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@add?$AA@
??_C@_03A@add?$AA@	DB	97
	DB	100
	DB	100
	DB	0
;??_C@_03A@add?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sub?$AA@
;??_C@_03A@sub?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sub?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sub?$AA@
??_C@_03A@sub?$AA@	DB	115
	DB	117
	DB	98
	DB	0
;??_C@_03A@sub?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@xor?$AA@
;??_C@_03A@xor?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@xor?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@xor?$AA@
??_C@_03A@xor?$AA@	DB	120
	DB	111
	DB	114
	DB	0
;??_C@_03A@xor?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@and?$AA@
;??_C@_03A@and?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@and?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@and?$AA@
??_C@_03A@and?$AA@	DB	97
	DB	110
	DB	100
	DB	0
;??_C@_03A@and?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@not?$AA@
;??_C@_03A@not?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@not?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@not?$AA@
??_C@_03A@not?$AA@	DB	110
	DB	111
	DB	116
	DB	0
;??_C@_03A@not?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@ret?$AA@
;??_C@_03A@ret?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@ret?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@ret?$AA@
??_C@_03A@ret?$AA@	DB	114
	DB	101
	DB	116
	DB	0
;??_C@_03A@ret?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rst?$AA@
;??_C@_03A@rst?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@rst?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rst?$AA@
??_C@_03A@rst?$AA@	DB	114
	DB	115
	DB	116
	DB	0
;??_C@_03A@rst?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@pop?$AA@
;??_C@_03A@pop?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@pop?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@pop?$AA@
??_C@_03A@pop?$AA@	DB	112
	DB	111
	DB	112
	DB	0
;??_C@_03A@pop?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@nop?$AA@
;??_C@_03A@nop?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@nop?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@nop?$AA@
??_C@_03A@nop?$AA@	DB	110
	DB	111
	DB	112
	DB	0
;??_C@_03A@nop?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@out?$AA@
;??_C@_03A@out?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@out?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@out?$AA@
??_C@_03A@out?$AA@	DB	111
	DB	117
	DB	116
	DB	0
;??_C@_03A@out?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sbc?$AA@
;??_C@_03A@sbc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sbc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sbc?$AA@
??_C@_03A@sbc?$AA@	DB	115
	DB	98
	DB	99
	DB	0
;??_C@_03A@sbc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@adc?$AA@
;??_C@_03A@adc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@adc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@adc?$AA@
??_C@_03A@adc?$AA@	DB	97
	DB	100
	DB	99
	DB	0
;??_C@_03A@adc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@scf?$AA@
;??_C@_03A@scf?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@scf?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@scf?$AA@
??_C@_03A@scf?$AA@	DB	115
	DB	99
	DB	102
	DB	0
;??_C@_03A@scf?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@ccf?$AA@
;??_C@_03A@ccf?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@ccf?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@ccf?$AA@
??_C@_03A@ccf?$AA@	DB	99
	DB	99
	DB	102
	DB	0
;??_C@_03A@ccf?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sra?$AA@
;??_C@_03A@sra?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sra?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sra?$AA@
??_C@_03A@sra?$AA@	DB	115
	DB	114
	DB	97
	DB	0
;??_C@_03A@sra?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sla?$AA@
;??_C@_03A@sla?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sla?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sla?$AA@
??_C@_03A@sla?$AA@	DB	115
	DB	108
	DB	97
	DB	0
;??_C@_03A@sla?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@srl?$AA@
;??_C@_03A@srl?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@srl?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@srl?$AA@
??_C@_03A@srl?$AA@	DB	115
	DB	114
	DB	108
	DB	0
;??_C@_03A@srl?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sll?$AA@
;??_C@_03A@sll?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@sll?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@sll?$AA@
??_C@_03A@sll?$AA@	DB	115
	DB	108
	DB	108
	DB	0
;??_C@_03A@sll?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@daa?$AA@
;??_C@_03A@daa?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@daa?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@daa?$AA@
??_C@_03A@daa?$AA@	DB	100
	DB	97
	DB	97
	DB	0
;??_C@_03A@daa?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@end?$AA@
;??_C@_03A@end?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@end?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@end?$AA@
??_C@_03A@end?$AA@	DB	101
	DB	110
	DB	100
	DB	0
;??_C@_03A@end?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@org?$AA@
;??_C@_03A@org?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@org?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@org?$AA@
??_C@_03A@org?$AA@	DB	111
	DB	114
	DB	103
	DB	0
;??_C@_03A@org?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rrc?$AA@
;??_C@_03A@rrc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@rrc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rrc?$AA@
??_C@_03A@rrc?$AA@	DB	114
	DB	114
	DB	99
	DB	0
;??_C@_03A@rrc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rlc?$AA@
;??_C@_03A@rlc?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@rlc?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@rlc?$AA@
??_C@_03A@rlc?$AA@	DB	114
	DB	108
	DB	99
	DB	0
;??_C@_03A@rlc?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bit?$AA@
;??_C@_03A@bit?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@bit?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@bit?$AA@
??_C@_03A@bit?$AA@	DB	98
	DB	105
	DB	116
	DB	0
;??_C@_03A@bit?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@res?$AA@
;??_C@_03A@res?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@res?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@res?$AA@
??_C@_03A@res?$AA@	DB	114
	DB	101
	DB	115
	DB	0
;??_C@_03A@res?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@set?$AA@
;??_C@_03A@set?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@set?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@set?$AA@
??_C@_03A@set?$AA@	DB	115
	DB	101
	DB	116
	DB	0
;??_C@_03A@set?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rr?$AA@
;??_C@_02A@rr?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@rr?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rr?$AA@
??_C@_02A@rr?$AA@	DB	114
	DB	114
	DB	0
;??_C@_02A@rr?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rl?$AA@
;??_C@_02A@rl?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@rl?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@rl?$AA@
??_C@_02A@rl?$AA@	DB	114
	DB	108
	DB	0
;??_C@_02A@rl?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@or?$AA@
;??_C@_02A@or?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@or?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@or?$AA@
??_C@_02A@or?$AA@	DB	111
	DB	114
	DB	0
;??_C@_02A@or?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ld?$AA@
;??_C@_02A@ld?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@ld?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ld?$AA@
??_C@_02A@ld?$AA@	DB	108
	DB	100
	DB	0
;??_C@_02A@ld?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@jr?$AA@
;??_C@_02A@jr?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@jr?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@jr?$AA@
??_C@_02A@jr?$AA@	DB	106
	DB	114
	DB	0
;??_C@_02A@jr?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@jp?$AA@
;??_C@_02A@jp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@jp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@jp?$AA@
??_C@_02A@jp?$AA@	DB	106
	DB	112
	DB	0
;??_C@_02A@jp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@cp?$AA@
;??_C@_02A@cp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@cp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@cp?$AA@
??_C@_02A@cp?$AA@	DB	99
	DB	112
	DB	0
;??_C@_02A@cp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ei?$AA@
;??_C@_02A@ei?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@ei?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ei?$AA@
??_C@_02A@ei?$AA@	DB	101
	DB	105
	DB	0
;??_C@_02A@ei?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@di?$AA@
;??_C@_02A@di?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@di?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@di?$AA@
??_C@_02A@di?$AA@	DB	100
	DB	105
	DB	0
;??_C@_02A@di?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@im?$AA@
;??_C@_02A@im?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@im?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@im?$AA@
??_C@_02A@im?$AA@	DB	105
	DB	109
	DB	0
;??_C@_02A@im?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@in?$AA@
;??_C@_02A@in?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@in?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@in?$AA@
??_C@_02A@in?$AA@	DB	105
	DB	110
	DB	0
;??_C@_02A@in?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ex?$AA@
;??_C@_02A@ex?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_02A@ex?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_02A@ex?$AA@
??_C@_02A@ex?$AA@	DB	101
	DB	120
	DB	0
;??_C@_02A@ex?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@
;??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@
??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@	DB	85
	DB	78
	DB	75
	DB	78
	DB	79
	DB	87
	DB	78
	DB	32
	DB	73
	DB	78
	DB	83
	DB	84
	DB	82
	DB	85
	DB	67
	DB	84
	DB	73
	DB	79
	DB	78
	DB	32
	DB	37
	DB	115
	DB	59
	DB	10
	DB	0
;??_C@_0BJ@A@UNKNOWN?5INSTRUCTION?5?$CFs?$DL?6?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; mark_proc_addr_taken ?process_null@@YAXPAD@Z;
; mark_proc_addr_taken ?process_set@@YAXPAD@Z;
; mark_proc_addr_taken ?process_res@@YAXPAD@Z;
; mark_proc_addr_taken ?process_bit@@YAXPAD@Z;
; mark_proc_addr_taken ?process_daa@@YAXPAD@Z;
; mark_proc_addr_taken ?process_sll@@YAXPAD@Z;
; mark_proc_addr_taken ?process_srl@@YAXPAD@Z;
; mark_proc_addr_taken ?process_sla@@YAXPAD@Z;
; mark_proc_addr_taken ?process_sra@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ccf@@YAXPAD@Z;
; mark_proc_addr_taken ?process_scf@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ex@@YAXPAD@Z;
; mark_proc_addr_taken ?process_exx@@YAXPAD@Z;
; mark_proc_addr_taken ?process_in@@YAXPAD@Z;
; mark_proc_addr_taken ?process_out@@YAXPAD@Z;
; mark_proc_addr_taken ?process_pop@@YAXPAD@Z;
; mark_proc_addr_taken ?process_nop@@YAXPAD@Z;
; mark_proc_addr_taken ?process_push@@YAXPAD@Z;
; mark_proc_addr_taken ?process_djnz@@YAXPAD@Z;
; mark_proc_addr_taken ?process_rl@@YAXPAD@Z;
; mark_proc_addr_taken ?process_rr@@YAXPAD@Z;
; mark_proc_addr_taken ?process_rlc@@YAXPAD@Z;
; mark_proc_addr_taken ?process_rrc@@YAXPAD@Z;
; mark_proc_addr_taken ?process_im@@YAXPAD@Z;
; mark_proc_addr_taken ?process_di@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ei@@YAXPAD@Z;
; mark_proc_addr_taken ?process_jp@@YAXPAD@Z;
; mark_proc_addr_taken ?process_jr@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ret@@YAXPAD@Z;
; mark_proc_addr_taken ?process_rst@@YAXPAD@Z;
; mark_proc_addr_taken ?process_not@@YAXPAD@Z;
; mark_proc_addr_taken ?process_cp@@YAXPAD@Z;
; mark_proc_addr_taken ?process_xor@@YAXPAD@Z;
; mark_proc_addr_taken ?process_or@@YAXPAD@Z;
; mark_proc_addr_taken ?process_and@@YAXPAD@Z;
; mark_proc_addr_taken ?process_adc@@YAXPAD@Z;
; mark_proc_addr_taken ?process_sbc@@YAXPAD@Z;
; mark_proc_addr_taken ?process_sub@@YAXPAD@Z;
; mark_proc_addr_taken ?process_add@@YAXPAD@Z;
; mark_proc_addr_taken ?process_neg@@YAXPAD@Z;
; mark_proc_addr_taken ?process_dec@@YAXPAD@Z;
; mark_proc_addr_taken ?process_inc@@YAXPAD@Z;
; mark_proc_addr_taken ?process_lddr@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ldir@@YAXPAD@Z;
; mark_proc_addr_taken ?process_call@@YAXPAD@Z;
; mark_proc_addr_taken ?process_ld@@YAXPAD@Z;
EXTRN	__assert:PROC
EXTRN	_isspace:PROC
EXTRN	_isxdigit:PROC
EXTRN	_isdigit:PROC
EXTRN	_isalpha:PROC
EXTRN	__strupr:PROC
EXTRN	_strstr:PROC
EXTRN	_strncmp:PROC
EXTRN	_strchr:PROC
EXTRN	_strtoul:PROC
EXTRN	_atol:PROC
EXTRN	_sprintf:PROC
	END
