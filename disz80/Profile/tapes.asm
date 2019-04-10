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
;	COMDAT ?load_tzx@@YAPAVTAPE@@PBD@Z
; -- Begin  ?load_tzx@@YAPAVTAPE@@PBD@Z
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
	PUBLIC ?load_tzx@@YAPAVTAPE@@PBD@Z

?load_tzx@@YAPAVTAPE@@PBD@Z	PROC NEAR
; parameter 1(fname): 8 + esp
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        push      ebx                                           ;114.1
$LN2:

;;; 	TAPE *tape = new TAPE;

        push      112                                           ;115.23
        call      ??2@YAPAXI@Z                                  ;115.23
                                ; LOE eax ebp esi edi
$B1$9:                          ; Preds $B1$1
        pop       ecx                                           ;115.23
        mov       ebx, eax                                      ;115.23
                                ; LOE ebx ebp esi edi
$B1$2:                          ; Preds $B1$9
        test      ebx, ebx                                      ;115.23
        je        $B1$4         ; Prob 33%                      ;115.23
                                ; LOE ebx ebp esi edi
$B1$3:                          ; Preds $B1$2
$LN3:
        xor       edx, edx                                      ;115.8
        mov       DWORD PTR [ebx+4], edx                        ;115.8
        mov       DWORD PTR [ebx+8], edx                        ;115.8
        mov       DWORD PTR [ebx], edx                          ;115.8
        jmp       $B1$5         ; Prob 100%                     ;115.8
                                ; LOE ebx ebp esi edi
$B1$4:                          ; Preds $B1$2
        xor       ebx, ebx                                      ;115.8
                                ; LOE ebx ebp esi edi
$B1$5:                          ; Preds $B1$3 $B1$4
$LN4:
        push      DWORD PTR [esp+8]                             ;114.1
$LN5:

;;; 	tape->load_tzx(fname);

        mov       ecx, ebx                                      ;116.8
        call      ?load_tzx@TAPE@@QAEXPBD@Z                     ;116.8
                                ; LOE ebx ebp esi edi
$B1$6:                          ; Preds $B1$5
$LN6:
        mov       eax, ebx                                      ;115.23

;;; 	return tape;

$LN7:
        pop       ebx                                           ;117.9
        ret                                                     ;117.9
        ALIGN     4
                                ; LOE
; mark_end;
?load_tzx@@YAPAVTAPE@@PBD@Z ENDP
.LN?load_tzx@@YAPAVTAPE@@PBD@Z:
;?load_tzx@@YAPAVTAPE@@PBD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_tzx@@YAPAVTAPE@@PBD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_tzx@TAPE@@QAEXPBD@Z
; -- Begin  ?load_tzx@TAPE@@QAEXPBD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_tzx@TAPE@@QAEXPBD@Z

?load_tzx@TAPE@@QAEXPBD@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(fname): 32 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN8:
        push      edi                                           ;60.1
        push      esi                                           ;60.1
        push      ebp                                           ;60.1
        push      ebx                                           ;60.1
        sub       esp, 12                                       ;60.1
        mov       esi, ecx                                      ;60.1
$LN9:

;;; 	FILE *f;
;;; 	unsigned char block_id;
;;; 	unsigned char *curr_ptr;
;;; 	long length;
;;; 	TAPE_ENTRY *block;
;;; 	int block_len;
;;; 	int curr_block_no = 0;
;;; 
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;69.19
        push      DWORD PTR [esp+36]                            ;69.19
$LN10:
        call      _fopen                                        ;69.6
                                ; LOE eax ebp esi
$B2$23:                         ; Preds $B2$1
        add       esp, 8                                        ;69.6
        mov       ebx, eax                                      ;69.6
                                ; LOE ebx ebp esi
$B2$2:                          ; Preds $B2$23
$LN11:

;;; 	assert(f);

        test      ebx, ebx                                      ;70.2
        je        $B2$20        ; Prob 4%                       ;70.2
                                ; LOE ebx ebp esi
$B2$3:                          ; Preds $B2$29 $B2$2
$LN12:

;;; 	fseek(f, 0, SEEK_END);

        push      2                                             ;71.14
        push      0                                             ;71.14
        push      ebx                                           ;71.14
$LN13:
        call      _fseek                                        ;71.2
                                ; LOE ebx ebp esi
$B2$4:                          ; Preds $B2$3
$LN14:
        push      ebx                                           ;69.6
$LN15:

;;; 	length = ftell(f);

        call      _ftell                                        ;72.11
                                ; LOE eax ebx ebp esi
$B2$24:                         ; Preds $B2$4
        mov       edi, eax                                      ;72.11
                                ; LOE ebx ebp esi edi
$B2$5:                          ; Preds $B2$24
$LN16:

;;; 	fseek(f, 0, SEEK_SET);

        xor       edx, edx                                      ;73.2
$LN17:
        push      edx                                           ;73.14
        push      edx                                           ;73.14
        push      ebx                                           ;73.14
$LN18:
        call      _fseek                                        ;73.2
                                ; LOE ebx ebp esi edi
$B2$6:                          ; Preds $B2$5
$LN19:
        push      edi                                           ;72.11
$LN20:

;;; 	
;;; 	tap_file = (unsigned char *)malloc(length);

        call      _malloc                                       ;75.30
                                ; LOE eax ebx ebp esi edi
$B2$7:                          ; Preds $B2$6
$LN21:
        push      ebx                                           ;69.6
        push      1                                             ;69.6
$LN22:
        mov       DWORD PTR [esi], eax                          ;75.2
$LN23:
        push      edi                                           ;69.6
        push      eax                                           ;69.6
$LN24:

;;; 	
;;; 	fread(tap_file, length, 1, f);

        call      _fread                                        ;77.2
                                ; LOE ebx ebp esi edi
$B2$8:                          ; Preds $B2$7
$LN25:
        push      ebx                                           ;69.6
$LN26:

;;; 	fclose(f);

        call      _fclose                                       ;78.2
                                ; LOE ebp esi edi
$B2$26:                         ; Preds $B2$8
        add       esp, 52                                       ;78.2
                                ; LOE ebp esi edi
$B2$9:                          ; Preds $B2$26
$LN27:

;;; 
;;; 	curr_ptr = tap_file;

        mov       ebx, DWORD PTR [esi]                          ;80.13
$LN28:

;;; 	curr_entry = NULL;

        mov       DWORD PTR [esi+8], 0                          ;81.2
        xor       edx, edx                                      ;
        mov       DWORD PTR [esp+4], edx                        ;
        mov       DWORD PTR [esp], edi                          ;
        
                                ; LOE ebx esi
$B2$10:                         ; Preds $B2$17 $B2$9
$LN29:

;;; 
;;; 	do
;;; 	{
;;; 		block_id = *curr_ptr++;

        movzx     edi, BYTE PTR [ebx]                           ;85.15
        add       ebx, 1                                        ;85.15
$LN30:

;;; 
;;; 		block = new_block();

        mov       ecx, esi                                      ;87.11
        call      ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ     ;87.11
                                ; LOE eax ebx esi edi
$B2$27:                         ; Preds $B2$10
        mov       ebp, eax                                      ;87.11
                                ; LOE ebx ebp esi edi
$B2$11:                         ; Preds $B2$27
$LN31:

;;; 		if (curr_entry == NULL) curr_entry = block;

        mov       edx, DWORD PTR [esi+8]                        ;88.7
$LN32:
        test      edx, edx                                      ;88.3
        jne       $B2$13        ; Prob 45%                      ;88.3
                                ; LOE ebx ebp esi edi
$B2$12:                         ; Preds $B2$11
$LN33:
        mov       DWORD PTR [esi+8], ebp                        ;88.27
                                ; LOE ebx ebp esi edi
$B2$13:                         ; Preds $B2$12 $B2$11
$LN34:

;;; 		block->type = block_id;
;;; 		block->block_number = curr_block_no++;

        mov       edx, DWORD PTR [esp+4]                        ;90.3
$LN35:
        mov       DWORD PTR [ebp], edi                          ;89.3
$LN36:
        mov       DWORD PTR [ebp+8], edx                        ;90.3
$LN37:
        add       edx, 1                                        ;90.25
        mov       DWORD PTR [esp+4], edx                        ;90.25
$LN38:
        push      edi                                           ;89.17
        push      ebx                                           ;89.17
$LN39:

;;; 
;;; 		block_len = tzx_block_size(curr_ptr, block_id);

        mov       ecx, esi                                      ;92.15
        call      ?tzx_block_size@TAPE@@AAEHPAXH@Z              ;92.15
                                ; LOE eax ebx ebp esi edi
$B2$14:                         ; Preds $B2$13
$LN40:

;;; 
;;; 		block->data_len = (unsigned int)block_len;

        mov       DWORD PTR [ebp+16], eax                       ;94.3
$LN41:

;;; 
;;; 		if (block_id == 0x5A)

        cmp       edi, 90                                       ;96.3
        je        $B2$19        ; Prob 16%                      ;96.3
                                ; LOE eax ebx ebp esi
$B2$15:                         ; Preds $B2$14
$LN42:

;;; 		{
;;; 			block->data_ptr = curr_ptr-1;
;;; 			block_len--;
;;; 		}
;;; 		else
;;; 			block->data_ptr = curr_ptr;

        mov       DWORD PTR [ebp+12], ebx                       ;102.4
                                ; LOE eax ebx ebp esi
$B2$16:                         ; Preds $B2$19 $B2$15
$LN43:
        push      ebp                                           ;87.11
$LN44:

;;; 
;;; 		add_tape_block(block);

        mov       DWORD PTR [esp+12], eax                       ;104.3
        mov       ecx, esi                                      ;104.3
        call      ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z ;104.3
                                ; LOE ebx esi
$B2$17:                         ; Preds $B2$16
        mov       eax, DWORD PTR [esp+8]                        ;
$LN45:

;;; 
;;; 		curr_ptr += block_len;
;;; 	} while (curr_ptr - tap_file < length);

        mov       edx, DWORD PTR [esi]                          ;107.22
$LN46:
        add       ebx, eax                                      ;106.3
$LN47:
        mov       eax, DWORD PTR [esp]                          ;107.33
$LN48:
        neg       edx                                           ;107.22
        add       edx, ebx                                      ;107.22
$LN49:
        cmp       eax, edx                                      ;107.33
        jg        $B2$10        ; Prob 90%                      ;107.33
                                ; LOE ebx esi
$B2$18:                         ; Preds $B2$17
$LN50:

;;; }

        add       esp, 12                                       ;108.1
        pop       ebx                                           ;108.1
        pop       ebp                                           ;108.1
        pop       esi                                           ;108.1
        pop       edi                                           ;108.1
        ret       4                                             ;108.1
                                ; LOE
$B2$19:                         ; Preds $B2$14                  ; Infreq
$LN51:
        lea       edx, DWORD PTR [ebx-1]                        ;98.31
$LN52:
        mov       DWORD PTR [ebp+12], edx                       ;98.4
$LN53:
        add       eax, -1                                       ;99.4
        jmp       $B2$16        ; Prob 100%                     ;99.4
        ALIGN     4
                                ; LOE eax ebx ebp esi
$B2$20:                         ; Preds $B2$2                   ; Infreq
$LN54:
        push      70                                            ;70.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;70.2
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;70.2
        call      __assert                                      ;70.2
                                ; LOE ebx ebp esi
$B2$29:                         ; Preds $B2$20                  ; Infreq
        add       esp, 12                                       ;70.2
        jmp       $B2$3         ; Prob 100%                     ;70.2
        ALIGN     4
                                ; LOE ebx ebp esi
; mark_end;
?load_tzx@TAPE@@QAEXPBD@Z ENDP
.LN?load_tzx@TAPE@@QAEXPBD@Z:
;?load_tzx@TAPE@@QAEXPBD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_tzx@TAPE@@QAEXPBD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ
; -- Begin  ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ

?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ	PROC NEAR
; parameter 1(this): ecx
$B3$1:                          ; Preds $B3$0

;;; {

$LN55:
$LN56:

;;; 	return (TAPE_ENTRY *)calloc(sizeof(TAPE_ENTRY), 1);

        push      1                                             ;194.50
        push      28                                            ;194.50
$LN57:
        call      _calloc                                       ;194.23
                                ; LOE eax ebx ebp esi edi
$B3$5:                          ; Preds $B3$1
        add       esp, 8                                        ;194.23
                                ; LOE eax ebx ebp esi edi
$B3$2:                          ; Preds $B3$5
        ret                                                     ;194.23
        ALIGN     4
                                ; LOE
; mark_end;
?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ ENDP
.LN?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ:
;?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?tzx_block_size@TAPE@@AAEHPAXH@Z
; -- Begin  ?tzx_block_size@TAPE@@AAEHPAXH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?tzx_block_size@TAPE@@AAEHPAXH@Z

?tzx_block_size@TAPE@@AAEHPAXH@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(data): 4 + esp
; parameter 3(block_id): 8 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN58:
$LN59:
        mov       edx, DWORD PTR [esp+8]                        ;222.11
$LN60:

;;; 	unsigned char  *c;
;;; 	unsigned short *s;
;;; 	unsigned int   *i;
;;; 	
;;; 	switch (block_id)

        lea       eax, DWORD PTR [edx-16]                       ;228.2
        cmp       eax, 74                                       ;228.2
        ja        $B4$56        ; Prob 50%                      ;228.2
                                ; LOE edx ebx ebp esi edi
$B4$2:                          ; Preds $B4$1
        mov       eax, DWORD PTR $$1$$TPKT$15_0$0$14[0+edx*4-64] ;228.2
        jmp       eax                                           ;228.2
                                ; LOE ebx ebp esi edi
$$1$15_0$TAG$5a$0$14::
$B4$4:                          ; Preds $B4$2
$LN61:

;;; 	{
;;; 		case 0x10:  //Standard Speed Data Block
;;; 			s = (unsigned short *)data;
;;; 			s++;
;;; 			return (int)*s+4;
;;; 
;;; 		case 0x11:  //Turbo Loading Data Block 
;;; 			{
;;; 			TURBO_DATA *t = (TURBO_DATA *)data;
;;; 			return calc_length(t->data_len)+sizeof(TURBO_DATA);
;;; 			}
;;; 
;;; 		case 0x12:  //Pure Tone 
;;; 			return 4;
;;; 
;;; 		case 0x13:  //Sequence of Pulses of Different Lengths 
;;; 			c = (unsigned char *)data;
;;; 			return (int)*c*sizeof(short)+1;
;;; 
;;; 		case 0x14:  //Pure Data Block 
;;; 			{
;;; 			PURE_DATA *t = (PURE_DATA *)data;
;;; 			return calc_length(t->data_len)+sizeof(PURE_DATA);
;;; 			}
;;; 
;;; 		case 0x15:  //Direct Recording 
;;; 			{
;;; 			DIRECT_DATA *t = (DIRECT_DATA *)data;
;;; 			return calc_length(t->data_len)+sizeof(DIRECT_DATA);
;;; 			}
;;; 
;;; 		case 0x16:  //C64 ROM Type Data Block 
;;; 			i = (unsigned int *)data;
;;; 			return *i+4;
;;; 
;;; 		case 0x17:  //C64 Turbo Tape Data Block 
;;; 			i = (unsigned int *)data;
;;; 			return *i+4;
;;; 
;;; 		case 0x20:  //Pause (Silence) or `Stop the Tape' Command 
;;; 			return 2;
;;; 
;;; 		case 0x21:  //Group Start 
;;; 			c = (unsigned char *)data;
;;; 			return (int)*c+1;
;;; 
;;; 		case 0x22:  //Group End 
;;; 			return 0;
;;; 
;;; 		case 0x23:  //Jump To Block 
;;; 			return 2;
;;; 
;;; 		case 0x24:  //Loop Start 
;;; 			return 2;
;;; 
;;; 		case 0x25:  //Loop End 
;;; 			return 0;
;;; 
;;; 		case 0x26:  //Call Sequence 
;;; 			s = (unsigned short *)data;
;;; 			return (int)*s*sizeof(short)+2;
;;; 
;;; 		case 0x27:  //Return From Sequence 
;;; 			return 0;
;;; 
;;; 		case 0x28:  //Select Block 
;;; 			i = (unsigned int *)data;
;;; 			return *i+4;
;;; 
;;; 		case 0x2A:  //Stop Tape if in 48K Mode 
;;; 			i = (unsigned int *)data;
;;; 			return *i+4;
;;; 
;;; 		case 0x30:  //Text Description 
;;; 			c = (unsigned char *)data;
;;; 			return (int)*c+1;
;;; 
;;; 		case 0x31:  //Message Block 
;;; 			c = (unsigned char *)data;
;;; 			c++;
;;; 			return 2*sizeof(unsigned char)+(int)*c;
;;; 
;;; 		case 0x32:  //Archive Info 
;;; 			s = (unsigned short *)data;
;;; 			return *s+2;
;;; 
;;; 		case 0x33:  //Hardware Type 
;;; 			c = (unsigned char *)data;
;;; 			return (int)*c*3 + 1;
;;; 
;;; 		case 0x34:  //Emulation Info 
;;; 			return sizeof(EMULATION_DATA);
;;; 
;;; 		case 0x35:  //Custom Info Block 
;;; 			c = (unsigned char *)data;
;;; 			c += 10;
;;; 			i = (unsigned int *)c;
;;; 			return *i + 10;
;;; 
;;; 		case 0x40:  //Snapshot Block 
;;; 			c = (unsigned char *)data;
;;; 			c++;
;;; 			return calc_length(c)+4;
;;; 
;;; 		case 0x5A:  //(90 dec, ASCII Letter `Z') 
;;; 			return sizeof(TZX_HEADER);

        mov       eax, 10                                       ;334.11
        ret       8                                             ;334.11
                                ; LOE
$$1$15_0$TAG$40$0$14::
$B4$6:                          ; Preds $B4$2
$LN62:
        mov       ecx, DWORD PTR [esp+4]                        ;331.11
        mov       eax, DWORD PTR [esp+4]                        ;331.11
        movzx     edx, BYTE PTR [ecx+1]                         ;331.11
        movzx     eax, BYTE PTR [eax+2]                         ;331.11
        shl       eax, 8                                        ;331.11
        add       edx, eax                                      ;331.11
        mov       eax, DWORD PTR [esp+4]                        ;331.11
        movzx     eax, BYTE PTR [eax+3]                         ;331.11
        shl       eax, 16                                       ;331.11
$LN63:
        lea       eax, DWORD PTR [edx+eax+4]                    ;331.26
        ret       8                                             ;331.26
                                ; LOE
$$1$15_0$TAG$35$0$14::
$B4$8:                          ; Preds $B4$2
$LN64:
        mov       edx, DWORD PTR [esp+4]                        ;326.12
        mov       eax, DWORD PTR [edx+10]                       ;326.12
$LN65:
        add       eax, 10                                       ;326.16
        ret       8                                             ;326.16
                                ; LOE
$$1$15_0$TAG$34$0$14::
$B4$10:                         ; Preds $B4$2
$LN66:
        mov       eax, 8                                        ;320.11
        ret       8                                             ;320.11
                                ; LOE
$$1$15_0$TAG$33$0$14::
$B4$12:                         ; Preds $B4$2
$LN67:
        mov       edx, DWORD PTR [esp+4]                        ;317.17
        movzx     eax, BYTE PTR [edx]                           ;317.17
$LN68:
        lea       ecx, DWORD PTR [eax+eax]                      ;317.19
$LN69:
        lea       eax, DWORD PTR [ecx+eax+1]                    ;317.23
        ret       8                                             ;317.23
                                ; LOE
$$1$15_0$TAG$32$0$14::
$B4$14:                         ; Preds $B4$2
$LN70:
        mov       edx, DWORD PTR [esp+4]                        ;313.12
        movzx     eax, WORD PTR [edx]                           ;313.12
$LN71:
        add       eax, 2                                        ;313.14
        ret       8                                             ;313.14
                                ; LOE
$$1$15_0$TAG$31$0$14::
$B4$16:                         ; Preds $B4$2
$LN72:
        mov       edx, DWORD PTR [esp+4]                        ;309.41
        movzx     eax, BYTE PTR [edx+1]                         ;309.41
        add       eax, 2                                        ;309.41
        ret       8                                             ;309.41
                                ; LOE
$$1$15_0$TAG$30$0$14::
$B4$18:                         ; Preds $B4$2
$LN73:
        mov       edx, DWORD PTR [esp+4]                        ;304.17
        movzx     eax, BYTE PTR [edx]                           ;304.17
$LN74:
        add       eax, 1                                        ;304.19
        ret       8                                             ;304.19
                                ; LOE
$$1$15_0$TAG$2a$0$14::
$B4$20:                         ; Preds $B4$2
$LN75:
        mov       edx, DWORD PTR [esp+4]                        ;300.12
        mov       eax, DWORD PTR [edx]                          ;300.12
$LN76:
        add       eax, 4                                        ;300.14
        ret       8                                             ;300.14
                                ; LOE
$$1$15_0$TAG$28$0$14::
$B4$22:                         ; Preds $B4$2
$LN77:
        mov       edx, DWORD PTR [esp+4]                        ;296.12
        mov       eax, DWORD PTR [edx]                          ;296.12
$LN78:
        add       eax, 4                                        ;296.14
        ret       8                                             ;296.14
                                ; LOE
$$1$15_0$TAG$27$0$14::
$B4$24:                         ; Preds $B4$2
$LN79:
        xor       eax, eax                                      ;292.11
        ret       8                                             ;292.11
                                ; LOE
$$1$15_0$TAG$26$0$14::
$B4$26:                         ; Preds $B4$2
$LN80:
        mov       edx, DWORD PTR [esp+4]                        ;289.17
        movzx     ecx, WORD PTR [edx]                           ;289.17
$LN81:
        lea       eax, DWORD PTR [ecx+ecx+2]                    ;289.33
        ret       8                                             ;289.33
                                ; LOE
$$1$15_0$TAG$25$0$14::
$B4$28:                         ; Preds $B4$2
$LN82:
        xor       eax, eax                                      ;285.11
        ret       8                                             ;285.11
                                ; LOE
$$1$15_0$TAG$24$0$14::
$B4$30:                         ; Preds $B4$2
$LN83:
        mov       eax, 2                                        ;282.11
        ret       8                                             ;282.11
                                ; LOE
$$1$15_0$TAG$23$0$14::
$B4$32:                         ; Preds $B4$2
$LN84:
        mov       eax, 2                                        ;279.11
        ret       8                                             ;279.11
                                ; LOE
$$1$15_0$TAG$22$0$14::
$B4$34:                         ; Preds $B4$2
$LN85:
        xor       eax, eax                                      ;276.11
        ret       8                                             ;276.11
                                ; LOE
$$1$15_0$TAG$21$0$14::
$B4$36:                         ; Preds $B4$2
$LN86:
        mov       edx, DWORD PTR [esp+4]                        ;273.17
        movzx     eax, BYTE PTR [edx]                           ;273.17
$LN87:
        add       eax, 1                                        ;273.19
        ret       8                                             ;273.19
                                ; LOE
$$1$15_0$TAG$20$0$14::
$B4$38:                         ; Preds $B4$2
$LN88:
        mov       eax, 2                                        ;269.11
        ret       8                                             ;269.11
                                ; LOE
$$1$15_0$TAG$17$0$14::
$B4$41:                         ; Preds $B4$2
$LN89:
        mov       edx, DWORD PTR [esp+4]                        ;266.12
        mov       eax, DWORD PTR [edx]                          ;266.12
$LN90:
        add       eax, 4                                        ;266.14
        ret       8                                             ;266.14
                                ; LOE
$$1$15_0$TAG$16$0$14::
$B4$43:                         ; Preds $B4$2
$LN91:
        mov       edx, DWORD PTR [esp+4]                        ;262.12
        mov       eax, DWORD PTR [edx]                          ;262.12
$LN92:
        add       eax, 4                                        ;262.14
        ret       8                                             ;262.14
                                ; LOE
$$1$15_0$TAG$15$0$14::
$B4$45:                         ; Preds $B4$2
$LN93:
        mov       ecx, DWORD PTR [esp+4]                        ;257.23
$LN94:
        mov       eax, DWORD PTR [esp+4]                        ;257.11
$LN95:
        movzx     edx, BYTE PTR [ecx+5]                         ;257.23
$LN96:
        movzx     eax, BYTE PTR [eax+6]                         ;257.11
        shl       eax, 8                                        ;257.11
        add       edx, eax                                      ;257.11
        mov       eax, DWORD PTR [esp+4]                        ;257.11
        movzx     eax, BYTE PTR [eax+7]                         ;257.11
        shl       eax, 16                                       ;257.11
$LN97:
        lea       eax, DWORD PTR [edx+eax+8]                    ;257.36
        ret       8                                             ;257.36
                                ; LOE
$$1$15_0$TAG$14$0$14::
$B4$47:                         ; Preds $B4$2
$LN98:
        mov       ecx, DWORD PTR [esp+4]                        ;251.23
$LN99:
        mov       eax, DWORD PTR [esp+4]                        ;251.11
$LN100:
        movzx     edx, BYTE PTR [ecx+7]                         ;251.23
$LN101:
        movzx     eax, BYTE PTR [eax+8]                         ;251.11
        shl       eax, 8                                        ;251.11
        add       edx, eax                                      ;251.11
        mov       eax, DWORD PTR [esp+4]                        ;251.11
        movzx     eax, BYTE PTR [eax+9]                         ;251.11
        shl       eax, 16                                       ;251.11
$LN102:
        lea       eax, DWORD PTR [edx+eax+10]                   ;251.36
        ret       8                                             ;251.36
                                ; LOE
$$1$15_0$TAG$13$0$14::
$B4$49:                         ; Preds $B4$2
$LN103:
        mov       edx, DWORD PTR [esp+4]                        ;246.17
        movzx     ecx, BYTE PTR [edx]                           ;246.17
$LN104:
        lea       eax, DWORD PTR [ecx+ecx+1]                    ;246.33
        ret       8                                             ;246.33
                                ; LOE
$$1$15_0$TAG$12$0$14::
$B4$51:                         ; Preds $B4$2
$LN105:
        mov       eax, 4                                        ;242.11
        ret       8                                             ;242.11
                                ; LOE
$$1$15_0$TAG$11$0$14::
$B4$53:                         ; Preds $B4$2
$LN106:
        mov       ecx, DWORD PTR [esp+4]                        ;238.23
$LN107:
        mov       eax, DWORD PTR [esp+4]                        ;238.11
$LN108:
        movzx     edx, BYTE PTR [ecx+15]                        ;238.23
$LN109:
        movzx     eax, BYTE PTR [eax+16]                        ;238.11
        shl       eax, 8                                        ;238.11
        add       edx, eax                                      ;238.11
        mov       eax, DWORD PTR [esp+4]                        ;238.11
        movzx     eax, BYTE PTR [eax+17]                        ;238.11
        shl       eax, 16                                       ;238.11
$LN110:
        lea       eax, DWORD PTR [edx+eax+18]                   ;238.36
        ret       8                                             ;238.36
                                ; LOE
$$1$15_0$TAG$10$0$14::
$B4$55:                         ; Preds $B4$2
$LN111:
        mov       edx, DWORD PTR [esp+4]                        ;233.17
        movzx     eax, WORD PTR [edx+2]                         ;233.17
$LN112:
        add       eax, 4                                        ;233.19
        ret       8                                             ;233.19
                                ; LOE
$$1$15_0$TAG$DEFAULT$0$14::
$B4$56:                         ; Preds $B4$2 $B4$1
$LN113:

;;; 
;;; 		default:
;;; 			i = (unsigned int *)data;
;;; 			return *i+4;

        mov       edx, DWORD PTR [esp+4]                        ;338.12
        mov       eax, DWORD PTR [edx]                          ;338.12
$LN114:
        add       eax, 4                                        ;338.14
        ret       8                                             ;338.14
        ALIGN     4
                                ; LOE
; mark_end;
?tzx_block_size@TAPE@@AAEHPAXH@Z ENDP
.LN?tzx_block_size@TAPE@@AAEHPAXH@Z:
;?tzx_block_size@TAPE@@AAEHPAXH@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$15_0$0$14	DD	OFFSET FLAT: $$1$15_0$TAG$10$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$11$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$12$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$13$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$14$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$15$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$16$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$17$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$20$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$21$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$22$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$23$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$24$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$25$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$26$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$27$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$28$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$2a$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$30$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$31$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$32$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$33$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$34$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$35$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$40$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$DEFAULT$0$14
	DD	OFFSET FLAT: $$1$15_0$TAG$5a$0$14
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?tzx_block_size@TAPE@@AAEHPAXH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z
; -- Begin  ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z

?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(t): 4 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN115:
$LN116:
        mov       edx, DWORD PTR [esp+4]                        ;200.12
$LN117:

;;; 	TAPE_ENTRY *h;
;;; 
;;; 	h = curr_tape;

        mov       eax, DWORD PTR [ecx+4]                        ;204.6
$LN118:

;;; 	if (!h)

        test      eax, eax                                      ;205.2
        je        $B5$7         ; Prob 5%                       ;205.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B5$2:                          ; Preds $B5$1
$LN119:

;;; 	{
;;; 		curr_tape = t;
;;; 		return;
;;; 	}
;;; 
;;; 	while (h->next) h = h->next;

        mov       ecx, DWORD PTR [eax+24]                       ;211.9
$LN120:
        test      ecx, ecx                                      ;211.2
        je        $B5$6         ; Prob 1%                       ;211.2
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B5$4:                          ; Preds $B5$2 $B5$4
$LN121:
        mov       eax, ecx                                      ;211.18
$LN122:
        mov       ecx, DWORD PTR [ecx+24]                       ;211.9
$LN123:
        test      ecx, ecx                                      ;211.2
        jne       $B5$4         ; Prob 98%                      ;211.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B5$6:                          ; Preds $B5$4 $B5$2
$LN124:

;;; 
;;; 	h->next = t;

        mov       DWORD PTR [eax+24], edx                       ;213.2
$LN125:

;;; 	t->prev = h;

        mov       DWORD PTR [edx+20], eax                       ;214.2

;;; 
;;; return;

$LN126:
        ret       4                                             ;216.1
                                ; LOE
$B5$7:                          ; Preds $B5$1                   ; Infreq
$LN127:
        mov       DWORD PTR [ecx+4], edx                        ;207.3
$LN128:
        ret       4                                             ;208.3
        ALIGN     4
                                ; LOE
; mark_end;
?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z ENDP
.LN?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z:
;?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_tap@@YAPAVTAPE@@PBD@Z
; -- Begin  ?load_tap@@YAPAVTAPE@@PBD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_tap@@YAPAVTAPE@@PBD@Z

?load_tap@@YAPAVTAPE@@PBD@Z	PROC NEAR
; parameter 1(fname): 8 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN129:
        push      ebx                                           ;175.1
$LN130:

;;; 	TAPE *tape = new TAPE;

        push      112                                           ;176.23
        call      ??2@YAPAXI@Z                                  ;176.23
                                ; LOE eax ebp esi edi
$B6$9:                          ; Preds $B6$1
        pop       ecx                                           ;176.23
        mov       ebx, eax                                      ;176.23
                                ; LOE ebx ebp esi edi
$B6$2:                          ; Preds $B6$9
        test      ebx, ebx                                      ;176.23
        je        $B6$4         ; Prob 33%                      ;176.23
                                ; LOE ebx ebp esi edi
$B6$3:                          ; Preds $B6$2
$LN131:
        xor       edx, edx                                      ;176.8
        mov       DWORD PTR [ebx+4], edx                        ;176.8
        mov       DWORD PTR [ebx+8], edx                        ;176.8
        mov       DWORD PTR [ebx], edx                          ;176.8
        jmp       $B6$5         ; Prob 100%                     ;176.8
                                ; LOE ebx ebp esi edi
$B6$4:                          ; Preds $B6$2
        xor       ebx, ebx                                      ;176.8
                                ; LOE ebx ebp esi edi
$B6$5:                          ; Preds $B6$3 $B6$4
$LN132:
        push      DWORD PTR [esp+8]                             ;175.1
$LN133:

;;; 	tape->load_tap(fname);

        mov       ecx, ebx                                      ;177.8
        call      ?load_tap@TAPE@@QAEXPBD@Z                     ;177.8
                                ; LOE ebx ebp esi edi
$B6$6:                          ; Preds $B6$5
$LN134:
        mov       eax, ebx                                      ;176.23

;;; 	return tape;

$LN135:
        pop       ebx                                           ;178.9
        ret                                                     ;178.9
        ALIGN     4
                                ; LOE
; mark_end;
?load_tap@@YAPAVTAPE@@PBD@Z ENDP
.LN?load_tap@@YAPAVTAPE@@PBD@Z:
;?load_tap@@YAPAVTAPE@@PBD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_tap@@YAPAVTAPE@@PBD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?load_tap@TAPE@@QAEXPBD@Z
; -- Begin  ?load_tap@TAPE@@QAEXPBD@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?load_tap@TAPE@@QAEXPBD@Z

?load_tap@TAPE@@QAEXPBD@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(fname): 32 + esp
$B7$1:                          ; Preds $B7$0

;;; {

$LN136:
        push      edi                                           ;124.1
        push      esi                                           ;124.1
        push      ebp                                           ;124.1
        push      ebx                                           ;124.1
        sub       esp, 12                                       ;124.1
        mov       esi, ecx                                      ;124.1
$LN137:

;;; 	FILE *f;
;;; 	long length;
;;; 	TAPE_ENTRY *block;
;;; 	unsigned short data_len, block_len;
;;; 	unsigned char *curr_ptr;
;;; 	STANDARD_DATA *sd;
;;; 	int curr_block_no = 0;
;;; 	
;;; 	f = fopen(fname, "rb");

        push      OFFSET FLAT: ??_C@_02A@rb?$AA@                ;133.19
        push      DWORD PTR [esp+36]                            ;133.19
$LN138:
        call      _fopen                                        ;133.6
                                ; LOE eax ebp esi
$B7$21:                         ; Preds $B7$1
        add       esp, 8                                        ;133.6
        mov       ebx, eax                                      ;133.6
                                ; LOE ebx ebp esi
$B7$2:                          ; Preds $B7$21
$LN139:

;;; 	assert(f);

        test      ebx, ebx                                      ;134.2
        je        $B7$18        ; Prob 4%                       ;134.2
                                ; LOE ebx ebp esi
$B7$3:                          ; Preds $B7$28 $B7$2
$LN140:

;;; 
;;; 	fseek(f, 0, SEEK_END);

        push      2                                             ;136.14
        push      0                                             ;136.14
        push      ebx                                           ;136.14
$LN141:
        call      _fseek                                        ;136.2
                                ; LOE ebx ebp esi
$B7$4:                          ; Preds $B7$3
$LN142:
        push      ebx                                           ;133.6
$LN143:

;;; 	length = ftell(f);

        call      _ftell                                        ;137.11
                                ; LOE eax ebx ebp esi
$B7$22:                         ; Preds $B7$4
        mov       edi, eax                                      ;137.11
                                ; LOE ebx ebp esi edi
$B7$5:                          ; Preds $B7$22
$LN144:

;;; 	fseek(f, 0, SEEK_SET);

        xor       edx, edx                                      ;138.2
$LN145:
        push      edx                                           ;138.14
        push      edx                                           ;138.14
        push      ebx                                           ;138.14
$LN146:
        call      _fseek                                        ;138.2
                                ; LOE ebx ebp esi edi
$B7$6:                          ; Preds $B7$5
$LN147:
        push      edi                                           ;137.11
$LN148:

;;; 
;;; 	tap_file = (unsigned char *)malloc(length);

        call      _malloc                                       ;140.30
                                ; LOE eax ebx ebp esi edi
$B7$7:                          ; Preds $B7$6
$LN149:
        push      ebx                                           ;133.6
        push      1                                             ;133.6
$LN150:
        mov       DWORD PTR [esi], eax                          ;140.2
$LN151:
        push      edi                                           ;133.6
        push      eax                                           ;133.6
$LN152:

;;; 	fread(tap_file, length,1,f);

        call      _fread                                        ;141.2
                                ; LOE ebx ebp esi edi
$B7$8:                          ; Preds $B7$7
$LN153:
        push      ebx                                           ;133.6
$LN154:

;;; 	fclose(f);

        call      _fclose                                       ;142.2
                                ; LOE ebp esi edi
$B7$24:                         ; Preds $B7$8
        add       esp, 52                                       ;142.2
                                ; LOE ebp esi edi
$B7$9:                          ; Preds $B7$24
$LN155:

;;; 	
;;; 	curr_ptr = (unsigned char *)tap_file;

        mov       ebx, DWORD PTR [esi]                          ;144.30
$LN156:

;;; 	curr_entry = NULL;

        mov       DWORD PTR [esi+8], 0                          ;145.2
        xor       edx, edx                                      ;
        mov       DWORD PTR [esp+8], edx                        ;
        mov       DWORD PTR [esp], edi                          ;
        mov       DWORD PTR [esp+4], esi                        ;
        
                                ; LOE ebx
$B7$10:                         ; Preds $B7$16 $B7$9
$LN157:

;;; 
;;; 	//convert a TAP data block into a TZX standard speed data block
;;; 	do
;;; 	{
;;; 		data_len = *(unsigned short *)curr_ptr;
;;; 		curr_ptr += 2;
;;; 		block = new_block();

        mov       ecx, DWORD PTR [esp+4]                        ;152.11
$LN158:
        movzx     edi, WORD PTR [ebx]                           ;150.33
$LN159:
        add       ebx, 2                                        ;151.3
$LN160:
        call      ?new_block@TAPE@@AAEPAU__TAPE_ENTRY__@@XZ     ;152.11
                                ; LOE eax ebx edi
$B7$25:                         ; Preds $B7$10
        mov       esi, eax                                      ;152.11
                                ; LOE ebx esi edi
$B7$11:                         ; Preds $B7$25
$LN161:

;;; 		if (curr_entry == NULL) curr_entry = block;

        mov       edx, DWORD PTR [esp+4]                        ;153.7
        mov       ecx, DWORD PTR [edx+8]                        ;153.7
$LN162:
        test      ecx, ecx                                      ;153.3
        jne       $B7$13        ; Prob 45%                      ;153.3
                                ; LOE edx ebx esi edi dl dh
$B7$12:                         ; Preds $B7$11
$LN163:
        mov       DWORD PTR [edx+8], esi                        ;153.27
                                ; LOE ebx esi edi
$B7$13:                         ; Preds $B7$12 $B7$11
$LN164:

;;; 		block->type = 0x10;
;;; 		block->block_number = curr_block_no++;

        mov       ecx, DWORD PTR [esp+8]                        ;155.3
$LN165:
        mov       DWORD PTR [esi], 16                           ;154.3
$LN166:
        mov       DWORD PTR [esi+8], ecx                        ;155.3
$LN167:

;;; 		block_len = sizeof(STANDARD_DATA)+data_len-sizeof(unsigned char);

        lea       edx, DWORD PTR [edi+2]                        ;156.37
$LN168:
        movzx     ebp, dx                                       ;156.46
$LN169:

;;; 		block->data_len = block_len;

        mov       DWORD PTR [esi+16], ebp                       ;157.3
$LN170:
        add       ecx, 1                                        ;155.25
        mov       DWORD PTR [esp+8], ecx                        ;155.25
$LN171:
        push      ebp                                           ;157.21
$LN172:

;;; 		block->data_ptr = malloc(block_len);

        call      _malloc                                       ;158.21
                                ; LOE eax ebx esi edi
$B7$26:                         ; Preds $B7$13
        mov       ebp, eax                                      ;158.21
                                ; LOE ebx ebp esi edi
$B7$14:                         ; Preds $B7$26
$LN173:

;;; 		block->flags = 1;

        mov       DWORD PTR [esi+4], 1                          ;159.3
$LN174:
        mov       DWORD PTR [esi+12], ebp                       ;158.3
$LN175:

;;; 		sd = (STANDARD_DATA *)block->data_ptr;
;;; 		memcpy(sd->data, curr_ptr-2, data_len+2);

        lea       eax, DWORD PTR [ebp+2]                        ;161.10
$LN176:
        lea       ecx, DWORD PTR [ebx-2]                        ;161.29
$LN177:
        lea       edx, DWORD PTR [edi+2]                        ;161.41
$LN178:
        push      edx                                           ;161.3
        push      ecx                                           ;161.3
        push      eax                                           ;161.3
        call      __intel_fast_memcpy                           ;161.3
                                ; LOE ebx ebp esi edi
$B7$27:                         ; Preds $B7$14
        add       esp, 16                                       ;161.3
                                ; LOE ebx ebp esi edi
$B7$15:                         ; Preds $B7$27
$LN179:
        push      esi                                           ;152.11
$LN180:

;;; //		sd->data_len = data_len;
;;; 		sd->pause_ms = 1000;
;;; 
;;; 		add_tape_block(block);

        mov       ecx, DWORD PTR [esp+8]                        ;165.3
$LN181:
        mov       edx, 1000                                     ;163.3
        mov       WORD PTR [ebp], dx                            ;163.3
$LN182:
        call      ?add_tape_block@TAPE@@AAEXPAU__TAPE_ENTRY__@@@Z ;165.3
                                ; LOE ebx edi
$B7$16:                         ; Preds $B7$15
$LN183:

;;; 		curr_ptr += data_len;
;;; 
;;; 	} while (curr_ptr - tap_file < length);

        mov       eax, DWORD PTR [esp+4]                        ;168.22
$LN184:
        mov       edx, DWORD PTR [esp]                          ;168.33
$LN185:
        mov       ecx, DWORD PTR [eax]                          ;168.22
$LN186:
        add       ebx, edi                                      ;166.3
$LN187:
        neg       ecx                                           ;168.22
        add       ecx, ebx                                      ;168.22
$LN188:
        cmp       edx, ecx                                      ;168.33
        jg        $B7$10        ; Prob 90%                      ;168.33
                                ; LOE ebx
$B7$17:                         ; Preds $B7$16
$LN189:

;;; }

        add       esp, 12                                       ;169.1
        pop       ebx                                           ;169.1
        pop       ebp                                           ;169.1
        pop       esi                                           ;169.1
        pop       edi                                           ;169.1
        ret       4                                             ;169.1
                                ; LOE
$B7$18:                         ; Preds $B7$2                   ; Infreq
$LN190:
        push      134                                           ;134.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;134.2
        push      OFFSET FLAT: ??_C@_01A@f?$AA@                 ;134.2
        call      __assert                                      ;134.2
                                ; LOE ebx ebp esi
$B7$28:                         ; Preds $B7$18                  ; Infreq
        add       esp, 12                                       ;134.2
        jmp       $B7$3         ; Prob 100%                     ;134.2
        ALIGN     4
                                ; LOE ebx ebp esi
; mark_end;
?load_tap@TAPE@@QAEXPBD@Z ENDP
.LN?load_tap@TAPE@@QAEXPBD@Z:
;?load_tap@TAPE@@QAEXPBD@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?load_tap@TAPE@@QAEXPBD@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??0TAPE@@QAE@XZ
; -- Begin  ??0TAPE@@QAE@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ??0TAPE@@QAE@XZ

??0TAPE@@QAE@XZ	PROC NEAR
; parameter 1(this): ecx
$B8$1:                          ; Preds $B8$0

;;; {

$LN191:
$LN192:

;;; 	curr_tape = NULL;

        xor       edx, edx                                      ;24.2
        mov       DWORD PTR [ecx+4], edx                        ;24.2
$LN193:

;;; 	curr_entry = NULL;

        mov       DWORD PTR [ecx+8], edx                        ;25.2
$LN194:

;;; 	tap_file = NULL;

        mov       DWORD PTR [ecx], edx                          ;26.2
$LN195:
        mov       eax, ecx                                      ;23.1

;;; };

$LN196:
        ret                                                     ;27.1
        ALIGN     4
                                ; LOE
; mark_end;
??0TAPE@@QAE@XZ ENDP
.LN??0TAPE@@QAE@XZ:
;??0TAPE@@QAE@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??0TAPE@@QAE@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??1TAPE@@QAE@XZ
; -- Begin  ??1TAPE@@QAE@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ??1TAPE@@QAE@XZ

??1TAPE@@QAE@XZ	PROC NEAR
; parameter 1(this): ecx
$B9$1:                          ; Preds $B9$0

;;; {

$LN197:
        push      ebp                                           ;33.1
        sub       esp, 8                                        ;33.1
        mov       ebp, ecx                                      ;33.1
$LN198:

;;; 	TAPE_ENTRY *h, *p;
;;; 
;;; 	h = curr_tape;

        mov       eax, DWORD PTR [ebp+4]                        ;36.6
$LN199:

;;; 	while (h)

        test      eax, eax                                      ;37.2
        je        $B9$8         ; Prob 1%                       ;37.2
                                ; LOE eax ebx ebp esi edi
$B9$2:                          ; Preds $B9$1
        mov       DWORD PTR [esp], esi                          ;
        mov       esi, eax                                      ;
        mov       DWORD PTR [esp+4], edi                        ;
        
                                ; LOE ebx ebp esi
$B9$3:                          ; Preds $B9$6 $B9$2
$LN200:

;;; 	{
;;; 		p = h;

        mov       edi, esi                                      ;39.3
$LN201:

;;; 		h = h->next;

        mov       esi, DWORD PTR [esi+24]                       ;40.7
$LN202:

;;; 		if (p->flags)

        mov       edx, DWORD PTR [edi+4]                        ;41.7
$LN203:
        test      edx, edx                                      ;41.3
        je        $B9$5         ; Prob 78%                      ;41.3
                                ; LOE ebx ebp esi edi
$B9$4:                          ; Preds $B9$3
$LN204:

;;; 			free(p->data_ptr);

        push      DWORD PTR [edi+12]                            ;42.9
$LN205:
        call      _free                                         ;42.4
                                ; LOE ebx ebp esi edi
$B9$14:                         ; Preds $B9$4
        pop       ecx                                           ;42.4
                                ; LOE ebx ebp esi edi
$B9$5:                          ; Preds $B9$14 $B9$3
$LN206:
        push      edi                                           ;39.3
$LN207:

;;; 		free(p);

        call      _free                                         ;43.3
                                ; LOE ebx ebp esi
$B9$15:                         ; Preds $B9$5
        pop       ecx                                           ;43.3
                                ; LOE ebx ebp esi
$B9$6:                          ; Preds $B9$15
$LN208:
        test      esi, esi                                      ;37.2
        jne       $B9$3         ; Prob 98%                      ;37.2
                                ; LOE ebx ebp esi
$B9$7:                          ; Preds $B9$6
        mov       esi, DWORD PTR [esp]                          ;
        mov       edi, DWORD PTR [esp+4]                        ;
                                ; LOE ebx ebp esi edi
$B9$8:                          ; Preds $B9$7 $B9$1
$LN209:

;;; 	}
;;; 	curr_tape = NULL;
;;; 
;;; 	if (tap_file)

        mov       eax, DWORD PTR [ebp]                          ;47.6
$LN210:
        mov       DWORD PTR [ebp+4], 0                          ;45.2
$LN211:
        test      eax, eax                                      ;47.2
        je        $B9$11        ; Prob 33%                      ;47.2
                                ; LOE eax ebx ebp esi edi
$B9$9:                          ; Preds $B9$8
$LN212:
        push      eax                                           ;47.6
$LN213:

;;; 	{
;;; 		free(tap_file);

        call      _free                                         ;49.3
                                ; LOE ebx ebp esi edi
$B9$16:                         ; Preds $B9$9
        pop       ecx                                           ;49.3
                                ; LOE ebx ebp esi edi
$B9$10:                         ; Preds $B9$16
$LN214:

;;; 		tap_file = NULL;

        mov       DWORD PTR [ebp], 0                            ;50.3
                                ; LOE ebx esi edi
$B9$11:                         ; Preds $B9$10 $B9$8

;;; 	}
;;; 
;;; return;

$LN215:
        add       esp, 8                                        ;53.1
        pop       ebp                                           ;53.1
        ret                                                     ;53.1
        ALIGN     4
                                ; LOE
; mark_end;
??1TAPE@@QAE@XZ ENDP
.LN??1TAPE@@QAE@XZ:
;??1TAPE@@QAE@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??1TAPE@@QAE@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?show_tape_info@TAPE@@QAEXXZ
; -- Begin  ?show_tape_info@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?show_tape_info@TAPE@@QAEXXZ

?show_tape_info@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B10$1:                         ; Preds $B10$0

;;; {

$LN216:
        push      edi                                           ;347.1
        push      esi                                           ;347.1
        push      ebp                                           ;347.1
        push      ebx                                           ;347.1
        push      ecx                                           ;347.1
        mov       eax, 128044                                   ;347.1
        call      __chkstk                                      ;347.1
        mov       ecx, DWORD PTR [esp+128044]                   ;347.1
$LN217:

;;; 	char tinfo[128000];
;;; 	char *tptr=tinfo;
;;; 
;;; 	TAPE_ENTRY *view_entry;
;;; 
;;; 	if (!curr_tape)

        mov       edx, DWORD PTR [ecx+4]                        ;353.7
$LN218:
        test      edx, edx                                      ;353.2
$LN219:
        lea       eax, DWORD PTR [esp]                          ;349.13
$LN220:
        je        $B10$110      ; Prob 5%                       ;353.2
                                ; LOE eax edx ebx ebp esi edi
$B10$2:                         ; Preds $B10$1
$LN221:

;;; 		return;
;;; 
;;; 	view_entry = curr_tape;
;;; 
;;; 	while (view_entry)

        je        $B10$109      ; Prob 1%                       ;358.2
                                ; LOE eax edx ebx ebp esi edi
$B10$3:                         ; Preds $B10$2
$LN222:

;;; 	{
;;; 		if (!view_entry)

        je        $B10$110      ; Prob 1%                       ;360.3
                                ; LOE eax edx ebx ebp esi edi
$B10$4:                         ; Preds $B10$3
        mov       ebx, eax                                      ;
        mov       edi, edx                                      ;
                                ; LOE ebx edi
$B10$5:                         ; Preds $B10$107 $B10$4
$LN223:

;;; 			return;
;;; 
;;; 		switch (view_entry->type)

        mov       eax, DWORD PTR [edi]                          ;363.11
$LN224:
        lea       ecx, DWORD PTR [eax-16]                       ;363.3
        cmp       ecx, 74                                       ;363.3
        ja        $B10$105      ; Prob 50%                      ;363.3
                                ; LOE eax ebx edi
$B10$6:                         ; Preds $B10$5
        mov       ecx, DWORD PTR $$1$$TPKT$5_0$0$4[0+eax*4-64]  ;363.3
        jmp       ecx                                           ;363.3
        ALIGN     4
                                ; LOE eax ebx edi
$$1$5_0$TAG$5a$0$4::
$B10$8:                         ; Preds $B10$6
$LN225:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
$LN226:

;;; 		{
;;; 			case 0x10:
;;; 				tptr += sprintf(tptr, "%3d %02X Standard Speed Data Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x11:
;;; 				tptr += sprintf(tptr, "%3d %02X Turbo Loading Data Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x12:
;;; 				tptr += sprintf(tptr, "%3d %02X Pure Tone Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x13:
;;; 				tptr += sprintf(tptr, "%3d %02X Sequence of Pulses\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x14:
;;; 				tptr += sprintf(tptr, "%3d %02X Pure Data Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x15:
;;; 				tptr += sprintf(tptr, "%3d %02X Direct Recording Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x16:
;;; 				tptr += sprintf(tptr, "%3d %02X C64 Data Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x17:
;;; 				tptr += sprintf(tptr, "%3d %02X C64 Turbo Data Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x20:
;;; 				tptr += sprintf(tptr, "%3d %02X Pause\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x21:
;;; 				{
;;; 				unsigned char *g = (unsigned char *)view_entry->data_ptr;
;;; 				tptr += sprintf(tptr, "%3d %02X Group Start \"%.*s\"\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x22:
;;; 				tptr += sprintf(tptr, "%3d %02X Group End\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x23:
;;; 				tptr += sprintf(tptr, "%3d %02X Jump-To Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x24:
;;; 				tptr += sprintf(tptr, "%3d %02X Loop Start Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x25:
;;; 				tptr += sprintf(tptr, "%3d %02X Loop End Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x26:
;;; 				tptr += sprintf(tptr, "%3d %02X Call Sequence Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x27:
;;; 				tptr += sprintf(tptr, "%3d %02X Call-Return Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x28:
;;; 				tptr += sprintf(tptr, "%3d %02X Select Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x2A:
;;; 				tptr += sprintf(tptr, "%3d %02X Stop-if-48K Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x30:
;;; 				{
;;; 				unsigned char *g = (unsigned char *)view_entry->data_ptr;
;;; 				tptr += sprintf(tptr, "%3d %02X Descripton %.*s\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x31:
;;; 				{
;;; 				unsigned char *g = (unsigned char *)view_entry->data_ptr;
;;; 				g++;
;;; 				tptr += sprintf(tptr, "%3d %02X Message %.*s\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x32:
;;; 				{
;;; 				unsigned char *g = (unsigned char *)view_entry->data_ptr;
;;; 				unsigned char n;
;;; 				g += 2;
;;; 				n = *g++;
;;; 				tptr += sprintf(tptr, "%3d %02X Archive Info\n", view_entry->block_number, view_entry->type);
;;; 				while (n--)
;;; 				{
;;; 					unsigned char id;
;;; 					unsigned char len;
;;; 					const char * const ids[10]=
;;; 					{
;;; 						"Full Title: ",
;;; 						"Software House/Publisher:",
;;; 						"Author(s):",
;;; 						"Year of Publication:",
;;; 						"Language:",
;;; 						"Game/Utility Type:",
;;; 						"Price:",
;;; 						"Protection Scheme/Loader:",
;;; 						"Origin:",
;;; 						"Comments:",
;;; 					};
;;; 					id = *g++;
;;; 					len = *g++;
;;; 					if (id > 9) id = 9;
;;; 					tptr += sprintf(tptr, "\t%s %.*s\n", ids[id], (int)len, g);
;;; 					g += len;
;;; 				}
;;; 				}
;;; 				break;
;;; 
;;; 
;;; 			case 0x33:
;;; 				{
;;; 				unsigned char *g = (unsigned char *)view_entry->data_ptr;
;;; 				unsigned char n;
;;; 				tptr += sprintf(tptr, "%3d %02X Hardware Type\n", view_entry->block_number, view_entry->type);
;;; 				n = *g++;
;;; 				while (n--)
;;; 				{
;;; 					unsigned char type;
;;; 					unsigned char id;
;;; 					unsigned char value;
;;; 
;;; 					static const char * const types[17]=
;;; 					{
;;; 						"Computers",
;;; 						"External Storage",
;;; 						"ROM/RAM Add-ons",
;;; 						"Sound Devices",
;;; 						"Joysticks",
;;; 						"Mice",
;;; 						"Controllers",
;;; 						"Serial IO",
;;; 						"Parallel IO",
;;; 						"Printers",
;;; 						"Modems",
;;; 						"Digitisers",
;;; 						"Network Adaptors",
;;; 						"Keyboards",
;;; 						"AD/DA Convertors",
;;; 						"EPROM Programmers",
;;; 						"Unknown",
;;; 					};
;;; 
;;; 					static const char * const sub_types[17][30]=
;;; 					{
;;; 						{
;;; 						"ZX Spectrum 16k",                  
;;; 						"ZX Spectrum 48k, Plus",            
;;; 						"ZX Spectrum 48k ISSUE 1",          
;;; 						"ZX Spectrum 128k (Sinclair)",      
;;; 						"ZX Spectrum 128k +2 (Grey case)",  
;;; 						"ZX Spectrum 128k +2A, +3",         
;;; 						"Timex Sinclair TC-2048",           
;;; 						"Timex Sinclair TS-2068",           
;;; 						"Pentagon 128",                     
;;; 						"Sam Coupe",                        
;;; 						"Didaktik M",                       
;;; 						"Didaktik Gama",                    
;;; 						"ZX-81 with  1k RAM",               
;;; 						"ZX-81 with 16k RAM or more",       
;;; 						"ZX Spectrum 128k, Spanish version",
;;; 						"ZX Spectrum, Arabic version",      
;;; 						"TK 90-X",                          
;;; 						"TK 95",                            
;;; 						"Byte",                             
;;; 						"Elwro",                            
;;; 						"ZS Scorpion",                      
;;; 						"Amstrad CPC 464",                  
;;; 						"Amstrad CPC 664",                  
;;; 						"Amstrad CPC 6128",                 
;;; 						"Amstrad CPC 464+",                 
;;; 						"Amstrad CPC 6128+",                
;;; 						"Jupiter ACE",                      
;;; 						"Enterprise",                       
;;; 						"Commodore 64",                     
;;; 						"Commodore 128",                    
;;; 						},
;;; 						{
;;; 						"Microdrive",                 
;;; 						"Opus Discovery",             
;;; 						"Disciple",                   
;;; 						"Plus-D",                     
;;; 						"Rotronics Wafadrive",        
;;; 						"TR-DOS (BetaDisk)",          
;;; 						"Byte Drive",                 
;;; 						"Watsford",                   
;;; 						"FIZ",                        
;;; 						"Radofin",                    
;;; 						"Didaktik disk drives",       
;;; 						"BS-DOS (MB-02)",             
;;; 						"ZX Spectrum +3 disk drive",  
;;; 						"JLO (Oliger) disk interface",
;;; 						"FDD3000",                    
;;; 						"Zebra disk drive",           
;;; 						"Ramex Millenia",             
;;; 						"Larken",
;;; 						},
;;; 						{
;;; 						"Sam Ram",                
;;; 						"Multiface",              
;;; 						"Multiface 128k",         
;;; 						"Multiface +3",           
;;; 						"MultiPrint",             
;;; 						"MB-02 ROM/RAM expansion",
;;; 						},
;;; 						{
;;; 						"Classic AY hardware (compatible with 128k ZXs)",
;;; 						"Fuller Box AY sound hardware",                  
;;; 						"Currah microSpeech",                            
;;; 						"SpecDrum",                                      
;;; 						"AY ACB stereo (A+C=left, B+C=right); Melodik",  
;;; 						"AY ABC stereo (A+B=left, B+C=right)",           
;;; 						},
;;; 						{
;;; 						"Kempston",                
;;; 						"Cursor, Protek, AGF",     
;;; 						"Sinclair 2 Left  (12345)",
;;; 						"Sinclair 1 Right (67890)",
;;; 						"Fuller",                  
;;; 						},
;;; 						{
;;; 						"AMX mouse",     
;;; 						"Kempston mouse",
;;; 						},
;;; 						{
;;; 						"Trickstick",           
;;; 						"ZX Light Gun",         
;;; 						"Zebra Graphics Tablet",
;;; 						},
;;; 						{
;;; 						"ZX Interface 1",  
;;; 						"ZX Spectrum 128k",
;;; 						},
;;; 						{
;;; 						"Kempston S",                            
;;; 						"Kempston E",                            
;;; 						"ZX Spectrum +3",                        
;;; 						"Tasman",                                
;;; 						"DK'Tronics",                            
;;; 						"Hilderbay",                             
;;; 						"INES Printerface",                      
;;; 						"ZX LPrint Interface 3",                 
;;; 						"MultiPrint",                            
;;; 						"Opus Discovery",                        
;;; 						"Standard 8255 chip with ports 31,63,95",
;;; 						},
;;; 						{
;;; 						"ZX Printer, Alphacom 32 & compatibles",
;;; 						"Generic Printer",                      
;;; 						"EPSON Compatible",                     
;;; 						},
;;; 						{
;;; 						"VTX 5000",                             
;;; 						"T/S 2050 or Westridge 2050",           
;;; 						},
;;; 						{
;;; 						"RD Digital Tracer",                    
;;; 						"DK'Tronics Light Pen",                 
;;; 						"British MicroGraph Pad",               
;;; 						},
;;; 						{
;;; 						"ZX Interface 1",                       
;;; 						},
;;; 						{
;;; 						"Keypad for ZX Spectrum 128k",          
;;; 						},
;;; 						{
;;; 						"Harley Systems ADC 8.2",               
;;; 						"Blackboard Electronics",               
;;; 						},
;;; 						{
;;; 						"Orme Electronics",                     
;;; 						}
;;; 					};
;;; 
;;; 					static const char * const values[4]=
;;; 					{
;;; 						"The tape RUNS on this machine or with this hardware, but may or may not use the hardware or special features of the machine.",
;;; 						"The tape USES the hardware or special features of the machine, such as extra memory or a sound chip.",
;;; 						"The tape RUNS but it DOESN'T use the hardware or special features of the machine.",
;;; 						"The tape DOESN'T RUN on this machine or with this hardware.",
;;; 					};
;;; 
;;; 					type = *g++;  if (type>16) type=16;
;;; 					id = *g++;    if (id>29) id = 29;
;;; 					value = *g++; if (value>3) value = 3;
;;; 
;;; 					tptr += sprintf(tptr, "\t%s %s %s\n", types[type], sub_types[type][id], values[value]);
;;; 				}
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x34:  //Emulation Info 
;;; 				tptr += sprintf(tptr, "%3d %02X Emulation Info Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x35:  //Custom Info Block 
;;; 				tptr += sprintf(tptr, "%3d %02X Custom Info Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x40:  //Snapshot Block 
;;; 				tptr += sprintf(tptr, "%3d %02X Snapshot Block\n", view_entry->block_number, view_entry->type);
;;; 				break;
;;; 
;;; 			case 0x5A:  //(90 dec, ASCII Letter `Z') 
;;; 				{
;;; 				TZX_HEADER *tzh = (TZX_HEADER *)view_entry->data_ptr;

        mov       ebp, DWORD PTR [edi+12]                       ;685.37
$LN227:
        push      OFFSET FLAT: ??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN228:

;;; 				tptr += sprintf(tptr, "%3d %02X TZX Header\n", view_entry->block_number, view_entry->type);

        call      _sprintf                                      ;686.13
                                ; LOE eax ebx ebp edi
$B10$9:                         ; Preds $B10$8
$LN229:
        push      ebp                                           ;685.37
        push      OFFSET FLAT: ??_C@_06A@?7?$CF?47s?6?$AA@      ;685.37
$LN230:
        add       ebx, eax                                      ;686.5
$LN231:
        push      ebx                                           ;685.37
$LN232:

;;; 				tptr += sprintf(tptr, "\t%.7s\n", tzh->zxtape);

        call      _sprintf                                      ;687.13
                                ; LOE eax ebx ebp edi
$B10$10:                        ; Preds $B10$9
$LN233:

;;; 				tptr += sprintf(tptr, "\tVersion %d.%d\n", tzh->major, tzh->minor);

        movzx     ecx, BYTE PTR [ebp+8]                         ;688.48
$LN234:
        movzx     ebp, BYTE PTR [ebp+9]                         ;688.60
        push      ebp                                           ;688.60
$LN235:
        add       ebx, eax                                      ;687.5
$LN236:
        push      ecx                                           ;688.60
        push      OFFSET FLAT: ??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@ ;688.60
        push      ebx                                           ;688.60
$LN237:
        call      _sprintf                                      ;688.13
                                ; LOE eax ebx edi
$B10$118:                       ; Preds $B10$10
        add       esp, 44                                       ;688.13
                                ; LOE eax ebx edi
$B10$11:                        ; Preds $B10$118
$LN238:
        add       ebx, eax                                      ;688.5
        jmp       $B10$107      ; Prob 100%                     ;688.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$40$0$4::
$B10$13:                        ; Preds $B10$6
$LN239:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN240:
        call      _sprintf                                      ;680.13
                                ; LOE eax ebx edi
$B10$119:                       ; Preds $B10$13
        add       esp, 16                                       ;680.13
                                ; LOE eax ebx edi
$B10$14:                        ; Preds $B10$119
$LN241:
        add       ebx, eax                                      ;680.5
        jmp       $B10$107      ; Prob 100%                     ;680.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$35$0$4::
$B10$16:                        ; Preds $B10$6
$LN242:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN243:
        call      _sprintf                                      ;676.13
                                ; LOE eax ebx edi
$B10$120:                       ; Preds $B10$16
        add       esp, 16                                       ;676.13
                                ; LOE eax ebx edi
$B10$17:                        ; Preds $B10$120
$LN244:
        add       ebx, eax                                      ;676.5
        jmp       $B10$107      ; Prob 100%                     ;676.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$34$0$4::
$B10$19:                        ; Preds $B10$6
$LN245:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN246:
        call      _sprintf                                      ;672.13
                                ; LOE eax ebx edi
$B10$121:                       ; Preds $B10$19
        add       esp, 16                                       ;672.13
                                ; LOE eax ebx edi
$B10$20:                        ; Preds $B10$121
$LN247:
        add       ebx, eax                                      ;672.5
        jmp       $B10$107      ; Prob 100%                     ;672.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$33$0$4::
$B10$22:                        ; Preds $B10$6
$LN248:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
$LN249:
        mov       ebp, DWORD PTR [edi+12]                       ;491.41
$LN250:
        push      OFFSET FLAT: ??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN251:
        call      _sprintf                                      ;493.13
                                ; LOE eax ebx ebp edi
$B10$122:                       ; Preds $B10$22
        add       esp, 16                                       ;493.13
                                ; LOE eax ebx ebp edi
$B10$23:                        ; Preds $B10$122
$LN252:
        movzx     esi, BYTE PTR [ebp]                           ;494.10
$LN253:
        add       ebx, eax                                      ;493.5
$LN254:
        add       ebp, 1                                        ;494.10
$LN255:
        lea       ecx, DWORD PTR [esi-1]                        ;495.12
$LN256:
        test      esi, esi                                      ;495.5
        je        $B10$107      ; Prob 2%                       ;495.5
                                ; LOE ecx ebx ebp edi
$B10$24:                        ; Preds $B10$23
        mov       DWORD PTR [esp+128044], ecx                   ;
        mov       DWORD PTR [esp+128040], edi                   ;
        
                                ; LOE ebx ebp
$B10$25:                        ; Preds $B10$32 $B10$24
$LN257:
        movzx     eax, BYTE PTR [ebp]                           ;662.14
        add       ebp, 1                                        ;662.14
$LN258:
        cmp       eax, 16                                       ;662.20
        jle       $B10$27       ; Prob 10%                      ;662.20
                                ; LOE eax ebx ebp
$B10$26:                        ; Preds $B10$25
$LN259:
        mov       eax, 16                                       ;666.67
                                ; LOE eax ebx ebp
$B10$27:                        ; Preds $B10$26 $B10$25
$LN260:
        movzx     edi, BYTE PTR [ebp]                           ;663.12
$LN261:
        cmp       edi, 29                                       ;663.20
        jle       $B10$29       ; Prob 50%                      ;663.20
                                ; LOE eax ebx ebp edi
$B10$28:                        ; Preds $B10$27
$LN262:
        mov       edi, 29                                       ;666.73
                                ; LOE eax ebx ebp edi
$B10$29:                        ; Preds $B10$28 $B10$27
$LN263:
        movzx     ecx, BYTE PTR [ebp+1]                         ;664.15
        add       ebp, 2                                        ;664.15
$LN264:
        cmp       ecx, 3                                        ;664.20
        jle       $B10$31       ; Prob 50%                      ;664.20
                                ; LOE eax ecx ebx ebp edi
$B10$30:                        ; Preds $B10$29
$LN265:
        mov       ecx, 3                                        ;666.85
                                ; LOE eax ecx ebx ebp edi
$B10$31:                        ; Preds $B10$30 $B10$29
$LN266:
        push      DWORD PTR values$9423$0$4[0+ecx*4]            ;666.78
$LN267:
        lea       edx, DWORD PTR [eax+eax]                      ;666.67
        add       edx, edx                                      ;666.67
        add       edx, edx                                      ;666.67
        lea       esi, DWORD PTR [edx+edx]                      ;666.67
        add       esi, esi                                      ;666.67
        add       esi, esi                                      ;666.67
        add       esi, esi                                      ;666.67
        sub       esi, edx                                      ;666.67
$LN268:
        push      DWORD PTR sub_types$9423$0$4[esi+edi*4]       ;666.78
        push      DWORD PTR types$9423$0$4[0+eax*4]             ;666.78
        push      OFFSET FLAT: ??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@ ;666.78
        push      ebx                                           ;666.78
$LN269:
        call      _sprintf                                      ;666.14
                                ; LOE eax ebx ebp
$B10$123:                       ; Preds $B10$31
        add       esp, 20                                       ;666.14
                                ; LOE eax ebx ebp
$B10$32:                        ; Preds $B10$123
$LN270:
        mov       edx, DWORD PTR [esp+128044]                   ;495.12
$LN271:
        add       ebx, eax                                      ;666.6
$LN272:
        movzx     ecx, dl                                       ;495.12
        add       edx, -1                                       ;495.12
        mov       DWORD PTR [esp+128044], edx                   ;495.12
$LN273:
        test      ecx, ecx                                      ;495.5
        jne       $B10$25       ; Prob 90%                      ;495.5
                                ; LOE ebx ebp
$B10$33:                        ; Preds $B10$32
        mov       edi, DWORD PTR [esp+128040]                   ;
        jmp       $B10$107      ; Prob 100%                     ;
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$32$0$4::
$B10$35:                        ; Preds $B10$6
$LN274:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
$LN275:
        mov       ebp, DWORD PTR [edi+12]                       ;457.41
$LN276:
        movzx     esi, BYTE PTR [ebp+2]                         ;460.10
$LN277:
        push      OFFSET FLAT: ??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN278:
        add       ebp, 3                                        ;460.10
$LN279:
        call      _sprintf                                      ;461.13
                                ; LOE eax ebx ebp esi edi
$B10$124:                       ; Preds $B10$35
        add       esp, 16                                       ;461.13
                                ; LOE eax ebx ebp esi edi
$B10$36:                        ; Preds $B10$124
$LN280:
        add       ebx, eax                                      ;461.5
$LN281:
        lea       eax, DWORD PTR [esi-1]                        ;462.12
$LN282:
        test      esi, esi                                      ;462.5
        je        $B10$107      ; Prob 2%                       ;462.5
                                ; LOE eax ebx ebp edi
$B10$37:                        ; Preds $B10$36
        mov       DWORD PTR [esp+128040], edi                   ;
        mov       esi, eax                                      ;
        
                                ; LOE ebx ebp esi
$B10$38:                        ; Preds $B10$42 $B10$37
$LN283:
        mov       eax, OFFSET FLAT: ids$9420$0$0$4              ;466.25
        mov       edx, DWORD PTR [eax]                          ;466.25
        mov       ecx, DWORD PTR [eax+4]                        ;466.25
        mov       edi, DWORD PTR [eax+8]                        ;466.25
        mov       DWORD PTR [esp+128000], edx                   ;466.25
        mov       edx, DWORD PTR [eax+12]                       ;466.25
        mov       DWORD PTR [esp+128004], ecx                   ;466.25
        mov       DWORD PTR [esp+128008], edi                   ;466.25
        mov       DWORD PTR [esp+128012], edx                   ;466.25
        mov       edx, DWORD PTR [eax+16]                       ;466.25
        mov       DWORD PTR [esp+128016], edx                   ;466.25
        mov       edx, DWORD PTR [eax+20]                       ;466.25
        mov       DWORD PTR [esp+128020], edx                   ;466.25
        mov       edx, DWORD PTR [eax+24]                       ;466.25
        mov       DWORD PTR [esp+128024], edx                   ;466.25
        mov       edx, DWORD PTR [eax+28]                       ;466.25
        mov       DWORD PTR [esp+128028], edx                   ;466.25
        mov       edx, DWORD PTR [eax+32]                       ;466.25
        mov       DWORD PTR [esp+128032], edx                   ;466.25
        mov       edx, DWORD PTR [eax+36]                       ;466.25
        mov       DWORD PTR [esp+128036], edx                   ;466.25
                                ; LOE ebx ebp esi
$B10$39:                        ; Preds $B10$38
$LN284:
        movzx     edx, BYTE PTR [ebp]                           ;479.12
$LN285:
        movzx     edi, BYTE PTR [ebp+1]                         ;480.13
        add       ebp, 2                                        ;480.13
$LN286:
        cmp       edx, 9                                        ;481.6
        jle       $B10$41       ; Prob 50%                      ;481.6
                                ; LOE edx ebx ebp esi edi
$B10$40:                        ; Preds $B10$39
$LN287:
        mov       edx, 9                                        ;482.47
                                ; LOE edx ebx ebp esi edi
$B10$41:                        ; Preds $B10$40 $B10$39
$LN288:
        push      ebp                                           ;480.13
        push      edi                                           ;480.13
        push      DWORD PTR [esp+edx*4+128008]                  ;480.13
        push      OFFSET FLAT: ??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@ ;480.13
        push      ebx                                           ;480.13
$LN289:
        call      _sprintf                                      ;482.14
                                ; LOE eax ebx ebp esi edi
$B10$125:                       ; Preds $B10$41
        add       esp, 20                                       ;482.14
                                ; LOE eax ebx ebp esi edi
$B10$42:                        ; Preds $B10$125
$LN290:
        add       ebx, eax                                      ;482.6
$LN291:
        add       ebp, edi                                      ;483.6
$LN292:
        mov       edx, esi                                      ;462.12
        and       edx, 255                                      ;462.12
        add       esi, -1                                       ;462.12
$LN293:
        test      edx, edx                                      ;462.5
        jne       $B10$38       ; Prob 90%                      ;462.5
                                ; LOE ebx ebp esi
$B10$43:                        ; Preds $B10$42
        mov       edi, DWORD PTR [esp+128040]                   ;
        jmp       $B10$107      ; Prob 100%                     ;
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$31$0$4::
$B10$45:                        ; Preds $B10$6
$LN294:
        mov       ecx, DWORD PTR [edi+12]                       ;449.41
$LN295:
        movzx     ebp, BYTE PTR [ecx+1]                         ;451.104
$LN296:
        add       ecx, 2                                        ;451.107
        push      ecx                                           ;451.107
        push      ebp                                           ;451.107
        push      eax                                           ;451.107
        push      DWORD PTR [edi+8]                             ;451.107
        push      OFFSET FLAT: ??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@ ;451.107
        push      ebx                                           ;451.107
$LN297:
        call      _sprintf                                      ;451.13
                                ; LOE eax ebx edi
$B10$126:                       ; Preds $B10$45
        add       esp, 24                                       ;451.13
                                ; LOE eax ebx edi
$B10$46:                        ; Preds $B10$126
$LN298:
        add       ebx, eax                                      ;451.5
        jmp       $B10$107      ; Prob 100%                     ;451.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$30$0$4::
$B10$48:                        ; Preds $B10$6
$LN299:
        mov       ecx, DWORD PTR [edi+12]                       ;442.41
$LN300:
        movzx     ebp, BYTE PTR [ecx]                           ;443.107
$LN301:
        add       ecx, 1                                        ;443.110
        push      ecx                                           ;443.110
        push      ebp                                           ;443.110
        push      eax                                           ;443.110
        push      DWORD PTR [edi+8]                             ;443.110
        push      OFFSET FLAT: ??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@ ;443.110
        push      ebx                                           ;443.110
$LN302:
        call      _sprintf                                      ;443.13
                                ; LOE eax ebx edi
$B10$127:                       ; Preds $B10$48
        add       esp, 24                                       ;443.13
                                ; LOE eax ebx edi
$B10$49:                        ; Preds $B10$127
$LN303:
        add       ebx, eax                                      ;443.5
        jmp       $B10$107      ; Prob 100%                     ;443.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$2a$0$4::
$B10$51:                        ; Preds $B10$6
$LN304:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN305:
        call      _sprintf                                      ;437.13
                                ; LOE eax ebx edi
$B10$128:                       ; Preds $B10$51
        add       esp, 16                                       ;437.13
                                ; LOE eax ebx edi
$B10$52:                        ; Preds $B10$128
$LN306:
        add       ebx, eax                                      ;437.5
        jmp       $B10$107      ; Prob 100%                     ;437.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$28$0$4::
$B10$54:                        ; Preds $B10$6
$LN307:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN308:
        call      _sprintf                                      ;433.13
                                ; LOE eax ebx edi
$B10$129:                       ; Preds $B10$54
        add       esp, 16                                       ;433.13
                                ; LOE eax ebx edi
$B10$55:                        ; Preds $B10$129
$LN309:
        add       ebx, eax                                      ;433.5
        jmp       $B10$107      ; Prob 100%                     ;433.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$27$0$4::
$B10$57:                        ; Preds $B10$6
$LN310:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN311:
        call      _sprintf                                      ;429.13
                                ; LOE eax ebx edi
$B10$130:                       ; Preds $B10$57
        add       esp, 16                                       ;429.13
                                ; LOE eax ebx edi
$B10$58:                        ; Preds $B10$130
$LN312:
        add       ebx, eax                                      ;429.5
        jmp       $B10$107      ; Prob 100%                     ;429.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$26$0$4::
$B10$60:                        ; Preds $B10$6
$LN313:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN314:
        call      _sprintf                                      ;425.13
                                ; LOE eax ebx edi
$B10$131:                       ; Preds $B10$60
        add       esp, 16                                       ;425.13
                                ; LOE eax ebx edi
$B10$61:                        ; Preds $B10$131
$LN315:
        add       ebx, eax                                      ;425.5
        jmp       $B10$107      ; Prob 100%                     ;425.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$25$0$4::
$B10$63:                        ; Preds $B10$6
$LN316:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN317:
        call      _sprintf                                      ;421.13
                                ; LOE eax ebx edi
$B10$132:                       ; Preds $B10$63
        add       esp, 16                                       ;421.13
                                ; LOE eax ebx edi
$B10$64:                        ; Preds $B10$132
$LN318:
        add       ebx, eax                                      ;421.5
        jmp       $B10$107      ; Prob 100%                     ;421.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$24$0$4::
$B10$66:                        ; Preds $B10$6
$LN319:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN320:
        call      _sprintf                                      ;417.13
                                ; LOE eax ebx edi
$B10$133:                       ; Preds $B10$66
        add       esp, 16                                       ;417.13
                                ; LOE eax ebx edi
$B10$67:                        ; Preds $B10$133
$LN321:
        add       ebx, eax                                      ;417.5
        jmp       $B10$107      ; Prob 100%                     ;417.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$23$0$4::
$B10$69:                        ; Preds $B10$6
$LN322:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN323:
        call      _sprintf                                      ;413.13
                                ; LOE eax ebx edi
$B10$134:                       ; Preds $B10$69
        add       esp, 16                                       ;413.13
                                ; LOE eax ebx edi
$B10$70:                        ; Preds $B10$134
$LN324:
        add       ebx, eax                                      ;413.5
        jmp       $B10$107      ; Prob 100%                     ;413.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$22$0$4::
$B10$72:                        ; Preds $B10$6
$LN325:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN326:
        call      _sprintf                                      ;409.13
                                ; LOE eax ebx edi
$B10$135:                       ; Preds $B10$72
        add       esp, 16                                       ;409.13
                                ; LOE eax ebx edi
$B10$73:                        ; Preds $B10$135
$LN327:
        add       ebx, eax                                      ;409.5
        jmp       $B10$107      ; Prob 100%                     ;409.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$21$0$4::
$B10$75:                        ; Preds $B10$6
$LN328:
        mov       ecx, DWORD PTR [edi+12]                       ;403.41
$LN329:
        movzx     ebp, BYTE PTR [ecx]                           ;404.112
$LN330:
        add       ecx, 1                                        ;404.115
        push      ecx                                           ;404.115
        push      ebp                                           ;404.115
        push      eax                                           ;404.115
        push      DWORD PTR [edi+8]                             ;404.115
        push      OFFSET FLAT: ??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@ ;404.115
        push      ebx                                           ;404.115
$LN331:
        call      _sprintf                                      ;404.13
                                ; LOE eax ebx edi
$B10$136:                       ; Preds $B10$75
        add       esp, 24                                       ;404.13
                                ; LOE eax ebx edi
$B10$76:                        ; Preds $B10$136
$LN332:
        add       ebx, eax                                      ;404.5
        jmp       $B10$107      ; Prob 100%                     ;404.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$20$0$4::
$B10$78:                        ; Preds $B10$6
$LN333:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN334:
        call      _sprintf                                      ;398.13
                                ; LOE eax ebx edi
$B10$137:                       ; Preds $B10$78
        add       esp, 16                                       ;398.13
                                ; LOE eax ebx edi
$B10$79:                        ; Preds $B10$137
$LN335:
        add       ebx, eax                                      ;398.5
        jmp       $B10$107      ; Prob 100%                     ;398.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$17$0$4::
$B10$82:                        ; Preds $B10$6
$LN336:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN337:
        call      _sprintf                                      ;394.13
                                ; LOE eax ebx edi
$B10$138:                       ; Preds $B10$82
        add       esp, 16                                       ;394.13
                                ; LOE eax ebx edi
$B10$83:                        ; Preds $B10$138
$LN338:
        add       ebx, eax                                      ;394.5
        jmp       $B10$107      ; Prob 100%                     ;394.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$16$0$4::
$B10$85:                        ; Preds $B10$6
$LN339:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN340:
        call      _sprintf                                      ;390.13
                                ; LOE eax ebx edi
$B10$139:                       ; Preds $B10$85
        add       esp, 16                                       ;390.13
                                ; LOE eax ebx edi
$B10$86:                        ; Preds $B10$139
$LN341:
        add       ebx, eax                                      ;390.5
        jmp       $B10$107      ; Prob 100%                     ;390.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$15$0$4::
$B10$88:                        ; Preds $B10$6
$LN342:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN343:
        call      _sprintf                                      ;386.13
                                ; LOE eax ebx edi
$B10$140:                       ; Preds $B10$88
        add       esp, 16                                       ;386.13
                                ; LOE eax ebx edi
$B10$89:                        ; Preds $B10$140
$LN344:
        add       ebx, eax                                      ;386.5
        jmp       $B10$107      ; Prob 100%                     ;386.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$14$0$4::
$B10$91:                        ; Preds $B10$6
$LN345:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN346:
        call      _sprintf                                      ;382.13
                                ; LOE eax ebx edi
$B10$141:                       ; Preds $B10$91
        add       esp, 16                                       ;382.13
                                ; LOE eax ebx edi
$B10$92:                        ; Preds $B10$141
$LN347:
        add       ebx, eax                                      ;382.5
        jmp       $B10$107      ; Prob 100%                     ;382.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$13$0$4::
$B10$94:                        ; Preds $B10$6
$LN348:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN349:
        call      _sprintf                                      ;378.13
                                ; LOE eax ebx edi
$B10$142:                       ; Preds $B10$94
        add       esp, 16                                       ;378.13
                                ; LOE eax ebx edi
$B10$95:                        ; Preds $B10$142
$LN350:
        add       ebx, eax                                      ;378.5
        jmp       $B10$107      ; Prob 100%                     ;378.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$12$0$4::
$B10$97:                        ; Preds $B10$6
$LN351:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN352:
        call      _sprintf                                      ;374.13
                                ; LOE eax ebx edi
$B10$143:                       ; Preds $B10$97
        add       esp, 16                                       ;374.13
                                ; LOE eax ebx edi
$B10$98:                        ; Preds $B10$143
$LN353:
        add       ebx, eax                                      ;374.5
        jmp       $B10$107      ; Prob 100%                     ;374.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$11$0$4::
$B10$100:                       ; Preds $B10$6
$LN354:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN355:
        call      _sprintf                                      ;370.13
                                ; LOE eax ebx edi
$B10$144:                       ; Preds $B10$100
        add       esp, 16                                       ;370.13
                                ; LOE eax ebx edi
$B10$101:                       ; Preds $B10$144
$LN356:
        add       ebx, eax                                      ;370.5
        jmp       $B10$107      ; Prob 100%                     ;370.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$10$0$4::
$B10$103:                       ; Preds $B10$6
$LN357:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN358:
        call      _sprintf                                      ;366.13
                                ; LOE eax ebx edi
$B10$145:                       ; Preds $B10$103
        add       esp, 16                                       ;366.13
                                ; LOE eax ebx edi
$B10$104:                       ; Preds $B10$145
$LN359:
        add       ebx, eax                                      ;366.5
        jmp       $B10$107      ; Prob 100%                     ;366.5
        ALIGN     4
                                ; LOE ebx edi
$$1$5_0$TAG$DEFAULT$0$4::
$B10$105:                       ; Preds $B10$6 $B10$5
$LN360:
        push      eax                                           ;363.11
        push      DWORD PTR [edi+8]                             ;363.11
        push      OFFSET FLAT: ??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@ ;363.11
        push      ebx                                           ;363.11
$LN361:

;;; 				}
;;; 				break;
;;; 
;;; 			default:
;;; 				tptr += sprintf(tptr, "%3d %02X Unknown Block\n", view_entry->block_number, view_entry->type);

        call      _sprintf                                      ;693.13
                                ; LOE eax ebx edi
$B10$146:                       ; Preds $B10$105
        add       esp, 16                                       ;693.13
                                ; LOE eax ebx edi
$B10$106:                       ; Preds $B10$146
$LN362:
        add       ebx, eax                                      ;693.5
                                ; LOE ebx edi
$B10$107:                       ; Preds $B10$43 $B10$36 $B10$33 $B10$23 $B10$106
                                ;       $B10$104 $B10$101 $B10$98 $B10$95 $B10$92
                                ;       $B10$89 $B10$86 $B10$83 $B10$79 $B10$76
                                ;       $B10$73 $B10$70 $B10$67 $B10$64 $B10$61
                                ;       $B10$58 $B10$55 $B10$52 $B10$49 $B10$46
                                ;       $B10$20 $B10$17 $B10$14 $B10$11
$LN363:

;;; 				break;
;;; 
;;; 		}
;;; 		view_entry = view_entry->next;

        mov       edi, DWORD PTR [edi+24]                       ;697.16
$LN364:
        test      edi, edi                                      ;358.2
        jne       $B10$5        ; Prob 98%                      ;358.2
                                ; LOE ebx edi
$B10$109:                       ; Preds $B10$107 $B10$2
$LN365:

;;; 	}
;;; 
;;; 	MessageBox(dis_window, tinfo, "Tape Info", MB_OK);

        lea       eax, DWORD PTR [esp]                          ;700.25
$LN366:
        push      0                                             ;700.45
        push      OFFSET FLAT: ??_C@_09A@Tape?5Info?$AA@        ;700.45
        push      eax                                           ;700.45
        push      DWORD PTR ?dis_window@@3PAUHWND__@@A          ;700.45
$LN367:
        call      DWORD PTR __imp__MessageBoxA@16               ;700.2
                                ; LOE ebx ebp esi edi
$B10$110:                       ; Preds $B10$109 $B10$1 $B10$3
$LN368:

;;; 
;;; }

        add       esp, 128048                                   ;702.1
        pop       ebx                                           ;702.1
        pop       ebp                                           ;702.1
        pop       esi                                           ;702.1
        pop       edi                                           ;702.1
        ret                                                     ;702.1
        ALIGN     4
                                ; LOE
; mark_end;
?show_tape_info@TAPE@@QAEXXZ ENDP
.LN?show_tape_info@TAPE@@QAEXXZ:
;?show_tape_info@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
	DD 5 DUP (0)	; pad
$$1$$TPKT$5_0$0$4	DD	OFFSET FLAT: $$1$5_0$TAG$10$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$11$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$12$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$13$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$14$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$15$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$16$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$17$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$20$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$21$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$22$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$23$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$24$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$25$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$26$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$27$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$28$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$2a$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$30$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$31$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$32$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$33$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$34$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$35$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$40$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$DEFAULT$0$4
	DD	OFFSET FLAT: $$1$5_0$TAG$5a$0$4
	DD 5 DUP (0)	; pad
sub_types$9423$0$4	DD	OFFSET FLAT: ??_C@_0BA@A@ZX?5Spectrum?516k?$AA@
	DD	OFFSET FLAT: ??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@
	DD	OFFSET FLAT: ??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@
	DD	OFFSET FLAT: ??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@
	DD	OFFSET FLAT: ??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@
	DD	OFFSET FLAT: ??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@
	DD	OFFSET FLAT: ??_C@_0N@A@Pentagon?5128?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Sam?5Coupe?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Didaktik?5M?$AA@
	DD	OFFSET FLAT: ??_C@_0O@A@Didaktik?5Gama?$AA@
	DD	OFFSET FLAT: ??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@
	DD	OFFSET FLAT: ??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@
	DD	OFFSET FLAT: ??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@
	DD	OFFSET FLAT: ??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@
	DD	OFFSET FLAT: ??_C@_07A@TK?590?9X?$AA@
	DD	OFFSET FLAT: ??_C@_05A@TK?595?$AA@
	DD	OFFSET FLAT: ??_C@_04A@Byte?$AA@
	DD	OFFSET FLAT: ??_C@_05A@Elwro?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@ZS?5Scorpion?$AA@
	DD	OFFSET FLAT: ??_C@_0BA@A@Amstrad?5CPC?5464?$AA@
	DD	OFFSET FLAT: ??_C@_0BA@A@Amstrad?5CPC?5664?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@Amstrad?5CPC?56128?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@
	DD	OFFSET FLAT: ??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@Jupiter?5ACE?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Enterprise?$AA@
	DD	OFFSET FLAT: ??_C@_0N@A@Commodore?564?$AA@
	DD	OFFSET FLAT: ??_C@_0O@A@Commodore?5128?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Microdrive?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@Opus?5Discovery?$AA@
	DD	OFFSET FLAT: ??_C@_08A@Disciple?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Plus?9D?$AA@
	DD	OFFSET FLAT: ??_C@_0BE@A@Rotronics?5Wafadrive?$AA@
	DD	OFFSET FLAT: ??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Byte?5Drive?$AA@
	DD	OFFSET FLAT: ??_C@_08A@Watsford?$AA@
	DD	OFFSET FLAT: ??_C@_03A@FIZ?$AA@
	DD	OFFSET FLAT: ??_C@_07A@Radofin?$AA@
	DD	OFFSET FLAT: ??_C@_0BF@A@Didaktik?5disk?5drives?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@
	DD	OFFSET FLAT: ??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@
	DD	OFFSET FLAT: ??_C@_07A@FDD3000?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@Zebra?5disk?5drive?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@Ramex?5Millenia?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Larken?$AA@
	DD 0
	ORG $+40
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_07A@Sam?5Ram?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Multiface?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@Multiface?5128k?$AA@
	DD	OFFSET FLAT: ??_C@_0N@A@Multiface?5?$CL3?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@MultiPrint?$AA@
	DD	OFFSET FLAT: ??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@
	DD 0
	ORG $+88
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@
	DD	OFFSET FLAT: ??_C@_0BD@A@Currah?5microSpeech?$AA@
	DD	OFFSET FLAT: ??_C@_08A@SpecDrum?$AA@
	DD	OFFSET FLAT: ??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@
	DD	OFFSET FLAT: ??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@
	DD 0
	ORG $+88
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_08A@Kempston?$AA@
	DD	OFFSET FLAT: ??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@
	DD	OFFSET FLAT: ??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Fuller?$AA@
	DD 0
	ORG $+92
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_09A@AMX?5mouse?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@Kempston?5mouse?$AA@
	DD 0
	ORG $+104
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0L@A@Trickstick?$AA@
	DD	OFFSET FLAT: ??_C@_0N@A@ZX?5Light?5Gun?$AA@
	DD	OFFSET FLAT: ??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@
	DD 0
	ORG $+100
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0P@A@ZX?5Interface?51?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@
	DD 0
	ORG $+104
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0L@A@Kempston?5S?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Kempston?5E?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Tasman?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@DK?8Tronics?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Hilderbay?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@INES?5Printerface?$AA@
	DD	OFFSET FLAT: ??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@MultiPrint?$AA@
	DD	OFFSET FLAT: ??_C@_0P@A@Opus?5Discovery?$AA@
	DD	OFFSET FLAT: ??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@
	DD 0
	ORG $+68
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@
	DD	OFFSET FLAT: ??_C@_0BA@A@Generic?5Printer?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@EPSON?5Compatible?$AA@
	DD 0
	ORG $+100
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_08A@VTX?55000?$AA@
	DD	OFFSET FLAT: ??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@
	DD 0
	ORG $+104
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0BC@A@RD?5Digital?5Tracer?$AA@
	DD	OFFSET FLAT: ??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@
	DD	OFFSET FLAT: ??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@
	DD 0
	ORG $+100
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0P@A@ZX?5Interface?51?$AA@
	DD 0
	ORG $+108
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@
	DD 0
	ORG $+108
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@
	DD	OFFSET FLAT: ??_C@_0BH@A@Blackboard?5Electronics?$AA@
	DD 0
	ORG $+104
	DD	000000000H
	DD	OFFSET FLAT: ??_C@_0BB@A@Orme?5Electronics?$AA@
	DD 0
	ORG $+108
	DD	000000000H
	DD 0
	ORG $+112
	DD	000000000H
	DD 2 DUP (0)	; pad
types$9423$0$4	DD	OFFSET FLAT: ??_C@_09A@Computers?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@External?5Storage?$AA@
	DD	OFFSET FLAT: ??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@
	DD	OFFSET FLAT: ??_C@_0O@A@Sound?5Devices?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Joysticks?$AA@
	DD	OFFSET FLAT: ??_C@_04A@Mice?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@Controllers?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Serial?5IO?$AA@
	DD	OFFSET FLAT: ??_C@_0M@A@Parallel?5IO?$AA@
	DD	OFFSET FLAT: ??_C@_08A@Printers?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Modems?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Digitisers?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@Network?5Adaptors?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Keyboards?$AA@
	DD	OFFSET FLAT: ??_C@_0BB@A@AD?1DA?5Convertors?$AA@
	DD	OFFSET FLAT: ??_C@_0BC@A@EPROM?5Programmers?$AA@
	DD	OFFSET FLAT: ??_C@_07A@Unknown?$AA@
values$9423$0$4	DD	OFFSET FLAT: ??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
	DD	OFFSET FLAT: ??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@
	DD	OFFSET FLAT: ??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
	DD	OFFSET FLAT: ??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@
ids$9420$0$0$4	DD	OFFSET FLAT: ??_C@_0N@A@Full?5Title?3?5?$AA@
	DD	OFFSET FLAT: ??_C@_0BK@A@Software?5House?1Publisher?3?$AA@
	DD	OFFSET FLAT: ??_C@_0L@A@Author?$CIs?$CJ?3?$AA@
	DD	OFFSET FLAT: ??_C@_0BF@A@Year?5of?5Publication?3?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Language?3?$AA@
	DD	OFFSET FLAT: ??_C@_0BD@A@Game?1Utility?5Type?3?$AA@
	DD	OFFSET FLAT: ??_C@_06A@Price?3?$AA@
	DD	OFFSET FLAT: ??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@
	DD	OFFSET FLAT: ??_C@_07A@Origin?3?$AA@
	DD	OFFSET FLAT: ??_C@_09A@Comments?3?$AA@
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?show_tape_info@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?start_tape@TAPE@@QAEXXZ
; -- Begin  ?start_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?start_tape@TAPE@@QAEXXZ

?start_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B11$1:                         ; Preds $B11$0

;;; {

$LN369:
$LN370:

;;; 	next_tape_block();

        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1232.2
                                ; LOE ebx ebp esi edi
$B11$2:                         ; Preds $B11$1

;;; }

$LN371:
        ret                                                     ;1233.1
        ALIGN     4
                                ; LOE
; mark_end;
?start_tape@TAPE@@QAEXXZ ENDP
.LN?start_tape@TAPE@@QAEXXZ:
;?start_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?start_tape@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?ff_tape@TAPE@@QAEXXZ
; -- Begin  ?ff_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?ff_tape@TAPE@@QAEXXZ

?ff_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B12$1:                         ; Preds $B12$0

;;; {

$LN372:
$LN373:

;;; 	if (curr_entry->next)

        mov       eax, DWORD PTR [ecx+8]                        ;1256.6
        mov       eax, DWORD PTR [eax+24]                       ;1256.6
$LN374:
        test      eax, eax                                      ;1256.2
        je        $B12$3        ; Prob 12%                      ;1256.2
                                ; LOE eax ecx ebx ebp esi edi
$B12$2:                         ; Preds $B12$1
$LN375:

;;; 		curr_entry = curr_entry->next;

        mov       DWORD PTR [ecx+8], eax                        ;1257.3
                                ; LOE ebx ebp esi edi
$B12$3:                         ; Preds $B12$2 $B12$1

;;; }

$LN376:
        ret                                                     ;1258.1
        ALIGN     4
                                ; LOE
; mark_end;
?ff_tape@TAPE@@QAEXXZ ENDP
.LN?ff_tape@TAPE@@QAEXXZ:
;?ff_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?ff_tape@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?rew_tape@TAPE@@QAEXXZ
; -- Begin  ?rew_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?rew_tape@TAPE@@QAEXXZ

?rew_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B13$1:                         ; Preds $B13$0

;;; {

$LN377:
$LN378:

;;; 	if (curr_entry->prev)

        mov       eax, DWORD PTR [ecx+8]                        ;1265.6
        mov       eax, DWORD PTR [eax+20]                       ;1265.6
$LN379:
        test      eax, eax                                      ;1265.2
        je        $B13$3        ; Prob 12%                      ;1265.2
                                ; LOE eax ecx ebx ebp esi edi
$B13$2:                         ; Preds $B13$1
$LN380:

;;; 		curr_entry = curr_entry->prev;

        mov       DWORD PTR [ecx+8], eax                        ;1266.3
                                ; LOE ebx ebp esi edi
$B13$3:                         ; Preds $B13$2 $B13$1

;;; }

$LN381:
        ret                                                     ;1267.1
        ALIGN     4
                                ; LOE
; mark_end;
?rew_tape@TAPE@@QAEXXZ ENDP
.LN?rew_tape@TAPE@@QAEXXZ:
;?rew_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?rew_tape@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reset_tape@TAPE@@QAEXXZ
; -- Begin  ?reset_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?reset_tape@TAPE@@QAEXXZ

?reset_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B14$1:                         ; Preds $B14$0

;;; {

$LN382:
$LN383:

;;; 	tape.state = TS_STOPPED;
;;; 	curr_entry = curr_tape;

        mov       eax, DWORD PTR [ecx+4]                        ;1275.15
$LN384:
        mov       DWORD PTR [ecx+8], eax                        ;1275.2
$LN385:
        mov       DWORD PTR [ecx+12], 0                         ;1274.2

;;; }

$LN386:
        ret                                                     ;1276.1
        ALIGN     4
                                ; LOE
; mark_end;
?reset_tape@TAPE@@QAEXXZ ENDP
.LN?reset_tape@TAPE@@QAEXXZ:
;?reset_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reset_tape@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_next_bit@TAPE@@QAEEI@Z
; -- Begin  ?get_next_bit@TAPE@@QAEEI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_next_bit@TAPE@@QAEEI@Z

?get_next_bit@TAPE@@QAEEI@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(elapsed): 20 + esp
$B15$1:                         ; Preds $B15$0

;;; {

$LN387:
        push      edi                                           ;1082.1
        push      esi                                           ;1082.1
        push      ebp                                           ;1082.1
        push      ebx                                           ;1082.1
$LN388:
        mov       edx, DWORD PTR [esp+20]                       ;1081.21
$LN389:

;;; 	while (elapsed > 0)

        test      edx, edx                                      ;1083.2
        jbe       $B15$47       ; Prob 2%                       ;1083.2
                                ; LOE edx ecx ebx ebp esi edi
$B15$2:                         ; Preds $B15$1
        mov       ebp, edx                                      ;
        mov       ebx, ecx                                      ;
        
                                ; LOE ebx ebp
$B15$3:                         ; Preds $B15$45 $B15$2
$LN390:

;;; 	{
;;; 		if (elapsed < (unsigned int)tape.countdown)

        mov       eax, DWORD PTR [ebx+96]                       ;1085.31
$LN391:
        cmp       ebp, eax                                      ;1085.3
        jb        $B15$52       ; Prob 6%                       ;1085.3
                                ; LOE eax ebx ebp
$B15$4:                         ; Preds $B15$3
$LN392:

;;; 		{
;;; 			tape.countdown -= elapsed;
;;; 			break;
;;; 		}
;;; 		else
;;; 		{
;;; 			elapsed -= tape.countdown;

        sub       ebp, eax                                      ;1092.4
$LN393:

;;; 			switch (tape.state)

        mov       eax, DWORD PTR [ebx+12]                       ;1093.12
$LN394:
        cmp       eax, 7                                        ;1093.4
        ja        $B15$44       ; Prob 50%                      ;1093.4
                                ; LOE eax ebx ebp
$B15$5:                         ; Preds $B15$4
        mov       eax, DWORD PTR $$1$$TPKT$12_0$0$11[0+eax*4]   ;1093.4
        jmp       eax                                           ;1093.4
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$7$0$11::
$B15$7:                         ; Preds $B15$5
$LN395:

;;; 			{
;;; 				case TS_STOPPED:
;;; 					tape.countdown = 0;
;;; 					elapsed = 0;
;;; 					break;
;;; 
;;; 				case TS_PILOT:// playing pilot tone.
;;; 					tape.bit ^= 1;
;;; 					if (tape.no_pilots < tape.pilot_tone) // byte holds number of pilots
;;; 					{
;;; 						tape.countdown = tape.pilot;
;;; 						tape.no_pilots++;
;;; 					}
;;; 					else
;;; 					{
;;; 						tape.no_pilots = 0;
;;; 						tape.state = TS_SYNC1; // set to sync1 pilot output
;;; 						tape.countdown = tape.sync1;
;;; 					}
;;; 					break;
;;; 		        
;;; 				case TS_SYNC1:// sync 1
;;; 					tape.bit ^= 1;
;;; 					tape.state = TS_SYNC2; // set to sync2 pilot output
;;; 					tape.countdown = tape.sync2;
;;; 					break;
;;; 		        
;;; 				case TS_SYNC2:// sync 2
;;; 					tape.bit ^= 1;
;;; 					tape.state = TS_DATA; // set to data byte(s) output
;;; 					if (*tape.byte_ptr & 0x80) // set next pilot length
;;; 						tape.countdown = tape.one;
;;; 					else
;;; 						tape.countdown = tape.zero;
;;; 		        
;;; 					tape.pulses_done = 2; // *2* edges per data bit, one on, one off
;;; 					tape.bit_counter = 0x80; // start with the full byte
;;; 					tape.bit_limit = 1;
;;; 					break;
;;; 		        
;;; 				case TS_DATA:// // data bytes out
;;; 					tape.bit ^= 1;
;;; 					tape.pulses_done--;
;;; 					if (!tape.pulses_done) // done both pulses for this bit?
;;; 					{
;;; 						if (tape.bit_counter > tape.bit_limit) // done all the bits for this byte?
;;; 						{
;;; 							tape.bit_counter>>=1;
;;; 							tape.pulses_done = 2;
;;; 							if (*tape.byte_ptr & tape.bit_counter)
;;; 								tape.countdown = tape.one;
;;; 							else
;;; 								tape.countdown = tape.zero;
;;; 						}
;;; 						else // all bits done, setup for next byte
;;; 						{
;;; 							tape.byte_ptr++;
;;; 							if (tape.byte_ptr < tape.byte_start+tape.block_len) // last byte?
;;; 							{
;;; 								if (tape.byte_ptr == tape.byte_start+tape.block_len - 1)
;;; 									tape.bit_limit = 1<<(8 - tape.used_bits); // if so, set up the last bits used
;;; 								else
;;; 									tape.bit_limit = 1; // else use full 8 bits
;;; 		                    
;;; 								tape.bit_counter = 0x80;
;;; 								tape.pulses_done = 2;
;;; 								if (*tape.byte_ptr & 0x80)
;;; 									tape.countdown = tape.one;
;;; 								else
;;; 									tape.countdown = tape.zero;
;;; 							}
;;; 							else
;;; 							{
;;; 								if (tape.pause_ms > 0)
;;; 								{
;;; 									tape.countdown = tape.pause_ms * 3500;
;;; 									tape.state = TS_END; // set to pause_ms output
;;; 								}
;;; 								else
;;; 								{
;;; 									next_tape_block();
;;; 								}
;;; 							}
;;; 						}
;;; 					}
;;; 					else // not done both pilots, flip the ear bit next time
;;; 					{
;;; 						if (*tape.byte_ptr & tape.bit_counter)
;;; 							tape.countdown = tape.one;
;;; 						else
;;; 							tape.countdown = tape.zero;
;;; 					}
;;;         			break;
;;; 
;;; 				case TS_TONE:
;;; 					tape.bit ^= 1;
;;; 					if (tape.no_pilots < tape.pilot_tone)
;;; 					{
;;; 						tape.countdown = tape.pilot;
;;; 						tape.no_pilots++;
;;; 					}
;;; 					else
;;; 					{
;;; 						next_tape_block();
;;; 					}
;;; 					break;
;;; 
;;; 				case TS_MULTITONE:
;;; 					tape.bit ^= 1;
;;; 					if (tape.pulses_done < tape.pulse_count)
;;; 					{
;;; 						tape.countdown = *tape.pulse_ptr++;
;;; 						tape.pulses_done++;
;;; 					}
;;; 					else
;;; 					{
;;; 						next_tape_block();
;;; 					}
;;; 					break;
;;; 
;;; 				case TS_END:// end pause_ms output
;;; 					next_tape_block();

        mov       ecx, ebx                                      ;1215.6
        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1215.6
        jmp       $B15$45       ; Prob 100%                     ;1215.6
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$6$0$11::
$B15$9:                         ; Preds $B15$5
$LN396:
        mov       edx, DWORD PTR [ebx+76]                       ;1203.10
$LN397:
        xor       BYTE PTR [ebx+16], 1                          ;1202.6
$LN398:
        cmp       edx, DWORD PTR [ebx+80]                       ;1203.6
        jge       $B15$11       ; Prob 22%                      ;1203.6
                                ; LOE edx ebx ebp
$B15$10:                        ; Preds $B15$9
$LN399:
        mov       esi, DWORD PTR [ebx+84]                       ;1205.25
        lea       eax, DWORD PTR [esi+2]                        ;1205.25
        mov       DWORD PTR [ebx+84], eax                       ;1205.25
        movzx     edi, WORD PTR [esi]                           ;1205.25
$LN400:
        mov       DWORD PTR [ebx+96], edi                       ;1205.7
$LN401:
        add       edx, 1                                        ;1206.7
        mov       DWORD PTR [ebx+76], edx                       ;1206.7
        jmp       $B15$45       ; Prob 100%                     ;1206.7
        ALIGN     4
                                ; LOE ebx ebp
$B15$11:                        ; Preds $B15$9
$LN402:
        mov       ecx, ebx                                      ;1210.7
        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1210.7
        jmp       $B15$45       ; Prob 100%                     ;1210.7
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$5$0$11::
$B15$13:                        ; Preds $B15$5
$LN403:
        mov       esi, DWORD PTR [ebx+56]                       ;1190.10
$LN404:
        xor       BYTE PTR [ebx+16], 1                          ;1189.6
$LN405:
        cmp       esi, DWORD PTR [ebx+40]                       ;1190.6
        jge       $B15$15       ; Prob 22%                      ;1190.6
                                ; LOE ebx ebp esi
$B15$14:                        ; Preds $B15$13
$LN406:
        mov       eax, DWORD PTR [ebx+20]                       ;1192.24
$LN407:
        mov       DWORD PTR [ebx+96], eax                       ;1192.7
$LN408:
        add       esi, 1                                        ;1193.7
        mov       DWORD PTR [ebx+56], esi                       ;1193.7
        jmp       $B15$45       ; Prob 100%                     ;1193.7
        ALIGN     4
                                ; LOE ebx ebp
$B15$15:                        ; Preds $B15$13
$LN409:
        mov       ecx, ebx                                      ;1197.7
        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1197.7
        jmp       $B15$45       ; Prob 100%                     ;1197.7
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$4$0$11::
$B15$17:                        ; Preds $B15$5
$LN410:
        mov       eax, DWORD PTR [ebx+76]                       ;1136.6
$LN411:
        xor       BYTE PTR [ebx+16], 1                          ;1135.6
$LN412:
        add       eax, -1                                       ;1136.6
$LN413:
        jne       $B15$28       ; Prob 50%                      ;1137.6
                                ; LOE eax ebx ebp
$B15$18:                        ; Preds $B15$17
$LN414:
        mov       edi, DWORD PTR [ebx+88]                       ;1139.11
$LN415:
        cmp       edi, DWORD PTR [ebx+92]                       ;1139.7
        jle       $B15$22       ; Prob 50%                      ;1139.7
                                ; LOE eax ebx ebp edi
$B15$19:                        ; Preds $B15$18
$LN416:
        mov       eax, DWORD PTR [ebx+60]                       ;1143.13
$LN417:
        mov       DWORD PTR [ebx+76], 2                         ;1142.8
$LN418:
        sar       edi, 1                                        ;1141.8
        mov       DWORD PTR [ebx+88], edi                       ;1141.8
$LN419:
        movzx     esi, BYTE PTR [eax]                           ;1143.13
$LN420:
        test      esi, edi                                      ;1143.29
$LN421:
        je        $B15$21       ; Prob 50%                      ;1143.8
                                ; LOE ebx ebp
$B15$20:                        ; Preds $B15$19
$LN422:
        mov       eax, DWORD PTR [ebx+36]                       ;1144.26
$LN423:
        mov       DWORD PTR [ebx+96], eax                       ;1144.9
        jmp       $B15$45       ; Prob 100%                     ;1144.9
        ALIGN     4
                                ; LOE ebx ebp
$B15$21:                        ; Preds $B15$19
$LN424:
        mov       eax, DWORD PTR [ebx+32]                       ;1146.26
$LN425:
        mov       DWORD PTR [ebx+96], eax                       ;1146.9
        jmp       $B15$45       ; Prob 100%                     ;1146.9
        ALIGN     4
                                ; LOE ebx ebp
$B15$22:                        ; Preds $B15$18
$LN426:
        mov       edx, DWORD PTR [ebx+60]                       ;1150.8
$LN427:
        mov       edi, DWORD PTR [ebx+64]                       ;1151.28
$LN428:
        mov       ecx, DWORD PTR [ebx+52]                       ;1151.44
$LN429:
        mov       DWORD PTR [ebx+76], eax                       ;1129.6
$LN430:
        lea       eax, DWORD PTR [edx+1]                        ;1150.8
        mov       DWORD PTR [ebx+60], eax                       ;1150.8
$LN431:
        lea       esi, DWORD PTR [edi+ecx]                      ;1151.28
$LN432:
        cmp       eax, esi                                      ;1151.8
        jae       $B15$49       ; Prob 12%                      ;1151.8
                                ; LOE eax edx ecx ebx ebp edi
$B15$23:                        ; Preds $B15$22
$LN433:
        lea       esi, DWORD PTR [edi+ecx-1]                    ;1153.63
$LN434:
        cmp       eax, esi                                      ;1153.9
        je        $B15$48       ; Prob 12%                      ;1153.9
                                ; LOE edx ebx ebp
$B15$24:                        ; Preds $B15$23
$LN435:
        mov       DWORD PTR [ebx+92], 1                         ;1156.10
                                ; LOE edx ebx ebp
$B15$25:                        ; Preds $B15$48 $B15$24
$LN436:
        mov       DWORD PTR [ebx+88], 128                       ;1158.9
$LN437:
        mov       DWORD PTR [ebx+76], 2                         ;1159.9
$LN438:
        movzx     eax, BYTE PTR [edx+1]                         ;1160.14
$LN439:
        test      eax, 128                                      ;1160.30
$LN440:
        je        $B15$27       ; Prob 60%                      ;1160.9
                                ; LOE ebx ebp
$B15$26:                        ; Preds $B15$25
$LN441:
        mov       eax, DWORD PTR [ebx+36]                       ;1161.27
$LN442:
        mov       DWORD PTR [ebx+96], eax                       ;1161.10
        jmp       $B15$45       ; Prob 100%                     ;1161.10
        ALIGN     4
                                ; LOE ebx ebp
$B15$27:                        ; Preds $B15$25
$LN443:
        mov       eax, DWORD PTR [ebx+32]                       ;1163.27
$LN444:
        mov       DWORD PTR [ebx+96], eax                       ;1163.10
        jmp       $B15$45       ; Prob 100%                     ;1163.10
        ALIGN     4
                                ; LOE ebx ebp
$B15$28:                        ; Preds $B15$17
$LN445:
        mov       DWORD PTR [ebx+76], eax                       ;1129.6
$LN446:
        mov       eax, DWORD PTR [ebx+60]                       ;1181.12
        movzx     esi, BYTE PTR [eax]                           ;1181.12
$LN447:
        test      DWORD PTR [ebx+88], esi                       ;1181.28
$LN448:
        je        $B15$30       ; Prob 50%                      ;1181.7
                                ; LOE ebx ebp
$B15$29:                        ; Preds $B15$28
$LN449:
        mov       eax, DWORD PTR [ebx+36]                       ;1182.25
$LN450:
        mov       DWORD PTR [ebx+96], eax                       ;1182.8
        jmp       $B15$45       ; Prob 100%                     ;1182.8
        ALIGN     4
                                ; LOE ebx ebp
$B15$30:                        ; Preds $B15$28
$LN451:
        mov       eax, DWORD PTR [ebx+32]                       ;1184.25
$LN452:
        mov       DWORD PTR [ebx+96], eax                       ;1184.8
        jmp       $B15$45       ; Prob 100%                     ;1184.8
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$3$0$11::
$B15$32:                        ; Preds $B15$5
$LN453:
        mov       eax, DWORD PTR [ebx+60]                       ;1124.11
$LN454:
        xor       BYTE PTR [ebx+16], 1                          ;1122.6
$LN455:
        mov       DWORD PTR [ebx+12], 4                         ;1123.6
$LN456:
        movzx     esi, BYTE PTR [eax]                           ;1124.11
$LN457:
        test      esi, 128                                      ;1124.27
$LN458:
        je        $B15$34       ; Prob 60%                      ;1124.6
                                ; LOE ebx ebp
$B15$33:                        ; Preds $B15$32
$LN459:
        mov       eax, DWORD PTR [ebx+36]                       ;1125.24
$LN460:
        mov       DWORD PTR [ebx+96], eax                       ;1125.7
        jmp       $B15$35       ; Prob 100%                     ;1125.7
        ALIGN     4
                                ; LOE ebx ebp
$B15$34:                        ; Preds $B15$32
$LN461:
        mov       eax, DWORD PTR [ebx+32]                       ;1127.24
$LN462:
        mov       DWORD PTR [ebx+96], eax                       ;1127.7
                                ; LOE ebx ebp
$B15$35:                        ; Preds $B15$33 $B15$34
$LN463:
        mov       DWORD PTR [ebx+76], 2                         ;1129.6
$LN464:
        mov       DWORD PTR [ebx+88], 128                       ;1130.6
$LN465:
        mov       DWORD PTR [ebx+92], 1                         ;1131.6
        jmp       $B15$45       ; Prob 100%                     ;1131.6
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$2$0$11::
$B15$37:                        ; Preds $B15$5
$LN466:
        mov       eax, DWORD PTR [ebx+28]                       ;1118.23
$LN467:
        xor       BYTE PTR [ebx+16], 1                          ;1116.6
$LN468:
        mov       DWORD PTR [ebx+96], eax                       ;1118.6
$LN469:
        mov       DWORD PTR [ebx+12], 3                         ;1117.6
        jmp       $B15$45       ; Prob 100%                     ;1117.6
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$1$0$11::
$B15$39:                        ; Preds $B15$5
$LN470:
        mov       esi, DWORD PTR [ebx+56]                       ;1102.10
$LN471:
        xor       BYTE PTR [ebx+16], 1                          ;1101.6
$LN472:
        cmp       esi, DWORD PTR [ebx+40]                       ;1102.6
        jge       $B15$41       ; Prob 50%                      ;1102.6
                                ; LOE ebx ebp esi
$B15$40:                        ; Preds $B15$39
$LN473:
        mov       eax, DWORD PTR [ebx+20]                       ;1104.24
$LN474:
        mov       DWORD PTR [ebx+96], eax                       ;1104.7
$LN475:
        add       esi, 1                                        ;1105.7
        mov       DWORD PTR [ebx+56], esi                       ;1105.7
        jmp       $B15$45       ; Prob 100%                     ;1105.7
        ALIGN     4
                                ; LOE ebx ebp
$B15$41:                        ; Preds $B15$39
$LN476:
        mov       eax, DWORD PTR [ebx+24]                       ;1111.24
$LN477:
        mov       DWORD PTR [ebx+56], 0                         ;1109.7
$LN478:
        mov       DWORD PTR [ebx+96], eax                       ;1111.7
$LN479:
        mov       DWORD PTR [ebx+12], 2                         ;1110.7
        jmp       $B15$45       ; Prob 100%                     ;1110.7
        ALIGN     4
                                ; LOE ebx ebp
$$1$12_0$TAG$0$0$11::
$B15$42:                        ; Preds $B15$5
        mov       ecx, ebx                                      ;
                                ; LOE ecx ebx ebp esi edi
$B15$43:                        ; Preds $B15$42
$LN480:
        mov       DWORD PTR [ecx+96], 0                         ;1096.6
        jmp       $B15$47       ; Prob 100%                     ;1096.6
                                ; LOE ecx ebx ebp esi edi
$B15$44:                        ; Preds $B15$4
$LN481:

;;; 					break;
;;; 
;;; 				default:
;;; 					next_tape_block();

        mov       ecx, ebx                                      ;1219.6
        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1219.6
                                ; LOE ebx ebp
$B15$45:                        ; Preds $B15$51 $B15$15 $B15$11 $B15$7 $B15$40
                                ;       $B15$41 $B15$37 $B15$35 $B15$20 $B15$21
                                ;       $B15$26 $B15$27 $B15$50 $B15$29 $B15$30
                                ;       $B15$14 $B15$10 $B15$44
$LN482:
        test      ebp, ebp                                      ;1083.2
        jne       $B15$3        ; Prob 90%                      ;1083.2
                                ; LOE ebx ebp
$B15$46:                        ; Preds $B15$45
        mov       ecx, ebx                                      ;
                                ; LOE ecx ebx ebp esi edi
$B15$47:                        ; Preds $B15$43 $B15$52 $B15$46 $B15$1
$LN483:

;;; 			}
;;; 		}
;;; 	}
;;; 
;;; 	return tape.bit;

        movzx     eax, BYTE PTR [ecx+16]                        ;1224.9
        pop       ebx                                           ;1224.9
        pop       ebp                                           ;1224.9
        pop       esi                                           ;1224.9
        pop       edi                                           ;1224.9
        ret       4                                             ;1224.9
                                ; LOE
$B15$48:                        ; Preds $B15$23                 ; Infreq
$LN484:
        mov       ecx, DWORD PTR [ebx+44]                       ;1154.35
        neg       ecx                                           ;1154.35
        add       ecx, 8                                        ;1154.35
        mov       eax, 1                                        ;1154.35
        shl       eax, cl                                       ;1154.35
$LN485:
        mov       DWORD PTR [ebx+92], eax                       ;1154.10
        jmp       $B15$25       ; Prob 100%                     ;1154.10
        ALIGN     4
                                ; LOE edx ebx ebp
$B15$49:                        ; Preds $B15$22                 ; Infreq
$LN486:
        mov       eax, DWORD PTR [ebx+48]                       ;1167.13
$LN487:
        test      eax, eax                                      ;1167.9
        jle       $B15$51       ; Prob 6%                       ;1167.9
                                ; LOE eax ebx ebp
$B15$50:                        ; Preds $B15$49                 ; Infreq
$LN488:
        imul      eax, eax, 3500                                ;1169.43
$LN489:
        mov       DWORD PTR [ebx+96], eax                       ;1169.10
$LN490:
        mov       DWORD PTR [ebx+12], 7                         ;1170.10
        jmp       $B15$45       ; Prob 100%                     ;1170.10
        ALIGN     4
                                ; LOE ebx ebp
$B15$51:                        ; Preds $B15$49                 ; Infreq
$LN491:
        mov       ecx, ebx                                      ;1174.10
        call      ?next_tape_block@TAPE@@AAEXXZ                 ;1174.10
        jmp       $B15$45       ; Prob 100%                     ;1174.10
        ALIGN     4
                                ; LOE ebx ebp
$B15$52:                        ; Preds $B15$3                  ; Infreq
        mov       ecx, ebx                                      ;
        mov       edx, ebp                                      ;
$LN492:
        sub       eax, edx                                      ;1087.4
        mov       DWORD PTR [ecx+96], eax                       ;1087.4
        jmp       $B15$47       ; Prob 100%                     ;1087.4
        ALIGN     4
                                ; LOE ecx ebx ebp esi edi
; mark_end;
?get_next_bit@TAPE@@QAEEI@Z ENDP
.LN?get_next_bit@TAPE@@QAEEI@Z:
;?get_next_bit@TAPE@@QAEEI@Z	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
$$1$$TPKT$12_0$0$11	DD	OFFSET FLAT: $$1$12_0$TAG$0$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$1$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$2$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$3$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$4$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$5$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$6$0$11
	DD	OFFSET FLAT: $$1$12_0$TAG$7$0$11
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_next_bit@TAPE@@QAEEI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?next_tape_block@TAPE@@AAEXXZ
; -- Begin  ?next_tape_block@TAPE@@AAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?next_tape_block@TAPE@@AAEXXZ

?next_tape_block@TAPE@@AAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B16$1:                         ; Preds $B16$0

;;; {

$LN493:
        push      edi                                           ;708.1
        push      esi                                           ;708.1
        push      ebp                                           ;708.1
        push      ebx                                           ;708.1
        mov       ebx, ecx                                      ;708.1
$LN494:

;;; 	unsigned char  *c;
;;; 	unsigned short *s;
;;; //	unsigned int   *i;
;;; 
;;; 	if (!curr_entry)

        mov       eax, DWORD PTR [ebx+8]                        ;713.7
$LN495:
        test      eax, eax                                      ;713.2
        je        $B16$85       ; Prob 3%                       ;713.2
                                ; LOE eax ebx
$B16$3:                         ; Preds $B16$86 $B16$1 $B16$74
$LN496:

;;; 	{
;;; 		tape.state = TS_STOPPED;
;;; 		machine->machine_play_tape(0);
;;; 	}
;;; 
;;; 	while (curr_entry)
;;; 	{
;;; 		if (!curr_entry)
;;; 		{
;;; 			tape.state = TS_STOPPED;
;;; 			machine->machine_play_tape(0);
;;; 			return;
;;; 		}
;;; 
;;; 		switch (curr_entry->type)

        mov       ebp, DWORD PTR [eax]                          ;728.11
$LN497:
        lea       edx, DWORD PTR [ebp-16]                       ;728.3
        cmp       edx, 74                                       ;728.3
        ja        $B16$74       ; Prob 50%                      ;728.3
                                ; LOE eax ebx ebp
$B16$4:                         ; Preds $B16$3
        mov       edx, DWORD PTR $$1$$TPKT$19_0$0$18[0+ebp*4-64] ;728.3
        jmp       edx                                           ;728.3
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$28$0$18::
$B16$15:                        ; Preds $B16$4
$LN498:

;;; 		{
;;; 			case 0x10:  //Standard Speed Data Block
;;; 				{
;;; 				STANDARD_DATA *data = (STANDARD_DATA *)curr_entry->data_ptr;
;;; 				unsigned short *tap_data = (unsigned short *)&data->data;
;;; 
;;; 				tape.state = TS_PILOT;
;;; 				tape.bit = 0;
;;; 
;;; 				tape.pilot = 2168;
;;; 				tape.sync1 = 667;
;;; 				tape.sync2 = 735;
;;; 				tape.zero = 855;
;;; 				tape.one = 1710;
;;; 				tape.pilot_tone = 8064;
;;; 				tape.used_bits = 8;
;;; 				tape.pause_ms = data->pause_ms;
;;; 
;;; 				tape.no_pilots = 0;
;;; 				tape.data_pos = 0;
;;; 				tape.pulses_done = 2;
;;; 
;;; 				tape.countdown = tape.pilot;
;;; 
;;; 				tape.block_len = *tap_data++;
;;; 				tape.byte_ptr = tape.byte_start = (unsigned char *)tap_data;
;;; 				}
;;; 				
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x11:  //Turbo Loading Data Block 
;;; 				{
;;; 				TURBO_DATA *data = (TURBO_DATA *)curr_entry->data_ptr;
;;; 				unsigned char *tap_data = (unsigned char *)(data+1);
;;; 
;;; 				tape.state = TS_PILOT;
;;; 				tape.bit = 0;
;;; 
;;; 				tape.pilot		= data->pilot;
;;; 				tape.sync1		= data->sync1;
;;; 				tape.sync2		= data->sync2;
;;; 				tape.zero		= data->zero;
;;; 				tape.one		= data->one;
;;; 				tape.pilot_tone	= data->pilot_tone;
;;; 				tape.used_bits	= data->used_bits;
;;; 				tape.pause_ms	= data->pause_ms;
;;; 
;;; 				tape.no_pilots = 0;
;;; 				tape.data_pos = 0;
;;; 				tape.pulses_done = 2;
;;; 
;;; 				tape.countdown = tape.pilot;
;;; 
;;; 				tape.block_len = curr_entry->data_len - sizeof(TURBO_DATA);
;;; 				tape.byte_ptr = tape.byte_start = (unsigned char *)tap_data;
;;; 				}
;;; 
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x12:  //Pure Tone 
;;; 				{
;;; 				s = (unsigned short *)curr_entry->data_ptr;
;;; 				tape.state = TS_TONE;
;;; 				tape.no_pilots = 1;
;;; 				tape.pilot = s[0];
;;; 				tape.pilot_tone  = s[1];
;;; 				tape.countdown = tape.pilot;
;;; 				}
;;; 				
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x13:  //Sequence of Pulses of Different Lengths 
;;; 				{
;;; 				c = (unsigned char *)curr_entry->data_ptr;
;;; 				tape.pulse_count = *c++;
;;; 				s = (unsigned short *)c;
;;; 				tape.state = TS_MULTITONE;
;;; 				tape.no_pilots = 1;
;;; 				tape.pilot = *s++;
;;; 				tape.countdown = tape.pilot;
;;; 				tape.pulses_done = 1;
;;; 				tape.pulse_ptr = s;
;;; 				}
;;; 
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x14:  //Pure Data Block 
;;; 				{
;;; 				PURE_DATA *data = (PURE_DATA *)curr_entry->data_ptr;
;;; 				unsigned char *tap_data = (unsigned char *)(data+1);
;;; 
;;; 				tape.state		= TS_DATA;
;;; 				tape.zero		= data->zero;
;;; 				tape.one		= data->one;
;;; 				tape.used_bits	= data->used_bits;
;;; 				tape.pause_ms	= data->pause_ms;
;;; 
;;; 				tape.no_pilots = 0;
;;; 				tape.data_pos = 0;
;;; 				tape.pulses_done = 2;
;;; 				tape.bit_counter = 0x80;
;;; 				tape.bit_limit = 1;
;;; 
;;; 				tape.block_len = curr_entry->data_len - sizeof(PURE_DATA);
;;; 				tape.byte_ptr   = tape.byte_start = (unsigned char *)tap_data;
;;; 				}
;;; 				
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x15:  //Direct Recording 
;;; 				{
;;; 				assert(0);
;;; 				//DIRECT_DATA data;
;;; 				//long data_len;
;;; 				//fread(&data, sizeof(DIRECT_DATA), 1, f);
;;; 				//data_len = calc_length(data.data_len);
;;; 				//fseek(f, data_len, SEEK_CUR);
;;; 				}
;;; 
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x16:  //C64 ROM Type Data Block 
;;; 				assert(0);
;;; 				//fread(&length, sizeof(long), 1, f);
;;; 				//fseek(f, length, SEEK_CUR);
;;; 				break;
;;; 
;;; 			case 0x17:  //C64 Turbo Tape Data Block 
;;; 				assert(0);
;;; 				//fread(&length, sizeof(long), 1, f);
;;; 				//fseek(f, length, SEEK_CUR);
;;; 				break;
;;; 
;;; 			case 0x20:  //Pause (Silence) or `Stop the Tape' Command 
;;; 				tape.state = TS_END;
;;; 				tape.pause_ms = *(unsigned short *)curr_entry->data_ptr;
;;; 
;;; 				//go do it!
;;; 				curr_entry = curr_entry->next;
;;; 				return;
;;; 
;;; 			case 0x21:  //Group Start
;;; 				break;
;;; 
;;; 			case 0x22:  //Group End 
;;; 				break;
;;; 
;;; 			case 0x23:  //Jump To Block 
;;; 				{
;;; 				short rel_jump;
;;; 				rel_jump = *(unsigned short *)curr_entry->data_ptr;
;;; 				assert(rel_jump);
;;; 				if (rel_jump < 0)
;;; 				{
;;; 					while (rel_jump++)
;;; 						curr_entry = curr_entry->prev;
;;; 				}
;;; 				else
;;; 				{
;;; 					while (rel_jump--)
;;; 						curr_entry = curr_entry->next;
;;; 				}
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x24:  //Loop Start 
;;; 				tzx_loop_start = curr_entry->block_number;
;;; 				tzx_loop_count = *(unsigned short *)curr_entry->data_ptr;
;;; 				assert(tzx_loop_count);
;;; 				break;
;;; 
;;; 			case 0x25:  //Loop End 
;;; 				tzx_loop_count--;
;;; 				if (tzx_loop_count)
;;; 				{
;;; 					while (curr_entry->block_number != tzx_loop_start)
;;; 						curr_entry = curr_entry->prev;
;;; 					//rely on curr_entry = curr_entry->next to skip over loop start
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x26:  //Call Sequence 
;;; 				assert(0);
;;; 				{
;;; 				short no_calls;
;;; 				short *calls;
;;; 				short call;
;;; 
;;; 				calls = (short *)curr_entry->data_ptr;
;;; 				tzx_call_start = curr_entry->block_number;
;;; 				no_calls = *calls++;
;;; 
;;; 				while (no_calls--)
;;; 				{
;;; 					call = *calls++;
;;; 					if (call < curr_entry->block_number)
;;; 					{
;;; 						while (call++)
;;; 							curr_entry = curr_entry->prev;
;;; 					}
;;; 					else
;;; 					{
;;; 						while (call--)
;;; 							curr_entry = curr_entry->prev;
;;; 					}
;;; 				}
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x27:  //Return From Sequence 
;;; 				assert(0);
;;; 				break;
;;; 
;;; 			case 0x28:  //Select Block 
;;; 				{
;;; 				assert(0);

        push      956                                           ;956.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;956.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;956.5
        call      __assert                                      ;956.5
                                ; LOE ebx
$B16$89:                        ; Preds $B16$15
        add       esp, 12                                       ;956.5
                                ; LOE ebx
$B16$16:                        ; Preds $B16$89
$LN499:

;;; 				//unsigned short block_size;
;;; 				//fread(&block_size, sizeof(short), 1, f);
;;; 				//fseek(f, (long)block_size, SEEK_CUR);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x2A:  //Stop Tape if in 48K Mode 
;;; 				//assert(0);
;;; 				//fread(&length, sizeof(long), 1, f);
;;; 				//fseek(f, length, SEEK_CUR);
;;; 				break;
;;; 
;;; 			case 0x30:  //Text Description 
;;; 				{
;;; 				//assert(0);
;;; 				//unsigned char name_len;
;;; 				//char name[256];
;;; 				//fread(&name_len, 1,1, f);
;;; 				//fread(name, name_len, 1, f);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x31:  //Message Block 
;;; 				{
;;; 				//assert(0);
;;; 				//unsigned char mess_s;
;;; 				//unsigned char mess_len;
;;; 				//char mess[256];
;;; 				//fread(&mess_s, 1,1, f);
;;; 				//fread(&mess_len, 1,1, f);
;;; 				//fread(mess, mess_len, 1, f);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x32:  //Archive Info 
;;; 				{
;;; 				//assert(0);
;;; 				//unsigned short block_size;
;;; 				//unsigned char n_strings;
;;; 				//
;;; 				//unsigned char text_id;
;;; 				//unsigned char text_len;
;;; 				//unsigned char text[256];
;;; 				//
;;; 				//fread(&block_size, sizeof(short), 1, f);
;;; 				//fread(&n_strings, 1, 1, f);
;;; 				//while (n_strings--)
;;; 				//{
;;; 				//	fread(&text_id, 1,1,f);
;;; 				//	fread(&text_len, 1,1,f);
;;; 				//	fread(text, text_len,1,f);
;;; 				//}
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x33:  //Hardware Type 
;;; 				{
;;; 				//assert(0);
;;; 				//unsigned char n_machines;
;;; 				//
;;; 				//unsigned char hw_type;
;;; 				//unsigned char hw_id;
;;; 				//unsigned char hw_value;
;;; 				//
;;; 				//fread(&n_machines, 1,1, f);
;;; 				//while (n_machines--)
;;; 				//{
;;; 				//	fread(&hw_type, 1,1, f);
;;; 				//	fread(&hw_id, 1,1, f);
;;; 				//	fread(&hw_value, 1,1, f);
;;; 				//
;;; 				//}
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x34:  //Emulation Info 
;;; 				{
;;; 				//assert(0);
;;; 				//EMULATION_DATA data;
;;; 				//fread(&data, sizeof(EMULATION_DATA), 1, f);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x35:  //Custom Info Block 
;;; 				{
;;; 				//assert(0);
;;; 				//char id_string[10];
;;; 				//fread(id_string, 10, 1, f);
;;; 				//fread(&length, sizeof(long), 1, f);
;;; 				//fseek(f, length, SEEK_CUR);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x40:  //Snapshot Block 
;;; 				{
;;; 				//assert(0);
;;; 				//unsigned char snapshot_type;
;;; 				//unsigned char snapshot_length[3];
;;; 				//long data_len;
;;; 				//
;;; 				//fread(&snapshot_type, 1,1, f);
;;; 				//fread(snapshot_length, 3,1, f);
;;; 				//data_len = calc_length(snapshot_length);
;;; 				//fseek(f, data_len, SEEK_CUR);
;;; 				}
;;; 				break;
;;; 
;;; 			case 0x5A:  //(90 dec, ASCII Letter `Z') 
;;; 				//fread(&header, sizeof(TZX_HEADER)-1, 1, f);
;;; 				break;
;;; 
;;; 			default:
;;; 				//fread(&length, sizeof(long), 1, f);
;;; 				//fseek(f, length, SEEK_CUR);
;;; 				break;
;;; 
;;; 		}
;;; 		curr_entry = curr_entry->next;

        mov       eax, DWORD PTR [ebx+8]                        ;1074.16
        jmp       $B16$74       ; Prob 100%                     ;1074.16
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$27$0$18::
$B16$18:                        ; Preds $B16$4
$LN500:
        push      951                                           ;951.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;951.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;951.5
        call      __assert                                      ;951.5
                                ; LOE ebx
$B16$90:                        ; Preds $B16$18
        add       esp, 12                                       ;951.5
                                ; LOE ebx
$B16$19:                        ; Preds $B16$90
$LN501:
        mov       eax, DWORD PTR [ebx+8]                        ;1074.16
        jmp       $B16$74       ; Prob 100%                     ;1074.16
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$26$0$18::
$B16$21:                        ; Preds $B16$4
$LN502:
        push      923                                           ;923.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;923.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;923.5
        call      __assert                                      ;923.5
                                ; LOE ebx
$B16$91:                        ; Preds $B16$21
        add       esp, 12                                       ;923.5
                                ; LOE ebx
$B16$22:                        ; Preds $B16$91
$LN503:
        mov       eax, DWORD PTR [ebx+8]                        ;929.22
        mov       ecx, DWORD PTR [eax+12]                       ;929.22
$LN504:
        mov       edx, DWORD PTR [eax+8]                        ;930.22
$LN505:
        mov       DWORD PTR [ebx+108], edx                      ;930.5
$LN506:
        movsx     ebp, WORD PTR [ecx]                           ;931.17
        add       ecx, 2                                        ;931.17
$LN507:
        lea       edx, DWORD PTR [ebp-1]                        ;933.12
$LN508:
        test      ebp, ebp                                      ;933.5
        je        $B16$74       ; Prob 2%                       ;933.5
                                ; LOE eax edx ecx ebx
$B16$24:                        ; Preds $B16$22 $B16$29
$LN509:
        movsx     esi, WORD PTR [ecx]                           ;935.14
        add       ecx, 2                                        ;935.14
$LN510:
        cmp       esi, DWORD PTR [eax+8]                        ;936.6
        jge       $B16$77       ; Prob 10%                      ;936.6
                                ; LOE eax edx ecx ebx esi
$B16$25:                        ; Preds $B16$24
$LN511:
        lea       ebp, DWORD PTR [esi+1]                        ;938.14
$LN512:
        test      esi, esi                                      ;938.7
        je        $B16$29       ; Prob 2%                       ;938.7
        
                                ; LOE eax edx ecx ebx ebp
$B16$27:                        ; Preds $B16$25 $B16$27
$LN513:
        mov       eax, DWORD PTR [eax+20]                       ;939.21
$LN514:
        mov       DWORD PTR [ebx+8], eax                        ;939.8
$LN515:
        movsx     esi, bp                                       ;938.14
        add       ebp, 1                                        ;938.14
$LN516:
        test      esi, esi                                      ;938.7
        jne       $B16$27       ; Prob 90%                      ;938.7
                                ; LOE eax edx ecx ebx ebp
$B16$29:                        ; Preds $B16$79 $B16$27 $B16$25 $B16$77
$LN517:
        movsx     ebp, dx                                       ;933.12
        add       edx, -1                                       ;933.12
$LN518:
        test      ebp, ebp                                      ;933.5
        jne       $B16$24       ; Prob 90%                      ;933.5
        jmp       $B16$74       ; Prob 100%                     ;933.5
        ALIGN     4
                                ; LOE eax edx ecx ebx
$$1$19_0$TAG$25$0$18::
$B16$32:                        ; Preds $B16$4
$LN519:
        mov       edx, DWORD PTR [ebx+104]                      ;913.5
        add       edx, -1                                       ;913.5
        mov       DWORD PTR [ebx+104], edx                      ;913.5
$LN520:
        je        $B16$74       ; Prob 50%                      ;914.5
                                ; LOE eax ebx
$B16$33:                        ; Preds $B16$32
$LN521:
        mov       edx, DWORD PTR [ebx+100]                      ;916.41
$LN522:
        cmp       edx, DWORD PTR [eax+8]                        ;916.6
        je        $B16$74       ; Prob 2%                       ;916.6
                                ; LOE eax edx ebx
$B16$35:                        ; Preds $B16$33 $B16$35
$LN523:
        mov       eax, DWORD PTR [eax+20]                       ;917.20
$LN524:
        mov       DWORD PTR [ebx+8], eax                        ;917.7
$LN525:
        cmp       edx, DWORD PTR [eax+8]                        ;916.6
        jne       $B16$35       ; Prob 90%                      ;916.6
        jmp       $B16$74       ; Prob 100%                     ;916.6
        ALIGN     4
                                ; LOE eax edx ebx
$$1$19_0$TAG$24$0$18::
$B16$38:                        ; Preds $B16$4
$LN526:
        mov       edx, DWORD PTR [eax+8]                        ;907.22
$LN527:
        mov       DWORD PTR [ebx+100], edx                      ;907.5
$LN528:
        mov       ebp, DWORD PTR [eax+12]                       ;908.41
        movzx     esi, WORD PTR [ebp]                           ;908.41
$LN529:
        mov       DWORD PTR [ebx+104], esi                      ;908.5
$LN530:
        test      esi, esi                                      ;909.5
        jne       $B16$74       ; Prob 78%                      ;909.5
                                ; LOE eax ebx
$B16$39:                        ; Preds $B16$38
        push      909                                           ;909.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;909.5
        push      OFFSET FLAT: ??_C@_0P@A@tzx_loop_count?$AA@   ;909.5
        call      __assert                                      ;909.5
                                ; LOE ebx
$B16$92:                        ; Preds $B16$39
        add       esp, 12                                       ;909.5
                                ; LOE ebx
$B16$40:                        ; Preds $B16$92
$LN531:
        mov       eax, DWORD PTR [ebx+8]                        ;1074.16
        jmp       $B16$74       ; Prob 100%                     ;1074.16
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$23$0$18::
$B16$42:                        ; Preds $B16$4
$LN532:
        mov       edx, DWORD PTR [eax+12]                       ;891.35
        movsx     ebp, WORD PTR [edx]                           ;891.35
$LN533:
        test      ebp, ebp                                      ;892.5
        jne       $B16$45       ; Prob 78%                      ;892.5
                                ; LOE eax ebx ebp
$B16$43:                        ; Preds $B16$42
        push      892                                           ;892.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;892.5
        push      OFFSET FLAT: ??_C@_08A@rel_jump?$AA@          ;892.5
        call      __assert                                      ;892.5
                                ; LOE ebx ebp
$B16$93:                        ; Preds $B16$43
        add       esp, 12                                       ;892.5
                                ; LOE ebx ebp
$B16$44:                        ; Preds $B16$93
$LN534:
        mov       eax, DWORD PTR [ebx+8]                        ;896.20
                                ; LOE eax ebx ebp
$B16$45:                        ; Preds $B16$44 $B16$42
$LN535:
        test      ebp, ebp                                      ;893.5
        jl        $B16$81       ; Prob 16%                      ;893.5
                                ; LOE eax ebx ebp
$B16$46:                        ; Preds $B16$45
$LN536:
        je        $B16$74       ; Prob 2%                       ;900.6
                                ; LOE eax ebx ebp
$B16$47:                        ; Preds $B16$46
        mov       edx, 1                                        ;900.6
                                ; LOE eax edx ebx ebp
$B16$48:                        ; Preds $B16$48 $B16$47
$LN537:
        mov       eax, DWORD PTR [eax+24]                       ;901.20
$LN538:
        mov       DWORD PTR [ebx+8], eax                        ;901.7
$LN539:
        add       edx, 1                                        ;900.6
        cmp       edx, ebp                                      ;900.6
        jle       $B16$48       ; Prob 99%                      ;900.6
        jmp       $B16$74       ; Prob 100%                     ;900.6
        ALIGN     4
                                ; LOE eax edx ebx ebp
$$1$19_0$TAG$20$0$18::
$B16$53:                        ; Preds $B16$4
$LN540:
        mov       DWORD PTR [ebx+12], 7                         ;875.5
$LN541:
        mov       edx, DWORD PTR [eax+12]                       ;876.40
        movzx     ebp, WORD PTR [edx]                           ;876.40
$LN542:
        mov       DWORD PTR [ebx+48], ebp                       ;876.5
$LN543:
        mov       eax, DWORD PTR [eax+24]                       ;879.18
$LN544:
        mov       DWORD PTR [ebx+8], eax                        ;879.5
$LN545:
        pop       ebx                                           ;880.5
        pop       ebp                                           ;880.5
        pop       esi                                           ;880.5
        pop       edi                                           ;880.5
        ret                                                     ;880.5
                                ; LOE
$$1$19_0$TAG$17$0$18::
$B16$56:                        ; Preds $B16$4
$LN546:
        push      869                                           ;869.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;869.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;869.5
        call      __assert                                      ;869.5
                                ; LOE ebx
$B16$94:                        ; Preds $B16$56
        add       esp, 12                                       ;869.5
                                ; LOE ebx
$B16$57:                        ; Preds $B16$94
$LN547:
        mov       eax, DWORD PTR [ebx+8]                        ;1074.16
        jmp       $B16$74       ; Prob 100%                     ;1074.16
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$16$0$18::
$B16$59:                        ; Preds $B16$4
$LN548:
        push      863                                           ;863.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;863.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;863.5
        call      __assert                                      ;863.5
                                ; LOE ebx
$B16$95:                        ; Preds $B16$59
        add       esp, 12                                       ;863.5
                                ; LOE ebx
$B16$60:                        ; Preds $B16$95
$LN549:
        mov       eax, DWORD PTR [ebx+8]                        ;1074.16
        jmp       $B16$74       ; Prob 100%                     ;1074.16
        ALIGN     4
                                ; LOE eax ebx
$$1$19_0$TAG$15$0$18::
$B16$62:                        ; Preds $B16$4
$LN550:
        push      850                                           ;850.5
        push      OFFSET FLAT: ??_C@_0M@A@?4?2tapes?4cpp?$AA@   ;850.5
        push      OFFSET FLAT: ??_C@_01A@0?$AA@                 ;850.5
        call      __assert                                      ;850.5
                                ; LOE ebx
$B16$63:                        ; Preds $B16$62
$LN551:
        mov       eax, DWORD PTR [ebx+8]                        ;859.18
        mov       edx, DWORD PTR [eax+24]                       ;859.18
$LN552:
        mov       DWORD PTR [ebx+8], edx                        ;859.5
$LN553:
        add       esp, 12                                       ;860.5
        pop       ebx                                           ;860.5
        pop       ebp                                           ;860.5
        pop       esi                                           ;860.5
        pop       edi                                           ;860.5
        ret                                                     ;860.5
                                ; LOE
$$1$19_0$TAG$14$0$18::
$B16$65:                        ; Preds $B16$4
$LN554:
        mov       ecx, DWORD PTR [eax+12]                       ;825.36
$LN555:
        mov       DWORD PTR [ebx+12], 4                         ;828.5
$LN556:
        movzx     ebp, WORD PTR [ecx]                           ;829.18
$LN557:
        lea       edx, DWORD PTR [ecx+10]                       ;826.49
$LN558:
        mov       DWORD PTR [ebx+32], ebp                       ;829.5
$LN559:
        movzx     esi, WORD PTR [ecx+2]                         ;830.17
$LN560:
        mov       DWORD PTR [ebx+36], esi                       ;830.5
$LN561:
        movzx     edi, BYTE PTR [ecx+4]                         ;831.22
$LN562:
        mov       DWORD PTR [ebx+44], edi                       ;831.5
$LN563:
        movzx     ebp, WORD PTR [ecx+5]                         ;832.21
$LN564:
        mov       DWORD PTR [ebx+76], 2                         ;836.5
$LN565:
        mov       DWORD PTR [ebx+48], ebp                       ;832.5
$LN566:
        xor       ebp, ebp                                      ;834.5
        mov       DWORD PTR [ebx+56], ebp                       ;834.5
$LN567:
        mov       DWORD PTR [ebx+88], 128                       ;837.5
$LN568:
        mov       DWORD PTR [ebx+72], ebp                       ;835.5
$LN569:
        mov       DWORD PTR [ebx+92], 1                         ;838.5
$LN570:
        mov       ebp, DWORD PTR [eax+16]                       ;840.22
$LN571:
        add       ebp, -10                                      ;840.45
$LN572:
        mov       DWORD PTR [ebx+52], ebp                       ;840.5
$LN573:
        mov       DWORD PTR [ebx+64], edx                       ;841.23
$LN574:
        mov       DWORD PTR [ebx+60], edx                       ;841.5
$LN575:
        mov       eax, DWORD PTR [eax+24]                       ;845.18
$LN576:
        mov       DWORD PTR [ebx+8], eax                        ;845.5
$LN577:
        pop       ebx                                           ;846.5
        pop       ebp                                           ;846.5
        pop       esi                                           ;846.5
        pop       edi                                           ;846.5
        ret                                                     ;846.5
                                ; LOE
$$1$19_0$TAG$13$0$18::
$B16$67:                        ; Preds $B16$4
$LN578:
        mov       edi, DWORD PTR [eax+12]                       ;808.26
$LN579:
        movzx     edx, BYTE PTR [edi]                           ;809.25
$LN580:
        mov       DWORD PTR [ebx+12], 6                         ;811.5
$LN581:
        mov       DWORD PTR [ebx+80], edx                       ;809.5
$LN582:
        mov       esi, 1                                        ;812.5
        mov       DWORD PTR [ebx+56], esi                       ;812.5
$LN583:
        movzx     ebp, WORD PTR [edi+1]                         ;813.19
$LN584:
        mov       DWORD PTR [ebx+20], ebp                       ;813.5
$LN585:
        mov       DWORD PTR [ebx+96], ebp                       ;814.5
$LN586:
        mov       DWORD PTR [ebx+76], esi                       ;815.5
$LN587:
        add       edi, 3                                        ;813.19
$LN588:
        mov       DWORD PTR [ebx+84], edi                       ;816.5
$LN589:
        mov       eax, DWORD PTR [eax+24]                       ;820.18
$LN590:
        mov       DWORD PTR [ebx+8], eax                        ;820.5
$LN591:
        pop       ebx                                           ;821.5
        pop       ebp                                           ;821.5
        pop       esi                                           ;821.5
        pop       edi                                           ;821.5
        ret                                                     ;821.5
                                ; LOE
$$1$19_0$TAG$12$0$18::
$B16$69:                        ; Preds $B16$4
$LN592:
        mov       edx, DWORD PTR [eax+12]                       ;794.27
$LN593:
        mov       DWORD PTR [ebx+12], 5                         ;795.5
$LN594:
        mov       DWORD PTR [ebx+56], 1                         ;796.5
$LN595:
        movzx     esi, WORD PTR [edx]                           ;797.18
$LN596:
        mov       DWORD PTR [ebx+20], esi                       ;797.5
$LN597:
        movzx     ebp, WORD PTR [edx+2]                         ;798.24
$LN598:
        mov       DWORD PTR [ebx+40], ebp                       ;798.5
$LN599:
        mov       DWORD PTR [ebx+96], esi                       ;799.5
$LN600:
        mov       eax, DWORD PTR [eax+24]                       ;803.18
$LN601:
        mov       DWORD PTR [ebx+8], eax                        ;803.5
$LN602:
        pop       ebx                                           ;804.5
        pop       ebp                                           ;804.5
        pop       esi                                           ;804.5
        pop       edi                                           ;804.5
        ret                                                     ;804.5
                                ; LOE
$$1$19_0$TAG$11$0$18::
$B16$71:                        ; Preds $B16$4
$LN603:
        mov       ecx, DWORD PTR [eax+12]                       ;763.38
$LN604:
        mov       DWORD PTR [ebx+12], 1                         ;766.5
$LN605:
        lea       esi, DWORD PTR [ecx+18]                       ;764.49
$LN606:
        xor       edx, edx                                      ;767.5
        mov       BYTE PTR [ebx+16], dl                         ;767.5
$LN607:
        movzx     ebp, WORD PTR [ecx]                           ;769.19
$LN608:
        mov       DWORD PTR [ebx+20], ebp                       ;769.5
$LN609:
        movzx     edi, WORD PTR [ecx+2]                         ;770.19
$LN610:
        mov       DWORD PTR [ebx+24], edi                       ;770.5
$LN611:
        movzx     edi, WORD PTR [ecx+4]                         ;771.19
$LN612:
        mov       DWORD PTR [ebx+28], edi                       ;771.5
$LN613:
        movzx     edi, WORD PTR [ecx+6]                         ;772.18
$LN614:
        mov       DWORD PTR [ebx+32], edi                       ;772.5
$LN615:
        movzx     edi, WORD PTR [ecx+8]                         ;773.17
$LN616:
        mov       DWORD PTR [ebx+36], edi                       ;773.5
$LN617:
        movzx     edi, WORD PTR [ecx+10]                        ;774.23
$LN618:
        mov       DWORD PTR [ebx+40], edi                       ;774.5
$LN619:
        movzx     edi, BYTE PTR [ecx+12]                        ;775.22
$LN620:
        mov       DWORD PTR [ebx+44], edi                       ;775.5
$LN621:
        movzx     edi, WORD PTR [ecx+13]                        ;776.21
$LN622:
        mov       DWORD PTR [ebx+48], edi                       ;776.5
$LN623:
        mov       DWORD PTR [ebx+56], edx                       ;778.5
$LN624:
        mov       DWORD PTR [ebx+76], 2                         ;780.5
$LN625:
        mov       DWORD PTR [ebx+72], edx                       ;779.5
$LN626:
        mov       DWORD PTR [ebx+96], ebp                       ;782.5
$LN627:
        mov       edx, DWORD PTR [eax+16]                       ;784.22
$LN628:
        add       edx, -18                                      ;784.45
$LN629:
        mov       DWORD PTR [ebx+52], edx                       ;784.5
$LN630:
        mov       DWORD PTR [ebx+64], esi                       ;785.21
$LN631:
        mov       DWORD PTR [ebx+60], esi                       ;785.5
$LN632:
        mov       eax, DWORD PTR [eax+24]                       ;789.18
$LN633:
        mov       DWORD PTR [ebx+8], eax                        ;789.5
$LN634:
        pop       ebx                                           ;790.5
        pop       ebp                                           ;790.5
        pop       esi                                           ;790.5
        pop       edi                                           ;790.5
        ret                                                     ;790.5
                                ; LOE
$$1$19_0$TAG$10$0$18::
$B16$73:                        ; Preds $B16$4
$LN635:
        mov       ecx, DWORD PTR [eax+12]                       ;732.44
$LN636:
        mov       DWORD PTR [ebx+12], 1                         ;735.5
$LN637:
        xor       edx, edx                                      ;736.5
        mov       BYTE PTR [ebx+16], dl                         ;736.5
$LN638:
        mov       DWORD PTR [ebx+24], 667                       ;739.5
$LN639:
        mov       esi, 2168                                     ;738.5
        mov       DWORD PTR [ebx+20], esi                       ;738.5
$LN640:
        mov       DWORD PTR [ebx+28], 735                       ;740.5
$LN641:
        mov       DWORD PTR [ebx+32], 855                       ;741.5
$LN642:
        mov       DWORD PTR [ebx+36], 1710                      ;742.5
$LN643:
        mov       DWORD PTR [ebx+40], 8064                      ;743.5
$LN644:
        mov       DWORD PTR [ebx+44], 8                         ;744.5
$LN645:
        movzx     ebp, WORD PTR [ecx]                           ;745.21
$LN646:
        mov       DWORD PTR [ebx+48], ebp                       ;745.5
$LN647:
        mov       DWORD PTR [ebx+56], edx                       ;747.5
$LN648:
        mov       DWORD PTR [ebx+76], 2                         ;749.5
$LN649:
        mov       DWORD PTR [ebx+72], edx                       ;748.5
$LN650:
        mov       DWORD PTR [ebx+96], esi                       ;751.5
$LN651:
        movzx     edi, WORD PTR [ecx+2]                         ;753.23
$LN652:
        mov       DWORD PTR [ebx+52], edi                       ;753.5
$LN653:
        add       ecx, 4                                        ;753.23
$LN654:
        mov       DWORD PTR [ebx+64], ecx                       ;754.21
$LN655:
        mov       DWORD PTR [ebx+60], ecx                       ;754.5
$LN656:
        mov       eax, DWORD PTR [eax+24]                       ;758.18
$LN657:
        mov       DWORD PTR [ebx+8], eax                        ;758.5
$LN658:
        pop       ebx                                           ;759.5
        pop       ebp                                           ;759.5
        pop       esi                                           ;759.5
        pop       edi                                           ;759.5
        ret                                                     ;759.5
                                ; LOE
$$1$19_0$TAG$5a$0$18::
$$1$19_0$TAG$40$0$18::
$$1$19_0$TAG$35$0$18::
$$1$19_0$TAG$34$0$18::
$$1$19_0$TAG$33$0$18::
$$1$19_0$TAG$32$0$18::
$$1$19_0$TAG$31$0$18::
$$1$19_0$TAG$30$0$18::
$$1$19_0$TAG$2a$0$18::
$$1$19_0$TAG$22$0$18::
$$1$19_0$TAG$21$0$18::
$$1$19_0$TAG$DEFAULT$0$18::
$B16$74:                        ; Preds $B16$83 $B16$4 $B16$4 $B16$4 $B16$48
                                ;       $B16$35 $B16$29 $B16$4 $B16$4 $B16$4
                                ;       $B16$4 $B16$4 $B16$4 $B16$4 $B16$4
                                ;       $B16$4 $B16$81 $B16$46 $B16$38 $B16$33
                                ;       $B16$32 $B16$22 $B16$60 $B16$57 $B16$40
                                ;       $B16$19 $B16$16 $B16$3
$LN659:
        mov       eax, DWORD PTR [eax+24]                       ;1074.16
$LN660:
        mov       DWORD PTR [ebx+8], eax                        ;1074.3
$LN661:
        test      eax, eax                                      ;719.2
        jne       $B16$3        ; Prob 98%                      ;719.2
                                ; LOE eax ebx
$B16$76:                        ; Preds $B16$74 $B16$86

;;; 	}
;;; }

$LN662:
        pop       ebx                                           ;1076.1
        pop       ebp                                           ;1076.1
        pop       esi                                           ;1076.1
        pop       edi                                           ;1076.1
        ret                                                     ;1076.1
                                ; LOE
$B16$77:                        ; Preds $B16$24                 ; Infreq
$LN663:
        lea       ebp, DWORD PTR [esi-1]                        ;943.14
$LN664:
        test      esi, esi                                      ;943.7
        je        $B16$29       ; Prob 2%                       ;943.7
                                ; LOE eax edx ecx ebx ebp
$B16$79:                        ; Preds $B16$77 $B16$79         ; Infreq
$LN665:
        mov       eax, DWORD PTR [eax+20]                       ;944.21
$LN666:
        mov       DWORD PTR [ebx+8], eax                        ;944.8
$LN667:
        movsx     esi, bp                                       ;943.14
        add       ebp, -1                                       ;943.14
$LN668:
        test      esi, esi                                      ;943.7
        jne       $B16$79       ; Prob 90%                      ;943.7
        jmp       $B16$29       ; Prob 100%                     ;943.7
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp
$B16$81:                        ; Preds $B16$45                 ; Infreq
$LN669:
        lea       edx, DWORD PTR [ebp+1]                        ;895.13
$LN670:
        je        $B16$74       ; Prob 2%                       ;895.6
                                ; LOE eax edx ebx
$B16$82:                        ; Preds $B16$81                 ; Infreq
        mov       ecx, 1                                        ;895.6
$LN671:
        movsx     edx, dx                                       ;895.13
        neg       edx                                           ;
        add       edx, 1                                        ;
                                ; LOE eax edx ecx ebx
$B16$83:                        ; Preds $B16$83 $B16$82         ; Infreq
$LN672:
        mov       eax, DWORD PTR [eax+20]                       ;896.20
$LN673:
        mov       DWORD PTR [ebx+8], eax                        ;896.7
$LN674:
        add       ecx, 1                                        ;895.6
        cmp       ecx, edx                                      ;895.6
        jle       $B16$83       ; Prob 99%                      ;895.6
        jmp       $B16$74       ; Prob 100%                     ;895.6
        ALIGN     4
                                ; LOE eax edx ecx ebx
$B16$85:                        ; Preds $B16$1                  ; Infreq
$LN675:
        mov       ecx, DWORD PTR ?machine@@3PAVMACHINE@@A       ;716.12
$LN676:
        xor       eax, eax                                      ;715.3
$LN677:
        push      eax                                           ;716.30
$LN678:
        mov       DWORD PTR [ebx+12], eax                       ;715.3
$LN679:
        call      ?machine_play_tape@MACHINE@@QAEX_N@Z          ;716.12
                                ; LOE ebx
$B16$86:                        ; Preds $B16$85                 ; Infreq
$LN680:
        mov       eax, DWORD PTR [ebx+8]                        ;719.9
$LN681:
        test      eax, eax                                      ;719.2
        jne       $B16$3        ; Prob 99%                      ;719.2
        jmp       $B16$76       ; Prob 100%                     ;719.2
        ALIGN     4
                                ; LOE eax ebx
; mark_end;
?next_tape_block@TAPE@@AAEXXZ ENDP
.LN?next_tape_block@TAPE@@AAEXXZ:
;?next_tape_block@TAPE@@AAEXXZ	ENDS
_TEXT	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
	DD 1 DUP (0)	; pad
$$1$$TPKT$19_0$0$18	DD	OFFSET FLAT: $$1$19_0$TAG$10$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$11$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$12$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$13$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$14$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$15$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$16$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$17$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$20$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$21$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$22$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$23$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$24$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$25$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$26$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$27$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$28$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$2a$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$30$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$31$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$32$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$33$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$34$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$35$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$40$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$DEFAULT$0$18
	DD	OFFSET FLAT: $$1$19_0$TAG$5a$0$18
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?next_tape_block@TAPE@@AAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?calc_length@TAPE@@AAEJPAE@Z
; -- Begin  ?calc_length@TAPE@@AAEJPAE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?calc_length@TAPE@@AAEJPAE@Z

?calc_length@TAPE@@AAEJPAE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(d): 4 + esp
$B17$1:                         ; Preds $B17$0

;;; {

$LN682:
$LN683:
        mov       ecx, DWORD PTR [esp+4]                        ;184.12
$LN684:

;;; return (long)d[0]+256*(long)d[1]+65536*(long)d[2];

        movzx     eax, BYTE PTR [ecx]                           ;186.14
$LN685:
        movzx     edx, BYTE PTR [ecx+1]                         ;186.29
        shl       edx, 8                                        ;186.29
        add       eax, edx                                      ;186.29
$LN686:
        movzx     edx, BYTE PTR [ecx+2]                         ;186.46
        shl       edx, 16                                       ;186.46
        add       eax, edx                                      ;186.46
        ret       4                                             ;186.46
        ALIGN     4
                                ; LOE
; mark_end;
?calc_length@TAPE@@AAEJPAE@Z ENDP
.LN?calc_length@TAPE@@AAEJPAE@Z:
;?calc_length@TAPE@@AAEJPAE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?calc_length@TAPE@@AAEJPAE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?init_tape@TAPE@@QAEXXZ
; -- Begin  ?init_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?init_tape@TAPE@@QAEXXZ

?init_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B18$1:                         ; Preds $B18$0

;;; {

$LN687:
$LN688:

;;; 	tape.state = TS_STOPPED;

        mov       DWORD PTR [ecx+12], 0                         ;1248.2

;;; }

$LN689:
        ret                                                     ;1249.1
        ALIGN     4
                                ; LOE
; mark_end;
?init_tape@TAPE@@QAEXXZ ENDP
.LN?init_tape@TAPE@@QAEXXZ:
;?init_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?init_tape@TAPE@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?stop_tape@TAPE@@QAEXXZ
; -- Begin  ?stop_tape@TAPE@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?stop_tape@TAPE@@QAEXXZ

?stop_tape@TAPE@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B19$1:                         ; Preds $B19$0

;;; {

$LN690:
$LN691:

;;; 	tape.state = TS_STOPPED;

        mov       DWORD PTR [ecx+12], 0                         ;1240.2

;;; }

$LN692:
        ret                                                     ;1241.1
        ALIGN     4
                                ; LOE
; mark_end;
?stop_tape@TAPE@@QAEXXZ ENDP
.LN?stop_tape@TAPE@@QAEXXZ:
;?stop_tape@TAPE@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?stop_tape@TAPE@@QAEXXZ
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@
;??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@
??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	83
	DB	116
	DB	97
	DB	110
	DB	100
	DB	97
	DB	114
	DB	100
	DB	32
	DB	83
	DB	112
	DB	101
	DB	101
	DB	100
	DB	32
	DB	68
	DB	97
	DB	116
	DB	97
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0CE@A@?$CF3d?5?$CF02X?5Standard?5Speed?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@
;??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@
??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	84
	DB	117
	DB	114
	DB	98
	DB	111
	DB	32
	DB	76
	DB	111
	DB	97
	DB	100
	DB	105
	DB	110
	DB	103
	DB	32
	DB	68
	DB	97
	DB	116
	DB	97
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0CD@A@?$CF3d?5?$CF02X?5Turbo?5Loading?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@
??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	80
	DB	117
	DB	114
	DB	101
	DB	32
	DB	84
	DB	111
	DB	110
	DB	101
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Tone?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@
;??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@
??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	83
	DB	101
	DB	113
	DB	117
	DB	101
	DB	110
	DB	99
	DB	101
	DB	32
	DB	111
	DB	102
	DB	32
	DB	80
	DB	117
	DB	108
	DB	115
	DB	101
	DB	115
	DB	10
	DB	0
;??_C@_0BN@A@?$CF3d?5?$CF02X?5Sequence?5of?5Pulses?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@
??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	80
	DB	117
	DB	114
	DB	101
	DB	32
	DB	68
	DB	97
	DB	116
	DB	97
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Pure?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@
;??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@
??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	68
	DB	105
	DB	114
	DB	101
	DB	99
	DB	116
	DB	32
	DB	82
	DB	101
	DB	99
	DB	111
	DB	114
	DB	100
	DB	105
	DB	110
	DB	103
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0CB@A@?$CF3d?5?$CF02X?5Direct?5Recording?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@
??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	67
	DB	54
	DB	52
	DB	32
	DB	68
	DB	97
	DB	116
	DB	97
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5C64?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@
;??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@
??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	67
	DB	54
	DB	52
	DB	32
	DB	84
	DB	117
	DB	114
	DB	98
	DB	111
	DB	32
	DB	68
	DB	97
	DB	116
	DB	97
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BP@A@?$CF3d?5?$CF02X?5C64?5Turbo?5Data?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@
;??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@
??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	80
	DB	97
	DB	117
	DB	115
	DB	101
	DB	10
	DB	0
;??_C@_0BA@A@?$CF3d?5?$CF02X?5Pause?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@
;??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@
??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	71
	DB	114
	DB	111
	DB	117
	DB	112
	DB	32
	DB	83
	DB	116
	DB	97
	DB	114
	DB	116
	DB	32
	DB	34
	DB	37
	DB	46
	DB	42
	DB	115
	DB	34
	DB	10
	DB	0
;??_C@_0BN@A@?$CF3d?5?$CF02X?5Group?5Start?5?$CC?$CF?4?$CKs?$CC?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@
;??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@
??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	71
	DB	114
	DB	111
	DB	117
	DB	112
	DB	32
	DB	69
	DB	110
	DB	100
	DB	10
	DB	0
;??_C@_0BE@A@?$CF3d?5?$CF02X?5Group?5End?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@
??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	74
	DB	117
	DB	109
	DB	112
	DB	45
	DB	84
	DB	111
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Jump?9To?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@
;??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@
??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	76
	DB	111
	DB	111
	DB	112
	DB	32
	DB	83
	DB	116
	DB	97
	DB	114
	DB	116
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BL@A@?$CF3d?5?$CF02X?5Loop?5Start?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@
??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	76
	DB	111
	DB	111
	DB	112
	DB	32
	DB	69
	DB	110
	DB	100
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5Loop?5End?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@
;??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@
??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	67
	DB	97
	DB	108
	DB	108
	DB	32
	DB	83
	DB	101
	DB	113
	DB	117
	DB	101
	DB	110
	DB	99
	DB	101
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BO@A@?$CF3d?5?$CF02X?5Call?5Sequence?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@
??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	67
	DB	97
	DB	108
	DB	108
	DB	45
	DB	82
	DB	101
	DB	116
	DB	117
	DB	114
	DB	110
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Call?9Return?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@
??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	83
	DB	101
	DB	108
	DB	101
	DB	99
	DB	116
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Select?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@
??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	83
	DB	116
	DB	111
	DB	112
	DB	45
	DB	105
	DB	102
	DB	45
	DB	52
	DB	56
	DB	75
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Stop?9if?948K?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@
??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	68
	DB	101
	DB	115
	DB	99
	DB	114
	DB	105
	DB	112
	DB	116
	DB	111
	DB	110
	DB	32
	DB	37
	DB	46
	DB	42
	DB	115
	DB	10
	DB	0
;??_C@_0BK@A@?$CF3d?5?$CF02X?5Descripton?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@
??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	77
	DB	101
	DB	115
	DB	115
	DB	97
	DB	103
	DB	101
	DB	32
	DB	37
	DB	46
	DB	42
	DB	115
	DB	10
	DB	0
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Message?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@
??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	65
	DB	114
	DB	99
	DB	104
	DB	105
	DB	118
	DB	101
	DB	32
	DB	73
	DB	110
	DB	102
	DB	111
	DB	10
	DB	0
;??_C@_0BH@A@?$CF3d?5?$CF02X?5Archive?5Info?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Full?5Title?3?5?$AA@
;??_C@_0N@A@Full?5Title?3?5?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@Full?5Title?3?5?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Full?5Title?3?5?$AA@
??_C@_0N@A@Full?5Title?3?5?$AA@	DB	70
	DB	117
	DB	108
	DB	108
	DB	32
	DB	84
	DB	105
	DB	116
	DB	108
	DB	101
	DB	58
	DB	32
	DB	0
;??_C@_0N@A@Full?5Title?3?5?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@Software?5House?1Publisher?3?$AA@
;??_C@_0BK@A@Software?5House?1Publisher?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@Software?5House?1Publisher?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@Software?5House?1Publisher?3?$AA@
??_C@_0BK@A@Software?5House?1Publisher?3?$AA@	DB	83
	DB	111
	DB	102
	DB	116
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	72
	DB	111
	DB	117
	DB	115
	DB	101
	DB	47
	DB	80
	DB	117
	DB	98
	DB	108
	DB	105
	DB	115
	DB	104
	DB	101
	DB	114
	DB	58
	DB	0
;??_C@_0BK@A@Software?5House?1Publisher?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Author?$CIs?$CJ?3?$AA@
;??_C@_0L@A@Author?$CIs?$CJ?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Author?$CIs?$CJ?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Author?$CIs?$CJ?3?$AA@
??_C@_0L@A@Author?$CIs?$CJ?3?$AA@	DB	65
	DB	117
	DB	116
	DB	104
	DB	111
	DB	114
	DB	40
	DB	115
	DB	41
	DB	58
	DB	0
;??_C@_0L@A@Author?$CIs?$CJ?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@Year?5of?5Publication?3?$AA@
;??_C@_0BF@A@Year?5of?5Publication?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@Year?5of?5Publication?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@Year?5of?5Publication?3?$AA@
??_C@_0BF@A@Year?5of?5Publication?3?$AA@	DB	89
	DB	101
	DB	97
	DB	114
	DB	32
	DB	111
	DB	102
	DB	32
	DB	80
	DB	117
	DB	98
	DB	108
	DB	105
	DB	99
	DB	97
	DB	116
	DB	105
	DB	111
	DB	110
	DB	58
	DB	0
;??_C@_0BF@A@Year?5of?5Publication?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Language?3?$AA@
;??_C@_09A@Language?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Language?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Language?3?$AA@
??_C@_09A@Language?3?$AA@	DB	76
	DB	97
	DB	110
	DB	103
	DB	117
	DB	97
	DB	103
	DB	101
	DB	58
	DB	0
;??_C@_09A@Language?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Game?1Utility?5Type?3?$AA@
;??_C@_0BD@A@Game?1Utility?5Type?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BD@A@Game?1Utility?5Type?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Game?1Utility?5Type?3?$AA@
??_C@_0BD@A@Game?1Utility?5Type?3?$AA@	DB	71
	DB	97
	DB	109
	DB	101
	DB	47
	DB	85
	DB	116
	DB	105
	DB	108
	DB	105
	DB	116
	DB	121
	DB	32
	DB	84
	DB	121
	DB	112
	DB	101
	DB	58
	DB	0
;??_C@_0BD@A@Game?1Utility?5Type?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Price?3?$AA@
;??_C@_06A@Price?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Price?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Price?3?$AA@
??_C@_06A@Price?3?$AA@	DB	80
	DB	114
	DB	105
	DB	99
	DB	101
	DB	58
	DB	0
;??_C@_06A@Price?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@
;??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@
??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@	DB	80
	DB	114
	DB	111
	DB	116
	DB	101
	DB	99
	DB	116
	DB	105
	DB	111
	DB	110
	DB	32
	DB	83
	DB	99
	DB	104
	DB	101
	DB	109
	DB	101
	DB	47
	DB	76
	DB	111
	DB	97
	DB	100
	DB	101
	DB	114
	DB	58
	DB	0
;??_C@_0BK@A@Protection?5Scheme?1Loader?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Origin?3?$AA@
;??_C@_07A@Origin?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@Origin?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Origin?3?$AA@
??_C@_07A@Origin?3?$AA@	DB	79
	DB	114
	DB	105
	DB	103
	DB	105
	DB	110
	DB	58
	DB	0
;??_C@_07A@Origin?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Comments?3?$AA@
;??_C@_09A@Comments?3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Comments?3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Comments?3?$AA@
??_C@_09A@Comments?3?$AA@	DB	67
	DB	111
	DB	109
	DB	109
	DB	101
	DB	110
	DB	116
	DB	115
	DB	58
	DB	0
;??_C@_09A@Comments?3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@
;??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@
??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	37
	DB	46
	DB	42
	DB	115
	DB	10
	DB	0
;??_C@_09A@?7?$CFs?5?$CF?4?$CKs?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@
??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	72
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	84
	DB	121
	DB	112
	DB	101
	DB	10
	DB	0
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Hardware?5Type?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Computers?$AA@
;??_C@_09A@Computers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Computers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Computers?$AA@
??_C@_09A@Computers?$AA@	DB	67
	DB	111
	DB	109
	DB	112
	DB	117
	DB	116
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_09A@Computers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@External?5Storage?$AA@
;??_C@_0BB@A@External?5Storage?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@External?5Storage?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@External?5Storage?$AA@
??_C@_0BB@A@External?5Storage?$AA@	DB	69
	DB	120
	DB	116
	DB	101
	DB	114
	DB	110
	DB	97
	DB	108
	DB	32
	DB	83
	DB	116
	DB	111
	DB	114
	DB	97
	DB	103
	DB	101
	DB	0
;??_C@_0BB@A@External?5Storage?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@
;??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@
??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@	DB	82
	DB	79
	DB	77
	DB	47
	DB	82
	DB	65
	DB	77
	DB	32
	DB	65
	DB	100
	DB	100
	DB	45
	DB	111
	DB	110
	DB	115
	DB	0
;??_C@_0BA@A@ROM?1RAM?5Add?9ons?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Sound?5Devices?$AA@
;??_C@_0O@A@Sound?5Devices?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@Sound?5Devices?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Sound?5Devices?$AA@
??_C@_0O@A@Sound?5Devices?$AA@	DB	83
	DB	111
	DB	117
	DB	110
	DB	100
	DB	32
	DB	68
	DB	101
	DB	118
	DB	105
	DB	99
	DB	101
	DB	115
	DB	0
;??_C@_0O@A@Sound?5Devices?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Joysticks?$AA@
;??_C@_09A@Joysticks?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Joysticks?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Joysticks?$AA@
??_C@_09A@Joysticks?$AA@	DB	74
	DB	111
	DB	121
	DB	115
	DB	116
	DB	105
	DB	99
	DB	107
	DB	115
	DB	0
;??_C@_09A@Joysticks?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@Mice?$AA@
;??_C@_04A@Mice?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@Mice?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@Mice?$AA@
??_C@_04A@Mice?$AA@	DB	77
	DB	105
	DB	99
	DB	101
	DB	0
;??_C@_04A@Mice?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Controllers?$AA@
;??_C@_0M@A@Controllers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@Controllers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Controllers?$AA@
??_C@_0M@A@Controllers?$AA@	DB	67
	DB	111
	DB	110
	DB	116
	DB	114
	DB	111
	DB	108
	DB	108
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_0M@A@Controllers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Serial?5IO?$AA@
;??_C@_09A@Serial?5IO?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Serial?5IO?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Serial?5IO?$AA@
??_C@_09A@Serial?5IO?$AA@	DB	83
	DB	101
	DB	114
	DB	105
	DB	97
	DB	108
	DB	32
	DB	73
	DB	79
	DB	0
;??_C@_09A@Serial?5IO?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Parallel?5IO?$AA@
;??_C@_0M@A@Parallel?5IO?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@Parallel?5IO?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Parallel?5IO?$AA@
??_C@_0M@A@Parallel?5IO?$AA@	DB	80
	DB	97
	DB	114
	DB	97
	DB	108
	DB	108
	DB	101
	DB	108
	DB	32
	DB	73
	DB	79
	DB	0
;??_C@_0M@A@Parallel?5IO?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Printers?$AA@
;??_C@_08A@Printers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@Printers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Printers?$AA@
??_C@_08A@Printers?$AA@	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_08A@Printers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Modems?$AA@
;??_C@_06A@Modems?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Modems?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Modems?$AA@
??_C@_06A@Modems?$AA@	DB	77
	DB	111
	DB	100
	DB	101
	DB	109
	DB	115
	DB	0
;??_C@_06A@Modems?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Digitisers?$AA@
;??_C@_0L@A@Digitisers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Digitisers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Digitisers?$AA@
??_C@_0L@A@Digitisers?$AA@	DB	68
	DB	105
	DB	103
	DB	105
	DB	116
	DB	105
	DB	115
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_0L@A@Digitisers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Network?5Adaptors?$AA@
;??_C@_0BB@A@Network?5Adaptors?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@Network?5Adaptors?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Network?5Adaptors?$AA@
??_C@_0BB@A@Network?5Adaptors?$AA@	DB	78
	DB	101
	DB	116
	DB	119
	DB	111
	DB	114
	DB	107
	DB	32
	DB	65
	DB	100
	DB	97
	DB	112
	DB	116
	DB	111
	DB	114
	DB	115
	DB	0
;??_C@_0BB@A@Network?5Adaptors?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Keyboards?$AA@
;??_C@_09A@Keyboards?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Keyboards?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Keyboards?$AA@
??_C@_09A@Keyboards?$AA@	DB	75
	DB	101
	DB	121
	DB	98
	DB	111
	DB	97
	DB	114
	DB	100
	DB	115
	DB	0
;??_C@_09A@Keyboards?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@AD?1DA?5Convertors?$AA@
;??_C@_0BB@A@AD?1DA?5Convertors?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@AD?1DA?5Convertors?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@AD?1DA?5Convertors?$AA@
??_C@_0BB@A@AD?1DA?5Convertors?$AA@	DB	65
	DB	68
	DB	47
	DB	68
	DB	65
	DB	32
	DB	67
	DB	111
	DB	110
	DB	118
	DB	101
	DB	114
	DB	116
	DB	111
	DB	114
	DB	115
	DB	0
;??_C@_0BB@A@AD?1DA?5Convertors?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@EPROM?5Programmers?$AA@
;??_C@_0BC@A@EPROM?5Programmers?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@EPROM?5Programmers?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@EPROM?5Programmers?$AA@
??_C@_0BC@A@EPROM?5Programmers?$AA@	DB	69
	DB	80
	DB	82
	DB	79
	DB	77
	DB	32
	DB	80
	DB	114
	DB	111
	DB	103
	DB	114
	DB	97
	DB	109
	DB	109
	DB	101
	DB	114
	DB	115
	DB	0
;??_C@_0BC@A@EPROM?5Programmers?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Unknown?$AA@
;??_C@_07A@Unknown?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@Unknown?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Unknown?$AA@
??_C@_07A@Unknown?$AA@	DB	85
	DB	110
	DB	107
	DB	110
	DB	111
	DB	119
	DB	110
	DB	0
;??_C@_07A@Unknown?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@ZX?5Spectrum?516k?$AA@
;??_C@_0BA@A@ZX?5Spectrum?516k?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@ZX?5Spectrum?516k?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@ZX?5Spectrum?516k?$AA@
??_C@_0BA@A@ZX?5Spectrum?516k?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	54
	DB	107
	DB	0
;??_C@_0BA@A@ZX?5Spectrum?516k?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@
;??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@
??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	52
	DB	56
	DB	107
	DB	44
	DB	32
	DB	80
	DB	108
	DB	117
	DB	115
	DB	0
;??_C@_0BG@A@ZX?5Spectrum?548k?0?5Plus?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@
;??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@
??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	52
	DB	56
	DB	107
	DB	32
	DB	73
	DB	83
	DB	83
	DB	85
	DB	69
	DB	32
	DB	49
	DB	0
;??_C@_0BI@A@ZX?5Spectrum?548k?5ISSUE?51?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@
;??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@
??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	32
	DB	40
	DB	83
	DB	105
	DB	110
	DB	99
	DB	108
	DB	97
	DB	105
	DB	114
	DB	41
	DB	0
;??_C@_0BM@A@ZX?5Spectrum?5128k?5?$CISinclair?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@
;??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@
??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	32
	DB	43
	DB	50
	DB	32
	DB	40
	DB	71
	DB	114
	DB	101
	DB	121
	DB	32
	DB	99
	DB	97
	DB	115
	DB	101
	DB	41
	DB	0
;??_C@_0CA@A@ZX?5Spectrum?5128k?5?$CL2?5?$CIGrey?5case?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@
;??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@
??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	32
	DB	43
	DB	50
	DB	65
	DB	44
	DB	32
	DB	43
	DB	51
	DB	0
;??_C@_0BJ@A@ZX?5Spectrum?5128k?5?$CL2A?0?5?$CL3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@
;??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@
??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@	DB	84
	DB	105
	DB	109
	DB	101
	DB	120
	DB	32
	DB	83
	DB	105
	DB	110
	DB	99
	DB	108
	DB	97
	DB	105
	DB	114
	DB	32
	DB	84
	DB	67
	DB	45
	DB	50
	DB	48
	DB	52
	DB	56
	DB	0
;??_C@_0BH@A@Timex?5Sinclair?5TC?92048?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@
;??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@
??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@	DB	84
	DB	105
	DB	109
	DB	101
	DB	120
	DB	32
	DB	83
	DB	105
	DB	110
	DB	99
	DB	108
	DB	97
	DB	105
	DB	114
	DB	32
	DB	84
	DB	83
	DB	45
	DB	50
	DB	48
	DB	54
	DB	56
	DB	0
;??_C@_0BH@A@Timex?5Sinclair?5TS?92068?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Pentagon?5128?$AA@
;??_C@_0N@A@Pentagon?5128?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@Pentagon?5128?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Pentagon?5128?$AA@
??_C@_0N@A@Pentagon?5128?$AA@	DB	80
	DB	101
	DB	110
	DB	116
	DB	97
	DB	103
	DB	111
	DB	110
	DB	32
	DB	49
	DB	50
	DB	56
	DB	0
;??_C@_0N@A@Pentagon?5128?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Sam?5Coupe?$AA@
;??_C@_09A@Sam?5Coupe?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Sam?5Coupe?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Sam?5Coupe?$AA@
??_C@_09A@Sam?5Coupe?$AA@	DB	83
	DB	97
	DB	109
	DB	32
	DB	67
	DB	111
	DB	117
	DB	112
	DB	101
	DB	0
;??_C@_09A@Sam?5Coupe?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Didaktik?5M?$AA@
;??_C@_0L@A@Didaktik?5M?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Didaktik?5M?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Didaktik?5M?$AA@
??_C@_0L@A@Didaktik?5M?$AA@	DB	68
	DB	105
	DB	100
	DB	97
	DB	107
	DB	116
	DB	105
	DB	107
	DB	32
	DB	77
	DB	0
;??_C@_0L@A@Didaktik?5M?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Didaktik?5Gama?$AA@
;??_C@_0O@A@Didaktik?5Gama?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@Didaktik?5Gama?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Didaktik?5Gama?$AA@
??_C@_0O@A@Didaktik?5Gama?$AA@	DB	68
	DB	105
	DB	100
	DB	97
	DB	107
	DB	116
	DB	105
	DB	107
	DB	32
	DB	71
	DB	97
	DB	109
	DB	97
	DB	0
;??_C@_0O@A@Didaktik?5Gama?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@
;??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@
??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@	DB	90
	DB	88
	DB	45
	DB	56
	DB	49
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	32
	DB	49
	DB	107
	DB	32
	DB	82
	DB	65
	DB	77
	DB	0
;??_C@_0BD@A@ZX?981?5with?5?51k?5RAM?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@
;??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@
??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@	DB	90
	DB	88
	DB	45
	DB	56
	DB	49
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	49
	DB	54
	DB	107
	DB	32
	DB	82
	DB	65
	DB	77
	DB	32
	DB	111
	DB	114
	DB	32
	DB	109
	DB	111
	DB	114
	DB	101
	DB	0
;??_C@_0BL@A@ZX?981?5with?516k?5RAM?5or?5more?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@
;??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@
??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	44
	DB	32
	DB	83
	DB	112
	DB	97
	DB	110
	DB	105
	DB	115
	DB	104
	DB	32
	DB	118
	DB	101
	DB	114
	DB	115
	DB	105
	DB	111
	DB	110
	DB	0
;??_C@_0CC@A@ZX?5Spectrum?5128k?0?5Spanish?5version?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@
;??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@
??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	44
	DB	32
	DB	65
	DB	114
	DB	97
	DB	98
	DB	105
	DB	99
	DB	32
	DB	118
	DB	101
	DB	114
	DB	115
	DB	105
	DB	111
	DB	110
	DB	0
;??_C@_0BM@A@ZX?5Spectrum?0?5Arabic?5version?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@TK?590?9X?$AA@
;??_C@_07A@TK?590?9X?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@TK?590?9X?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@TK?590?9X?$AA@
??_C@_07A@TK?590?9X?$AA@	DB	84
	DB	75
	DB	32
	DB	57
	DB	48
	DB	45
	DB	88
	DB	0
;??_C@_07A@TK?590?9X?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@TK?595?$AA@
;??_C@_05A@TK?595?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@TK?595?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@TK?595?$AA@
??_C@_05A@TK?595?$AA@	DB	84
	DB	75
	DB	32
	DB	57
	DB	53
	DB	0
;??_C@_05A@TK?595?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@Byte?$AA@
;??_C@_04A@Byte?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@Byte?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@Byte?$AA@
??_C@_04A@Byte?$AA@	DB	66
	DB	121
	DB	116
	DB	101
	DB	0
;??_C@_04A@Byte?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@Elwro?$AA@
;??_C@_05A@Elwro?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_05A@Elwro?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_05A@Elwro?$AA@
??_C@_05A@Elwro?$AA@	DB	69
	DB	108
	DB	119
	DB	114
	DB	111
	DB	0
;??_C@_05A@Elwro?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ZS?5Scorpion?$AA@
;??_C@_0M@A@ZS?5Scorpion?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@ZS?5Scorpion?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@ZS?5Scorpion?$AA@
??_C@_0M@A@ZS?5Scorpion?$AA@	DB	90
	DB	83
	DB	32
	DB	83
	DB	99
	DB	111
	DB	114
	DB	112
	DB	105
	DB	111
	DB	110
	DB	0
;??_C@_0M@A@ZS?5Scorpion?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5464?$AA@
;??_C@_0BA@A@Amstrad?5CPC?5464?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5464?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5464?$AA@
??_C@_0BA@A@Amstrad?5CPC?5464?$AA@	DB	65
	DB	109
	DB	115
	DB	116
	DB	114
	DB	97
	DB	100
	DB	32
	DB	67
	DB	80
	DB	67
	DB	32
	DB	52
	DB	54
	DB	52
	DB	0
;??_C@_0BA@A@Amstrad?5CPC?5464?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5664?$AA@
;??_C@_0BA@A@Amstrad?5CPC?5664?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5664?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Amstrad?5CPC?5664?$AA@
??_C@_0BA@A@Amstrad?5CPC?5664?$AA@	DB	65
	DB	109
	DB	115
	DB	116
	DB	114
	DB	97
	DB	100
	DB	32
	DB	67
	DB	80
	DB	67
	DB	32
	DB	54
	DB	54
	DB	52
	DB	0
;??_C@_0BA@A@Amstrad?5CPC?5664?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?56128?$AA@
;??_C@_0BB@A@Amstrad?5CPC?56128?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?56128?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?56128?$AA@
??_C@_0BB@A@Amstrad?5CPC?56128?$AA@	DB	65
	DB	109
	DB	115
	DB	116
	DB	114
	DB	97
	DB	100
	DB	32
	DB	67
	DB	80
	DB	67
	DB	32
	DB	54
	DB	49
	DB	50
	DB	56
	DB	0
;??_C@_0BB@A@Amstrad?5CPC?56128?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@
;??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@
??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@	DB	65
	DB	109
	DB	115
	DB	116
	DB	114
	DB	97
	DB	100
	DB	32
	DB	67
	DB	80
	DB	67
	DB	32
	DB	52
	DB	54
	DB	52
	DB	43
	DB	0
;??_C@_0BB@A@Amstrad?5CPC?5464?$CL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@
;??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@
??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@	DB	65
	DB	109
	DB	115
	DB	116
	DB	114
	DB	97
	DB	100
	DB	32
	DB	67
	DB	80
	DB	67
	DB	32
	DB	54
	DB	49
	DB	50
	DB	56
	DB	43
	DB	0
;??_C@_0BC@A@Amstrad?5CPC?56128?$CL?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Jupiter?5ACE?$AA@
;??_C@_0M@A@Jupiter?5ACE?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@Jupiter?5ACE?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@Jupiter?5ACE?$AA@
??_C@_0M@A@Jupiter?5ACE?$AA@	DB	74
	DB	117
	DB	112
	DB	105
	DB	116
	DB	101
	DB	114
	DB	32
	DB	65
	DB	67
	DB	69
	DB	0
;??_C@_0M@A@Jupiter?5ACE?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Enterprise?$AA@
;??_C@_0L@A@Enterprise?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Enterprise?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Enterprise?$AA@
??_C@_0L@A@Enterprise?$AA@	DB	69
	DB	110
	DB	116
	DB	101
	DB	114
	DB	112
	DB	114
	DB	105
	DB	115
	DB	101
	DB	0
;??_C@_0L@A@Enterprise?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Commodore?564?$AA@
;??_C@_0N@A@Commodore?564?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@Commodore?564?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Commodore?564?$AA@
??_C@_0N@A@Commodore?564?$AA@	DB	67
	DB	111
	DB	109
	DB	109
	DB	111
	DB	100
	DB	111
	DB	114
	DB	101
	DB	32
	DB	54
	DB	52
	DB	0
;??_C@_0N@A@Commodore?564?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Commodore?5128?$AA@
;??_C@_0O@A@Commodore?5128?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@Commodore?5128?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@Commodore?5128?$AA@
??_C@_0O@A@Commodore?5128?$AA@	DB	67
	DB	111
	DB	109
	DB	109
	DB	111
	DB	100
	DB	111
	DB	114
	DB	101
	DB	32
	DB	49
	DB	50
	DB	56
	DB	0
;??_C@_0O@A@Commodore?5128?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Microdrive?$AA@
;??_C@_0L@A@Microdrive?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Microdrive?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Microdrive?$AA@
??_C@_0L@A@Microdrive?$AA@	DB	77
	DB	105
	DB	99
	DB	114
	DB	111
	DB	100
	DB	114
	DB	105
	DB	118
	DB	101
	DB	0
;??_C@_0L@A@Microdrive?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Opus?5Discovery?$AA@
;??_C@_0P@A@Opus?5Discovery?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@Opus?5Discovery?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Opus?5Discovery?$AA@
??_C@_0P@A@Opus?5Discovery?$AA@	DB	79
	DB	112
	DB	117
	DB	115
	DB	32
	DB	68
	DB	105
	DB	115
	DB	99
	DB	111
	DB	118
	DB	101
	DB	114
	DB	121
	DB	0
;??_C@_0P@A@Opus?5Discovery?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Disciple?$AA@
;??_C@_08A@Disciple?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@Disciple?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Disciple?$AA@
??_C@_08A@Disciple?$AA@	DB	68
	DB	105
	DB	115
	DB	99
	DB	105
	DB	112
	DB	108
	DB	101
	DB	0
;??_C@_08A@Disciple?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Plus?9D?$AA@
;??_C@_06A@Plus?9D?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Plus?9D?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Plus?9D?$AA@
??_C@_06A@Plus?9D?$AA@	DB	80
	DB	108
	DB	117
	DB	115
	DB	45
	DB	68
	DB	0
;??_C@_06A@Plus?9D?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@Rotronics?5Wafadrive?$AA@
;??_C@_0BE@A@Rotronics?5Wafadrive?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BE@A@Rotronics?5Wafadrive?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@Rotronics?5Wafadrive?$AA@
??_C@_0BE@A@Rotronics?5Wafadrive?$AA@	DB	82
	DB	111
	DB	116
	DB	114
	DB	111
	DB	110
	DB	105
	DB	99
	DB	115
	DB	32
	DB	87
	DB	97
	DB	102
	DB	97
	DB	100
	DB	114
	DB	105
	DB	118
	DB	101
	DB	0
;??_C@_0BE@A@Rotronics?5Wafadrive?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@
;??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@
??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@	DB	84
	DB	82
	DB	45
	DB	68
	DB	79
	DB	83
	DB	32
	DB	40
	DB	66
	DB	101
	DB	116
	DB	97
	DB	68
	DB	105
	DB	115
	DB	107
	DB	41
	DB	0
;??_C@_0BC@A@TR?9DOS?5?$CIBetaDisk?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Byte?5Drive?$AA@
;??_C@_0L@A@Byte?5Drive?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Byte?5Drive?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Byte?5Drive?$AA@
??_C@_0L@A@Byte?5Drive?$AA@	DB	66
	DB	121
	DB	116
	DB	101
	DB	32
	DB	68
	DB	114
	DB	105
	DB	118
	DB	101
	DB	0
;??_C@_0L@A@Byte?5Drive?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Watsford?$AA@
;??_C@_08A@Watsford?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@Watsford?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Watsford?$AA@
??_C@_08A@Watsford?$AA@	DB	87
	DB	97
	DB	116
	DB	115
	DB	102
	DB	111
	DB	114
	DB	100
	DB	0
;??_C@_08A@Watsford?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@FIZ?$AA@
;??_C@_03A@FIZ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_03A@FIZ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_03A@FIZ?$AA@
??_C@_03A@FIZ?$AA@	DB	70
	DB	73
	DB	90
	DB	0
;??_C@_03A@FIZ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Radofin?$AA@
;??_C@_07A@Radofin?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@Radofin?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Radofin?$AA@
??_C@_07A@Radofin?$AA@	DB	82
	DB	97
	DB	100
	DB	111
	DB	102
	DB	105
	DB	110
	DB	0
;??_C@_07A@Radofin?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@Didaktik?5disk?5drives?$AA@
;??_C@_0BF@A@Didaktik?5disk?5drives?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@Didaktik?5disk?5drives?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@Didaktik?5disk?5drives?$AA@
??_C@_0BF@A@Didaktik?5disk?5drives?$AA@	DB	68
	DB	105
	DB	100
	DB	97
	DB	107
	DB	116
	DB	105
	DB	107
	DB	32
	DB	100
	DB	105
	DB	115
	DB	107
	DB	32
	DB	100
	DB	114
	DB	105
	DB	118
	DB	101
	DB	115
	DB	0
;??_C@_0BF@A@Didaktik?5disk?5drives?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@
;??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@
??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@	DB	66
	DB	83
	DB	45
	DB	68
	DB	79
	DB	83
	DB	32
	DB	40
	DB	77
	DB	66
	DB	45
	DB	48
	DB	50
	DB	41
	DB	0
;??_C@_0P@A@BS?9DOS?5?$CIMB?902?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@
;??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@
??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	43
	DB	51
	DB	32
	DB	100
	DB	105
	DB	115
	DB	107
	DB	32
	DB	100
	DB	114
	DB	105
	DB	118
	DB	101
	DB	0
;??_C@_0BK@A@ZX?5Spectrum?5?$CL3?5disk?5drive?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@
;??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@
??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@	DB	74
	DB	76
	DB	79
	DB	32
	DB	40
	DB	79
	DB	108
	DB	105
	DB	103
	DB	101
	DB	114
	DB	41
	DB	32
	DB	100
	DB	105
	DB	115
	DB	107
	DB	32
	DB	105
	DB	110
	DB	116
	DB	101
	DB	114
	DB	102
	DB	97
	DB	99
	DB	101
	DB	0
;??_C@_0BM@A@JLO?5?$CIOliger?$CJ?5disk?5interface?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@FDD3000?$AA@
;??_C@_07A@FDD3000?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@FDD3000?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@FDD3000?$AA@
??_C@_07A@FDD3000?$AA@	DB	70
	DB	68
	DB	68
	DB	51
	DB	48
	DB	48
	DB	48
	DB	0
;??_C@_07A@FDD3000?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Zebra?5disk?5drive?$AA@
;??_C@_0BB@A@Zebra?5disk?5drive?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@Zebra?5disk?5drive?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Zebra?5disk?5drive?$AA@
??_C@_0BB@A@Zebra?5disk?5drive?$AA@	DB	90
	DB	101
	DB	98
	DB	114
	DB	97
	DB	32
	DB	100
	DB	105
	DB	115
	DB	107
	DB	32
	DB	100
	DB	114
	DB	105
	DB	118
	DB	101
	DB	0
;??_C@_0BB@A@Zebra?5disk?5drive?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Ramex?5Millenia?$AA@
;??_C@_0P@A@Ramex?5Millenia?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@Ramex?5Millenia?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Ramex?5Millenia?$AA@
??_C@_0P@A@Ramex?5Millenia?$AA@	DB	82
	DB	97
	DB	109
	DB	101
	DB	120
	DB	32
	DB	77
	DB	105
	DB	108
	DB	108
	DB	101
	DB	110
	DB	105
	DB	97
	DB	0
;??_C@_0P@A@Ramex?5Millenia?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Larken?$AA@
;??_C@_06A@Larken?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Larken?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Larken?$AA@
??_C@_06A@Larken?$AA@	DB	76
	DB	97
	DB	114
	DB	107
	DB	101
	DB	110
	DB	0
;??_C@_06A@Larken?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Sam?5Ram?$AA@
;??_C@_07A@Sam?5Ram?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@Sam?5Ram?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@Sam?5Ram?$AA@
??_C@_07A@Sam?5Ram?$AA@	DB	83
	DB	97
	DB	109
	DB	32
	DB	82
	DB	97
	DB	109
	DB	0
;??_C@_07A@Sam?5Ram?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Multiface?$AA@
;??_C@_09A@Multiface?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Multiface?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Multiface?$AA@
??_C@_09A@Multiface?$AA@	DB	77
	DB	117
	DB	108
	DB	116
	DB	105
	DB	102
	DB	97
	DB	99
	DB	101
	DB	0
;??_C@_09A@Multiface?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Multiface?5128k?$AA@
;??_C@_0P@A@Multiface?5128k?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@Multiface?5128k?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Multiface?5128k?$AA@
??_C@_0P@A@Multiface?5128k?$AA@	DB	77
	DB	117
	DB	108
	DB	116
	DB	105
	DB	102
	DB	97
	DB	99
	DB	101
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	0
;??_C@_0P@A@Multiface?5128k?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Multiface?5?$CL3?$AA@
;??_C@_0N@A@Multiface?5?$CL3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@Multiface?5?$CL3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@Multiface?5?$CL3?$AA@
??_C@_0N@A@Multiface?5?$CL3?$AA@	DB	77
	DB	117
	DB	108
	DB	116
	DB	105
	DB	102
	DB	97
	DB	99
	DB	101
	DB	32
	DB	43
	DB	51
	DB	0
;??_C@_0N@A@Multiface?5?$CL3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@MultiPrint?$AA@
;??_C@_0L@A@MultiPrint?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@MultiPrint?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@MultiPrint?$AA@
??_C@_0L@A@MultiPrint?$AA@	DB	77
	DB	117
	DB	108
	DB	116
	DB	105
	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	0
;??_C@_0L@A@MultiPrint?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@
;??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@
??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@	DB	77
	DB	66
	DB	45
	DB	48
	DB	50
	DB	32
	DB	82
	DB	79
	DB	77
	DB	47
	DB	82
	DB	65
	DB	77
	DB	32
	DB	101
	DB	120
	DB	112
	DB	97
	DB	110
	DB	115
	DB	105
	DB	111
	DB	110
	DB	0
;??_C@_0BI@A@MB?902?5ROM?1RAM?5expansion?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@
;??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@
??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@	DB	67
	DB	108
	DB	97
	DB	115
	DB	115
	DB	105
	DB	99
	DB	32
	DB	65
	DB	89
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	40
	DB	99
	DB	111
	DB	109
	DB	112
	DB	97
	DB	116
	DB	105
	DB	98
	DB	108
	DB	101
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	32
	DB	90
	DB	88
	DB	115
	DB	41
	DB	0
;??_C@_0CP@A@Classic?5AY?5hardware?5?$CIcompatible?5with?5128k?5ZXs?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@
;??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@
??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@	DB	70
	DB	117
	DB	108
	DB	108
	DB	101
	DB	114
	DB	32
	DB	66
	DB	111
	DB	120
	DB	32
	DB	65
	DB	89
	DB	32
	DB	115
	DB	111
	DB	117
	DB	110
	DB	100
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	0
;??_C@_0BN@A@Fuller?5Box?5AY?5sound?5hardware?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Currah?5microSpeech?$AA@
;??_C@_0BD@A@Currah?5microSpeech?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BD@A@Currah?5microSpeech?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BD@A@Currah?5microSpeech?$AA@
??_C@_0BD@A@Currah?5microSpeech?$AA@	DB	67
	DB	117
	DB	114
	DB	114
	DB	97
	DB	104
	DB	32
	DB	109
	DB	105
	DB	99
	DB	114
	DB	111
	DB	83
	DB	112
	DB	101
	DB	101
	DB	99
	DB	104
	DB	0
;??_C@_0BD@A@Currah?5microSpeech?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@SpecDrum?$AA@
;??_C@_08A@SpecDrum?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@SpecDrum?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@SpecDrum?$AA@
??_C@_08A@SpecDrum?$AA@	DB	83
	DB	112
	DB	101
	DB	99
	DB	68
	DB	114
	DB	117
	DB	109
	DB	0
;??_C@_08A@SpecDrum?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@
;??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@
??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@	DB	65
	DB	89
	DB	32
	DB	65
	DB	67
	DB	66
	DB	32
	DB	115
	DB	116
	DB	101
	DB	114
	DB	101
	DB	111
	DB	32
	DB	40
	DB	65
	DB	43
	DB	67
	DB	61
	DB	108
	DB	101
	DB	102
	DB	116
	DB	44
	DB	32
	DB	66
	DB	43
	DB	67
	DB	61
	DB	114
	DB	105
	DB	103
	DB	104
	DB	116
	DB	41
	DB	59
	DB	32
	DB	77
	DB	101
	DB	108
	DB	111
	DB	100
	DB	105
	DB	107
	DB	0
;??_C@_0CN@A@AY?5ACB?5stereo?5?$CIA?$CLC?$DNleft?0?5B?$CLC?$DNright?$CJ?$DL?5Melodik?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@
;??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@
??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@	DB	65
	DB	89
	DB	32
	DB	65
	DB	66
	DB	67
	DB	32
	DB	115
	DB	116
	DB	101
	DB	114
	DB	101
	DB	111
	DB	32
	DB	40
	DB	65
	DB	43
	DB	66
	DB	61
	DB	108
	DB	101
	DB	102
	DB	116
	DB	44
	DB	32
	DB	66
	DB	43
	DB	67
	DB	61
	DB	114
	DB	105
	DB	103
	DB	104
	DB	116
	DB	41
	DB	0
;??_C@_0CE@A@AY?5ABC?5stereo?5?$CIA?$CLB?$DNleft?0?5B?$CLC?$DNright?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Kempston?$AA@
;??_C@_08A@Kempston?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@Kempston?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@Kempston?$AA@
??_C@_08A@Kempston?$AA@	DB	75
	DB	101
	DB	109
	DB	112
	DB	115
	DB	116
	DB	111
	DB	110
	DB	0
;??_C@_08A@Kempston?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@
;??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@
??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@	DB	67
	DB	117
	DB	114
	DB	115
	DB	111
	DB	114
	DB	44
	DB	32
	DB	80
	DB	114
	DB	111
	DB	116
	DB	101
	DB	107
	DB	44
	DB	32
	DB	65
	DB	71
	DB	70
	DB	0
;??_C@_0BE@A@Cursor?0?5Protek?0?5AGF?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@
;??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@
??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@	DB	83
	DB	105
	DB	110
	DB	99
	DB	108
	DB	97
	DB	105
	DB	114
	DB	32
	DB	50
	DB	32
	DB	76
	DB	101
	DB	102
	DB	116
	DB	32
	DB	32
	DB	40
	DB	49
	DB	50
	DB	51
	DB	52
	DB	53
	DB	41
	DB	0
;??_C@_0BJ@A@Sinclair?52?5Left?5?5?$CI12345?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@
;??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@
??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@	DB	83
	DB	105
	DB	110
	DB	99
	DB	108
	DB	97
	DB	105
	DB	114
	DB	32
	DB	49
	DB	32
	DB	82
	DB	105
	DB	103
	DB	104
	DB	116
	DB	32
	DB	40
	DB	54
	DB	55
	DB	56
	DB	57
	DB	48
	DB	41
	DB	0
;??_C@_0BJ@A@Sinclair?51?5Right?5?$CI67890?$CJ?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Fuller?$AA@
;??_C@_06A@Fuller?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Fuller?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Fuller?$AA@
??_C@_06A@Fuller?$AA@	DB	70
	DB	117
	DB	108
	DB	108
	DB	101
	DB	114
	DB	0
;??_C@_06A@Fuller?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@AMX?5mouse?$AA@
;??_C@_09A@AMX?5mouse?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@AMX?5mouse?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@AMX?5mouse?$AA@
??_C@_09A@AMX?5mouse?$AA@	DB	65
	DB	77
	DB	88
	DB	32
	DB	109
	DB	111
	DB	117
	DB	115
	DB	101
	DB	0
;??_C@_09A@AMX?5mouse?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Kempston?5mouse?$AA@
;??_C@_0P@A@Kempston?5mouse?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@Kempston?5mouse?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@Kempston?5mouse?$AA@
??_C@_0P@A@Kempston?5mouse?$AA@	DB	75
	DB	101
	DB	109
	DB	112
	DB	115
	DB	116
	DB	111
	DB	110
	DB	32
	DB	109
	DB	111
	DB	117
	DB	115
	DB	101
	DB	0
;??_C@_0P@A@Kempston?5mouse?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Trickstick?$AA@
;??_C@_0L@A@Trickstick?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Trickstick?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Trickstick?$AA@
??_C@_0L@A@Trickstick?$AA@	DB	84
	DB	114
	DB	105
	DB	99
	DB	107
	DB	115
	DB	116
	DB	105
	DB	99
	DB	107
	DB	0
;??_C@_0L@A@Trickstick?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@ZX?5Light?5Gun?$AA@
;??_C@_0N@A@ZX?5Light?5Gun?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@ZX?5Light?5Gun?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@ZX?5Light?5Gun?$AA@
??_C@_0N@A@ZX?5Light?5Gun?$AA@	DB	90
	DB	88
	DB	32
	DB	76
	DB	105
	DB	103
	DB	104
	DB	116
	DB	32
	DB	71
	DB	117
	DB	110
	DB	0
;??_C@_0N@A@ZX?5Light?5Gun?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@
;??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@
??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@	DB	90
	DB	101
	DB	98
	DB	114
	DB	97
	DB	32
	DB	71
	DB	114
	DB	97
	DB	112
	DB	104
	DB	105
	DB	99
	DB	115
	DB	32
	DB	84
	DB	97
	DB	98
	DB	108
	DB	101
	DB	116
	DB	0
;??_C@_0BG@A@Zebra?5Graphics?5Tablet?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@ZX?5Interface?51?$AA@
;??_C@_0P@A@ZX?5Interface?51?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@ZX?5Interface?51?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@ZX?5Interface?51?$AA@
??_C@_0P@A@ZX?5Interface?51?$AA@	DB	90
	DB	88
	DB	32
	DB	73
	DB	110
	DB	116
	DB	101
	DB	114
	DB	102
	DB	97
	DB	99
	DB	101
	DB	32
	DB	49
	DB	0
;??_C@_0P@A@ZX?5Interface?51?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@
;??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@
??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	0
;??_C@_0BB@A@ZX?5Spectrum?5128k?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Kempston?5S?$AA@
;??_C@_0L@A@Kempston?5S?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Kempston?5S?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Kempston?5S?$AA@
??_C@_0L@A@Kempston?5S?$AA@	DB	75
	DB	101
	DB	109
	DB	112
	DB	115
	DB	116
	DB	111
	DB	110
	DB	32
	DB	83
	DB	0
;??_C@_0L@A@Kempston?5S?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Kempston?5E?$AA@
;??_C@_0L@A@Kempston?5E?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@Kempston?5E?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@Kempston?5E?$AA@
??_C@_0L@A@Kempston?5E?$AA@	DB	75
	DB	101
	DB	109
	DB	112
	DB	115
	DB	116
	DB	111
	DB	110
	DB	32
	DB	69
	DB	0
;??_C@_0L@A@Kempston?5E?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@
;??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@
??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	43
	DB	51
	DB	0
;??_C@_0P@A@ZX?5Spectrum?5?$CL3?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Tasman?$AA@
;??_C@_06A@Tasman?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@Tasman?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@Tasman?$AA@
??_C@_06A@Tasman?$AA@	DB	84
	DB	97
	DB	115
	DB	109
	DB	97
	DB	110
	DB	0
;??_C@_06A@Tasman?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@DK?8Tronics?$AA@
;??_C@_0L@A@DK?8Tronics?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@DK?8Tronics?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@DK?8Tronics?$AA@
??_C@_0L@A@DK?8Tronics?$AA@	DB	68
	DB	75
	DB	39
	DB	84
	DB	114
	DB	111
	DB	110
	DB	105
	DB	99
	DB	115
	DB	0
;??_C@_0L@A@DK?8Tronics?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Hilderbay?$AA@
;??_C@_09A@Hilderbay?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Hilderbay?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Hilderbay?$AA@
??_C@_09A@Hilderbay?$AA@	DB	72
	DB	105
	DB	108
	DB	100
	DB	101
	DB	114
	DB	98
	DB	97
	DB	121
	DB	0
;??_C@_09A@Hilderbay?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@INES?5Printerface?$AA@
;??_C@_0BB@A@INES?5Printerface?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@INES?5Printerface?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@INES?5Printerface?$AA@
??_C@_0BB@A@INES?5Printerface?$AA@	DB	73
	DB	78
	DB	69
	DB	83
	DB	32
	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	101
	DB	114
	DB	102
	DB	97
	DB	99
	DB	101
	DB	0
;??_C@_0BB@A@INES?5Printerface?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@
;??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@
??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@	DB	90
	DB	88
	DB	32
	DB	76
	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	32
	DB	73
	DB	110
	DB	116
	DB	101
	DB	114
	DB	102
	DB	97
	DB	99
	DB	101
	DB	32
	DB	51
	DB	0
;??_C@_0BG@A@ZX?5LPrint?5Interface?53?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@
;??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@
??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@	DB	83
	DB	116
	DB	97
	DB	110
	DB	100
	DB	97
	DB	114
	DB	100
	DB	32
	DB	56
	DB	50
	DB	53
	DB	53
	DB	32
	DB	99
	DB	104
	DB	105
	DB	112
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	112
	DB	111
	DB	114
	DB	116
	DB	115
	DB	32
	DB	51
	DB	49
	DB	44
	DB	54
	DB	51
	DB	44
	DB	57
	DB	53
	DB	0
;??_C@_0CH@A@Standard?58255?5chip?5with?5ports?531?063?095?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@
;??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@
??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@	DB	90
	DB	88
	DB	32
	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	101
	DB	114
	DB	44
	DB	32
	DB	65
	DB	108
	DB	112
	DB	104
	DB	97
	DB	99
	DB	111
	DB	109
	DB	32
	DB	51
	DB	50
	DB	32
	DB	38
	DB	32
	DB	99
	DB	111
	DB	109
	DB	112
	DB	97
	DB	116
	DB	105
	DB	98
	DB	108
	DB	101
	DB	115
	DB	0
;??_C@_0CG@A@ZX?5Printer?0?5Alphacom?532?5?$CG?5compatibles?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Generic?5Printer?$AA@
;??_C@_0BA@A@Generic?5Printer?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@Generic?5Printer?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@Generic?5Printer?$AA@
??_C@_0BA@A@Generic?5Printer?$AA@	DB	71
	DB	101
	DB	110
	DB	101
	DB	114
	DB	105
	DB	99
	DB	32
	DB	80
	DB	114
	DB	105
	DB	110
	DB	116
	DB	101
	DB	114
	DB	0
;??_C@_0BA@A@Generic?5Printer?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@EPSON?5Compatible?$AA@
;??_C@_0BB@A@EPSON?5Compatible?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@EPSON?5Compatible?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@EPSON?5Compatible?$AA@
??_C@_0BB@A@EPSON?5Compatible?$AA@	DB	69
	DB	80
	DB	83
	DB	79
	DB	78
	DB	32
	DB	67
	DB	111
	DB	109
	DB	112
	DB	97
	DB	116
	DB	105
	DB	98
	DB	108
	DB	101
	DB	0
;??_C@_0BB@A@EPSON?5Compatible?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@VTX?55000?$AA@
;??_C@_08A@VTX?55000?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@VTX?55000?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@VTX?55000?$AA@
??_C@_08A@VTX?55000?$AA@	DB	86
	DB	84
	DB	88
	DB	32
	DB	53
	DB	48
	DB	48
	DB	48
	DB	0
;??_C@_08A@VTX?55000?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@
;??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@
??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@	DB	84
	DB	47
	DB	83
	DB	32
	DB	50
	DB	48
	DB	53
	DB	48
	DB	32
	DB	111
	DB	114
	DB	32
	DB	87
	DB	101
	DB	115
	DB	116
	DB	114
	DB	105
	DB	100
	DB	103
	DB	101
	DB	32
	DB	50
	DB	48
	DB	53
	DB	48
	DB	0
;??_C@_0BL@A@T?1S?52050?5or?5Westridge?52050?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@RD?5Digital?5Tracer?$AA@
;??_C@_0BC@A@RD?5Digital?5Tracer?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BC@A@RD?5Digital?5Tracer?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BC@A@RD?5Digital?5Tracer?$AA@
??_C@_0BC@A@RD?5Digital?5Tracer?$AA@	DB	82
	DB	68
	DB	32
	DB	68
	DB	105
	DB	103
	DB	105
	DB	116
	DB	97
	DB	108
	DB	32
	DB	84
	DB	114
	DB	97
	DB	99
	DB	101
	DB	114
	DB	0
;??_C@_0BC@A@RD?5Digital?5Tracer?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@
;??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@
??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@	DB	68
	DB	75
	DB	39
	DB	84
	DB	114
	DB	111
	DB	110
	DB	105
	DB	99
	DB	115
	DB	32
	DB	76
	DB	105
	DB	103
	DB	104
	DB	116
	DB	32
	DB	80
	DB	101
	DB	110
	DB	0
;??_C@_0BF@A@DK?8Tronics?5Light?5Pen?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@
;??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@
??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@	DB	66
	DB	114
	DB	105
	DB	116
	DB	105
	DB	115
	DB	104
	DB	32
	DB	77
	DB	105
	DB	99
	DB	114
	DB	111
	DB	71
	DB	114
	DB	97
	DB	112
	DB	104
	DB	32
	DB	80
	DB	97
	DB	100
	DB	0
;??_C@_0BH@A@British?5MicroGraph?5Pad?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@
;??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@
??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@	DB	75
	DB	101
	DB	121
	DB	112
	DB	97
	DB	100
	DB	32
	DB	102
	DB	111
	DB	114
	DB	32
	DB	90
	DB	88
	DB	32
	DB	83
	DB	112
	DB	101
	DB	99
	DB	116
	DB	114
	DB	117
	DB	109
	DB	32
	DB	49
	DB	50
	DB	56
	DB	107
	DB	0
;??_C@_0BM@A@Keypad?5for?5ZX?5Spectrum?5128k?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@
;??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@
??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@	DB	72
	DB	97
	DB	114
	DB	108
	DB	101
	DB	121
	DB	32
	DB	83
	DB	121
	DB	115
	DB	116
	DB	101
	DB	109
	DB	115
	DB	32
	DB	65
	DB	68
	DB	67
	DB	32
	DB	56
	DB	46
	DB	50
	DB	0
;??_C@_0BH@A@Harley?5Systems?5ADC?58?42?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Blackboard?5Electronics?$AA@
;??_C@_0BH@A@Blackboard?5Electronics?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BH@A@Blackboard?5Electronics?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BH@A@Blackboard?5Electronics?$AA@
??_C@_0BH@A@Blackboard?5Electronics?$AA@	DB	66
	DB	108
	DB	97
	DB	99
	DB	107
	DB	98
	DB	111
	DB	97
	DB	114
	DB	100
	DB	32
	DB	69
	DB	108
	DB	101
	DB	99
	DB	116
	DB	114
	DB	111
	DB	110
	DB	105
	DB	99
	DB	115
	DB	0
;??_C@_0BH@A@Blackboard?5Electronics?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Orme?5Electronics?$AA@
;??_C@_0BB@A@Orme?5Electronics?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BB@A@Orme?5Electronics?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BB@A@Orme?5Electronics?$AA@
??_C@_0BB@A@Orme?5Electronics?$AA@	DB	79
	DB	114
	DB	109
	DB	101
	DB	32
	DB	69
	DB	108
	DB	101
	DB	99
	DB	116
	DB	114
	DB	111
	DB	110
	DB	105
	DB	99
	DB	115
	DB	0
;??_C@_0BB@A@Orme?5Electronics?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
;??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	DB	84
	DB	104
	DB	101
	DB	32
	DB	116
	DB	97
	DB	112
	DB	101
	DB	32
	DB	82
	DB	85
	DB	78
	DB	83
	DB	32
	DB	111
	DB	110
	DB	32
	DB	116
	DB	104
	DB	105
	DB	115
	DB	32
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	32
	DB	111
	DB	114
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	116
	DB	104
	DB	105
	DB	115
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	44
	DB	32
	DB	98
	DB	117
	DB	116
	DB	32
	DB	109
	DB	97
	DB	121
	DB	32
	DB	111
	DB	114
	DB	32
	DB	109
	DB	97
	DB	121
	DB	32
	DB	110
	DB	111
	DB	116
	DB	32
	DB	117
	DB	115
	DB	101
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	111
	DB	114
	DB	32
	DB	115
	DB	112
	DB	101
	DB	99
	DB	105
	DB	97
	DB	108
	DB	32
	DB	102
	DB	101
	DB	97
	DB	116
	DB	117
	DB	114
	DB	101
	DB	115
	DB	32
	DB	111
	DB	102
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	46
	DB	0
;??_C@_0HN@A@The?5tape?5RUNS?5on?5this?5machine?5or?5with?5this?5hardware?0?5but?5may?5or?5may?5not?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@
;??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@
??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@	DB	84
	DB	104
	DB	101
	DB	32
	DB	116
	DB	97
	DB	112
	DB	101
	DB	32
	DB	85
	DB	83
	DB	69
	DB	83
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	111
	DB	114
	DB	32
	DB	115
	DB	112
	DB	101
	DB	99
	DB	105
	DB	97
	DB	108
	DB	32
	DB	102
	DB	101
	DB	97
	DB	116
	DB	117
	DB	114
	DB	101
	DB	115
	DB	32
	DB	111
	DB	102
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	44
	DB	32
	DB	115
	DB	117
	DB	99
	DB	104
	DB	32
	DB	97
	DB	115
	DB	32
	DB	101
	DB	120
	DB	116
	DB	114
	DB	97
	DB	32
	DB	109
	DB	101
	DB	109
	DB	111
	DB	114
	DB	121
	DB	32
	DB	111
	DB	114
	DB	32
	DB	97
	DB	32
	DB	115
	DB	111
	DB	117
	DB	110
	DB	100
	DB	32
	DB	99
	DB	104
	DB	105
	DB	112
	DB	46
	DB	0
;??_C@_0GF@A@The?5tape?5USES?5the?5hardware?5or?5special?5features?5of?5the?5machine?0?5such?5as?5extra?5memory?5or?5a?5sound?5chip?4?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
;??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@
??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	DB	84
	DB	104
	DB	101
	DB	32
	DB	116
	DB	97
	DB	112
	DB	101
	DB	32
	DB	82
	DB	85
	DB	78
	DB	83
	DB	32
	DB	98
	DB	117
	DB	116
	DB	32
	DB	105
	DB	116
	DB	32
	DB	68
	DB	79
	DB	69
	DB	83
	DB	78
	DB	39
	DB	84
	DB	32
	DB	117
	DB	115
	DB	101
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	32
	DB	111
	DB	114
	DB	32
	DB	115
	DB	112
	DB	101
	DB	99
	DB	105
	DB	97
	DB	108
	DB	32
	DB	102
	DB	101
	DB	97
	DB	116
	DB	117
	DB	114
	DB	101
	DB	115
	DB	32
	DB	111
	DB	102
	DB	32
	DB	116
	DB	104
	DB	101
	DB	32
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	46
	DB	0
;??_C@_0FC@A@The?5tape?5RUNS?5but?5it?5DOESN?8T?5use?5the?5hardware?5or?5special?5features?5of?5the?5machine?4?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@
;??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@
??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@	DB	84
	DB	104
	DB	101
	DB	32
	DB	116
	DB	97
	DB	112
	DB	101
	DB	32
	DB	68
	DB	79
	DB	69
	DB	83
	DB	78
	DB	39
	DB	84
	DB	32
	DB	82
	DB	85
	DB	78
	DB	32
	DB	111
	DB	110
	DB	32
	DB	116
	DB	104
	DB	105
	DB	115
	DB	32
	DB	109
	DB	97
	DB	99
	DB	104
	DB	105
	DB	110
	DB	101
	DB	32
	DB	111
	DB	114
	DB	32
	DB	119
	DB	105
	DB	116
	DB	104
	DB	32
	DB	116
	DB	104
	DB	105
	DB	115
	DB	32
	DB	104
	DB	97
	DB	114
	DB	100
	DB	119
	DB	97
	DB	114
	DB	101
	DB	46
	DB	0
;??_C@_0DM@A@The?5tape?5DOESN?8T?5RUN?5on?5this?5machine?5or?5with?5this?5hardware?4?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@
;??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@
??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@	DB	9
	DB	37
	DB	115
	DB	32
	DB	37
	DB	115
	DB	32
	DB	37
	DB	115
	DB	10
	DB	0
;??_C@_0L@A@?7?$CFs?5?$CFs?5?$CFs?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@
;??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@
??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	69
	DB	109
	DB	117
	DB	108
	DB	97
	DB	116
	DB	105
	DB	111
	DB	110
	DB	32
	DB	73
	DB	110
	DB	102
	DB	111
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BP@A@?$CF3d?5?$CF02X?5Emulation?5Info?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@
??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	67
	DB	117
	DB	115
	DB	116
	DB	111
	DB	109
	DB	32
	DB	73
	DB	110
	DB	102
	DB	111
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BM@A@?$CF3d?5?$CF02X?5Custom?5Info?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@
??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	83
	DB	110
	DB	97
	DB	112
	DB	115
	DB	104
	DB	111
	DB	116
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BJ@A@?$CF3d?5?$CF02X?5Snapshot?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@
;??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@
??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	84
	DB	90
	DB	88
	DB	32
	DB	72
	DB	101
	DB	97
	DB	100
	DB	101
	DB	114
	DB	10
	DB	0
;??_C@_0BF@A@?$CF3d?5?$CF02X?5TZX?5Header?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CF?47s?6?$AA@
;??_C@_06A@?7?$CF?47s?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_06A@?7?$CF?47s?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_06A@?7?$CF?47s?6?$AA@
??_C@_06A@?7?$CF?47s?6?$AA@	DB	9
	DB	37
	DB	46
	DB	55
	DB	115
	DB	10
	DB	0
;??_C@_06A@?7?$CF?47s?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@
;??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@
??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@	DB	9
	DB	86
	DB	101
	DB	114
	DB	115
	DB	105
	DB	111
	DB	110
	DB	32
	DB	37
	DB	100
	DB	46
	DB	37
	DB	100
	DB	10
	DB	0
;??_C@_0BA@A@?7Version?5?$CFd?4?$CFd?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@
??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@	DB	37
	DB	51
	DB	100
	DB	32
	DB	37
	DB	48
	DB	50
	DB	88
	DB	32
	DB	85
	DB	110
	DB	107
	DB	110
	DB	111
	DB	119
	DB	110
	DB	32
	DB	66
	DB	108
	DB	111
	DB	99
	DB	107
	DB	10
	DB	0
;??_C@_0BI@A@?$CF3d?5?$CF02X?5Unknown?5Block?6?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Tape?5Info?$AA@
;??_C@_09A@Tape?5Info?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@Tape?5Info?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@Tape?5Info?$AA@
??_C@_09A@Tape?5Info?$AA@	DB	84
	DB	97
	DB	112
	DB	101
	DB	32
	DB	73
	DB	110
	DB	102
	DB	111
	DB	0
;??_C@_09A@Tape?5Info?$AA@	ENDS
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
;	COMDAT ??_C@_0M@A@?4?2tapes?4cpp?$AA@
;??_C@_0M@A@?4?2tapes?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?4?2tapes?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?4?2tapes?4cpp?$AA@
??_C@_0M@A@?4?2tapes?4cpp?$AA@	DB	46
	DB	92
	DB	116
	DB	97
	DB	112
	DB	101
	DB	115
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0M@A@?4?2tapes?4cpp?$AA@	ENDS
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
;	COMDAT ??_C@_08A@rel_jump?$AA@
;??_C@_08A@rel_jump?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@rel_jump?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@rel_jump?$AA@
??_C@_08A@rel_jump?$AA@	DB	114
	DB	101
	DB	108
	DB	95
	DB	106
	DB	117
	DB	109
	DB	112
	DB	0
;??_C@_08A@rel_jump?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@tzx_loop_count?$AA@
;??_C@_0P@A@tzx_loop_count?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0P@A@tzx_loop_count?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0P@A@tzx_loop_count?$AA@
??_C@_0P@A@tzx_loop_count?$AA@	DB	116
	DB	122
	DB	120
	DB	95
	DB	108
	DB	111
	DB	111
	DB	112
	DB	95
	DB	99
	DB	111
	DB	117
	DB	110
	DB	116
	DB	0
;??_C@_0P@A@tzx_loop_count?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__MessageBoxA@16:BYTE
EXTRN	?machine@@3PAVMACHINE@@A:BYTE
EXTRN	?dis_window@@3PAUHWND__@@A:BYTE
_DATA	ENDS
EXTRN	?machine_play_tape@MACHINE@@QAEX_N@Z:PROC
EXTRN	__assert:PROC
EXTRN	_sprintf:PROC
EXTRN	_ftell:PROC
EXTRN	_fseek:PROC
EXTRN	_fread:PROC
EXTRN	_fopen:PROC
EXTRN	_fclose:PROC
EXTRN	_malloc:PROC
EXTRN	_free:PROC
EXTRN	_calloc:PROC
EXTRN	??2@YAPAXI@Z:PROC
EXTRN	__intel_fast_memcpy:PROC
EXTRN	__chkstk:PROC
	END
