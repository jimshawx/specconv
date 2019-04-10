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
;	COMDAT ??0ZXSCREEN@@QAE@XZ
; -- Begin  ??0ZXSCREEN@@QAE@XZ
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
	PUBLIC ??0ZXSCREEN@@QAE@XZ

??0ZXSCREEN@@QAE@XZ	PROC NEAR
; parameter 1(this): ecx
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        push      ebp                                           ;47.1
        mov       ebp, ecx                                      ;47.1
$LN2:

;;; 	screen_width  = SCANLINE_WIDTH;

        mov       DWORD PTR [ebp+316], 296                      ;48.2
$LN3:

;;; 	screen_height = 192+2*BORDER_WIDTH;

        mov       DWORD PTR [ebp+320], 232                      ;49.2
$LN4:

;;; 	
;;; 	output_screen = new unsigned int[SCANLINE_WIDTH * SCREEN_HEIGHT];

        push      369408                                        ;51.66
        call      ??2@YAPAXI@Z                                  ;51.66
                                ; LOE eax ebx ebp esi edi
$B1$8:                          ; Preds $B1$1
        pop       ecx                                           ;51.66
                                ; LOE eax ebx ebp esi edi
$B1$2:                          ; Preds $B1$8
$LN5:
        mov       DWORD PTR [ebp], eax                          ;51.2
$LN6:

;;; 	assert(output_screen);

        test      eax, eax                                      ;52.2
        je        $B1$5         ; Prob 4%                       ;52.2
                                ; LOE ebx ebp esi edi
$B1$3:                          ; Preds $B1$9 $B1$2
$LN7:

;;; 	dirty_whole_screen();

        mov       ecx, ebp                                      ;53.2
        call      ?dirty_whole_screen@ZXSCREEN@@QAEXXZ          ;53.2
                                ; LOE ebx ebp esi edi
$B1$4:                          ; Preds $B1$3
$LN8:
        mov       eax, ebp                                      ;47.1

;;; }

$LN9:
        pop       ebp                                           ;54.1
        ret                                                     ;54.1
                                ; LOE
$B1$5:                          ; Preds $B1$2                   ; Infreq
$LN10:
        push      52                                            ;52.2
        push      OFFSET FLAT: ??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@ ;52.2
        push      OFFSET FLAT: ??_C@_0O@A@output_screen?$AA@    ;52.2
        call      __assert                                      ;52.2
                                ; LOE ebx ebp esi edi
$B1$9:                          ; Preds $B1$5                   ; Infreq
        add       esp, 12                                       ;52.2
        jmp       $B1$3         ; Prob 100%                     ;52.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
??0ZXSCREEN@@QAE@XZ ENDP
.LN??0ZXSCREEN@@QAE@XZ:
;??0ZXSCREEN@@QAE@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??0ZXSCREEN@@QAE@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dirty_whole_screen@ZXSCREEN@@QAEXXZ
; -- Begin  ?dirty_whole_screen@ZXSCREEN@@QAEXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?dirty_whole_screen@ZXSCREEN@@QAEXXZ

?dirty_whole_screen@ZXSCREEN@@QAEXXZ	PROC NEAR
; parameter 1(this): ecx
$B2$1:                          ; Preds $B2$0

;;; {

$LN11:
$LN12:

;;; 	memset(clean, 0, sizeof clean);

        push      312                                           ;130.2
$LN13:
        add       ecx, 4                                        ;130.9
$LN14:
        push      0                                             ;130.2
        push      ecx                                           ;130.2
        call      __intel_fast_memset                           ;130.2
                                ; LOE ebx ebp esi edi
$B2$5:                          ; Preds $B2$1
        add       esp, 12                                       ;130.2
                                ; LOE ebx ebp esi edi
$B2$2:                          ; Preds $B2$5

;;; }

$LN15:
        ret                                                     ;131.1
        ALIGN     4
                                ; LOE
; mark_end;
?dirty_whole_screen@ZXSCREEN@@QAEXXZ ENDP
.LN?dirty_whole_screen@ZXSCREEN@@QAEXXZ:
;?dirty_whole_screen@ZXSCREEN@@QAEXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dirty_whole_screen@ZXSCREEN@@QAEXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ??1ZXSCREEN@@QAE@XZ
; -- Begin  ??1ZXSCREEN@@QAE@XZ
; mark_begin;
       ALIGN     4
	PUBLIC ??1ZXSCREEN@@QAE@XZ

??1ZXSCREEN@@QAE@XZ	PROC NEAR
; parameter 1(this): ecx
$B3$1:                          ; Preds $B3$0

;;; {

$LN16:
$LN17:

;;; 	delete[] output_screen;

        push      DWORD PTR [ecx]                               ;61.11
        call      ??3@YAXPAX@Z                                  ;61.11
                                ; LOE ebx ebp esi edi
$B3$5:                          ; Preds $B3$1
        pop       ecx                                           ;61.11
                                ; LOE ebx ebp esi edi
$B3$2:                          ; Preds $B3$5

;;; }

$LN18:
        ret                                                     ;62.1
        ALIGN     4
                                ; LOE
; mark_end;
??1ZXSCREEN@@QAE@XZ ENDP
.LN??1ZXSCREEN@@QAE@XZ:
;??1ZXSCREEN@@QAE@XZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ??1ZXSCREEN@@QAE@XZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z
; -- Begin  ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z

?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(first_line): 24 + esp
; parameter 3(lines): 28 + esp
; parameter 4(screen): 32 + esp
; parameter 5(flash): 36 + esp
; parameter 6(borders): 40 + esp
$B4$1:                          ; Preds $B4$0

;;; {

$LN19:
        sub       esp, 20                                       ;258.1
$LN20:
        mov       edx, DWORD PTR [esp+28]                       ;257.16
$LN21:

;;; 	unsigned int y;
;;; 
;;; 	for (y = 0; y < lines; y++)

        test      edx, edx                                      ;261.2
        jbe       $B4$6         ; Prob 2%                       ;261.2
                                ; LOE edx ecx ebx ebp esi edi
$B4$2:                          ; Preds $B4$1
        mov       DWORD PTR [esp+16], ecx                       ;
        mov       DWORD PTR [esp+12], ebx                       ;
        mov       DWORD PTR [esp+8], esi                        ;
        movzx     esi, BYTE PTR [esp+36]                        ;
        mov       DWORD PTR [esp+4], edi                        ;
        mov       edi, DWORD PTR [esp+24]                       ;
        mov       DWORD PTR [esp], ebp                          ;
        mov       ebp, DWORD PTR [esp+40]                       ;
        xor       eax, eax                                      ;
        mov       ebx, eax                                      ;
        
                                ; LOE edx ebx ebp esi edi
$B4$3:                          ; Preds $B4$4 $B4$2
$LN22:

;;; 		convert_scanline(first_line, y, screen, flash, borders[y]);

        movzx     edx, BYTE PTR [ebx+ebp]                       ;262.50
        push      edx                                           ;262.50
        push      esi                                           ;262.50
        push      DWORD PTR [esp+40]                            ;262.50
        push      ebx                                           ;262.50
        push      edi                                           ;262.50
$LN23:
        mov       ecx, DWORD PTR [esp+36]                       ;262.3
        call      ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z     ;262.3
                                ; LOE ebx ebp esi edi
$B4$4:                          ; Preds $B4$3
$LN24:
        mov       edx, DWORD PTR [esp+28]                       ;261.2
$LN25:
        add       ebx, 1                                        ;261.25
$LN26:
        cmp       ebx, edx                                      ;261.2
        jb        $B4$3         ; Prob 90%                      ;261.2
                                ; LOE ebx ebp esi edi
$B4$5:                          ; Preds $B4$4
        mov       ecx, DWORD PTR [esp+16]                       ;
        mov       ebx, DWORD PTR [esp+12]                       ;
        mov       esi, DWORD PTR [esp+8]                        ;
        mov       edi, DWORD PTR [esp+4]                        ;
        mov       ebp, DWORD PTR [esp]                          ;
                                ; LOE ecx ebx ebp esi edi
$B4$6:                          ; Preds $B4$5 $B4$1
$LN27:
        mov       eax, DWORD PTR [esp+24]                       ;258.1
        push      eax                                           ;258.1
$LN28:

;;; 
;;; 	repaint_screen(first_line);

        call      ?repaint_screen@ZXSCREEN@@QAEXI@Z             ;264.2
                                ; LOE ebx ebp esi edi
$B4$7:                          ; Preds $B4$6

;;; }

$LN29:
        add       esp, 20                                       ;265.1
        ret       20                                            ;265.1
        ALIGN     4
                                ; LOE
; mark_end;
?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z ENDP
.LN?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z:
;?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?convert_screen@ZXSCREEN@@QAEXIIPAEE0@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z
; -- Begin  ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z

?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(first_line): 44 + esp
; parameter 3(line): 48 + esp
; parameter 4(screen): 52 + esp
; parameter 5(flash): 56 + esp
; parameter 6(border): 60 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN30:
        push      edi                                           ;137.1
        push      esi                                           ;137.1
        push      ebp                                           ;137.1
        sub       esp, 28                                       ;137.1
        mov       eax, ecx                                      ;137.1
$LN31:
        mov       edx, DWORD PTR [esp+44]                       ;136.16
        mov       ebp, DWORD PTR [esp+48]                       ;136.16
$LN32:

;;; 	unsigned int *dst;
;;; 	unsigned char *src, *csrc;
;;; 	unsigned int s,y1,y0;
;;; 	unsigned int x;
;;; 	unsigned int *dsrc, *dcsrc;
;;; 	
;;; 	if (clean[line])

        movsx     esi, BYTE PTR [ebp+eax+4]                     ;144.6
$LN33:
        test      esi, esi                                      ;144.2
$LN34:
        movzx     ecx, BYTE PTR [esp+56]                        ;136.16
$LN35:
        je        $B5$7         ; Prob 50%                      ;144.2
                                ; LOE eax edx ecx ebx ebp
$B5$2:                          ; Preds $B5$1
$LN36:

;;; 	{
;;; 		if (line < first_line || line >= first_line+192)

        cmp       ebp, edx                                      ;146.3
        jb        $B5$4         ; Prob 50%                      ;146.3
                                ; LOE eax edx ebx ebp
$B5$3:                          ; Preds $B5$2
$LN37:
        lea       edx, DWORD PTR [edx+192]                      ;146.47
$LN38:
        cmp       ebp, edx                                      ;146.3
        jb        $B5$5         ; Prob 50%                      ;146.3
                                ; LOE eax ebx ebp
$B5$4:                          ; Preds $B5$3 $B5$2
$LN39:
        movzx     edx, BYTE PTR [esp+60]                        ;137.1
        push      edx                                           ;137.1
        push      ebp                                           ;137.1
$LN40:

;;; 			wide_border(line, border);

        mov       ecx, eax                                      ;147.4
        call      ?wide_border@ZXSCREEN@@AAEXIE@Z               ;147.4
        jmp       $B5$6         ; Prob 100%                     ;147.4
                                ; LOE ebx
$B5$5:                          ; Preds $B5$3
$LN41:
        movzx     edx, BYTE PTR [esp+60]                        ;137.1
        push      edx                                           ;137.1
        push      ebp                                           ;137.1
$LN42:

;;; 		else
;;; 			narrow_borders(line, border);

        mov       ecx, eax                                      ;149.4
        call      ?narrow_borders@ZXSCREEN@@AAEXIE@Z            ;149.4
                                ; LOE ebx
$B5$6:                          ; Preds $B5$5 $B5$4

;;; 		return;

$LN43:
        add       esp, 28                                       ;150.3
        pop       ebp                                           ;150.3
        pop       esi                                           ;150.3
        pop       edi                                           ;150.3
        ret       20                                            ;150.3
                                ; LOE
$B5$7:                          ; Preds $B5$1
$LN44:

;;; 	}
;;; 
;;; 	if (line < first_line || line >= first_line+192)

        cmp       ebp, edx                                      ;153.2
        jae       $B5$10        ; Prob 50%                      ;153.2
                                ; LOE eax edx ecx ebx ebp
$B5$8:                          ; Preds $B5$10 $B5$7
$LN45:
        movzx     edx, BYTE PTR [esp+60]                        ;137.1
        push      edx                                           ;137.1
        push      ebp                                           ;137.1
$LN46:

;;; 	{
;;; 		wide_border(line, border);	

        mov       ecx, eax                                      ;155.3
        call      ?wide_border@ZXSCREEN@@AAEXIE@Z               ;155.3
                                ; LOE ebx
$B5$9:                          ; Preds $B5$8

;;; 		return;

$LN47:
        add       esp, 28                                       ;156.3
        pop       ebp                                           ;156.3
        pop       esi                                           ;156.3
        pop       edi                                           ;156.3
        ret       20                                            ;156.3
                                ; LOE
$B5$10:                         ; Preds $B5$7
$LN48:
        lea       esi, DWORD PTR [edx+192]                      ;153.46
$LN49:
        cmp       ebp, esi                                      ;153.2
        jae       $B5$8         ; Prob 14%                      ;153.2
                                ; LOE eax edx ecx ebx ebp
$B5$11:                         ; Preds $B5$10
$LN50:

;;; 	}
;;; 
;;; 	clean[line]=1;

        mov       BYTE PTR [ebp+eax+4], 1                       ;159.2
$LN51:

;;; 
;;; 	dst = output_screen + line*SCANLINE_WIDTH;

        lea       esi, DWORD PTR [ebp+ebp*8]                    ;161.8
        lea       esi, DWORD PTR [ebp+esi*4]                    ;161.8
        add       esi, esi                                      ;161.8
        add       esi, esi                                      ;161.8
        add       esi, esi                                      ;161.8
        add       esi, esi                                      ;161.8
        add       esi, esi                                      ;161.8
$LN52:

;;; 
;;; 	line -= first_line;

        sub       ebp, edx                                      ;163.2
$LN53:
        add       esi, DWORD PTR [eax]                          ;161.8
$LN54:

;;; 
;;; 	csrc = screen+((256*192)>>3)+(line/8)*32;

        mov       eax, DWORD PTR [esp+52]                       ;165.9
$LN55:
        mov       edi, ebp                                      ;165.37
        shr       edi, 3                                        ;165.37
$LN56:
        mov       edx, edi                                      ;165.40
        shl       edx, 5                                        ;165.40
$LN57:
        lea       edx, DWORD PTR [eax+edx+6144]                 ;165.9
$LN58:

;;; 	dcsrc = (unsigned int *)csrc;
;;; 
;;; 	y1 = line&7;

        mov       eax, ebp                                      ;168.12
        and       eax, 7                                        ;168.12
$LN59:

;;; 	line /= 8;
;;; 	y0 = line&7;

        and       edi, 7                                        ;170.12
$LN60:

;;; 	s  = line/8;

        and       ebp, -64                                      ;171.12
$LN61:

;;; 	
;;; 	src = screen + (s*64+y1*8+y0)*32;

        add       eax, eax                                      ;173.26
        add       eax, eax                                      ;173.26
        add       eax, eax                                      ;173.26
        add       eax, edi                                      ;173.26
$LN62:
        add       eax, ebp                                      ;173.28
$LN63:
        shl       eax, 5                                        ;173.32
$LN64:
        add       eax, DWORD PTR [esp+52]                       ;173.8
$LN65:

;;; 	dsrc = (unsigned int *)src;
;;; 	
;;; 	x = BORDER_WIDTH;
;;; 	while (x--)
;;; 	{
;;; 		*(dst+BORDER_WIDTH+256) = zx_colours[border];

        movzx     edi, BYTE PTR [esp+60]                        ;179.29
$LN66:
        mov       ebp, 19                                       ;177.9
$LN67:
        mov       edi, DWORD PTR ?zx_colours@@4QBIB[0+edi*4]    ;179.29
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B5$12:                         ; Preds $B5$12 $B5$11
$LN68:
        mov       DWORD PTR [esi+1104], edi                     ;179.5
$LN69:

;;; 		*dst++ = zx_colours[border];

        mov       DWORD PTR [esi], edi                          ;180.4
        add       esi, 4                                        ;180.4
$LN70:
        add       ebp, -1                                       ;177.9
$LN71:
        cmp       ebp, -1                                       ;177.2
        jne       $B5$12        ; Prob 90%                      ;177.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B5$13:                         ; Preds $B5$12
$LN72:

;;; 	}
;;; 
;;; 	if (flash) flash = 0x80;

        test      ecx, ecx                                      ;183.2
        je        $B5$15        ; Prob 50%                      ;183.2
                                ; LOE eax edx ecx ebx esi
$B5$14:                         ; Preds $B5$13
$LN73:

;;; 
;;; 	/*
;;; 	for (x = 0; x < 32; x++)
;;; 	*/
;;; 	for (x = 0; x < 8; x++)
;;; 	{
;;; 		unsigned char b;
;;; 		unsigned int ink, paper, bright;
;;; 
;;; 		/*
;;; 		unsigned char c;
;;; 		unsigned char col;
;;; 
;;; 		col = *csrc++;
;;; 		bright = (col&0x40)>>3;
;;; 		ink = zx_colours[(col&7)+bright];
;;; 		paper = zx_colours[((col>>3)&7)+bright];
;;; 
;;; 		if (flash & col)
;;; 		{
;;; 			unsigned int t;
;;; 			t = ink;
;;; 			ink = paper;
;;; 			paper = t;
;;; 		}
;;; 
;;; 		c = *src++;	
;;; 		for (b = 0x80; b > 0; b>>=1)
;;; 		{
;;; 			if (c&b)
;;; 				*dst++ = ink;
;;; 			else
;;; 				*dst++ = paper;
;;; 		}
;;; 		*/
;;; 		
;;; 		unsigned int c;
;;; 		unsigned int col;
;;; 		int y;
;;; 
;;; 		c = *dsrc++;
;;; 		col = *dcsrc++;
;;; 
;;; 		for (y = 0; y < 4; y++)
;;; 		{
;;; 			bright = (col&0x40)>>3;
;;; 			ink = zx_colours[(col&7)+bright];
;;; 			paper = zx_colours[((col>>3)&7)+bright];
;;; 
;;; 			if (flash & col)

        mov       ecx, 128                                      ;233.8
                                ; LOE eax edx ecx ebx esi
$B5$15:                         ; Preds $B5$14 $B5$13
$LN74:
        mov       DWORD PTR [esp+24], esi                       ;188.7
        mov       DWORD PTR [esp], ebx                          ;188.7
        xor       ebp, ebp                                      ;188.7
                                ; LOE eax edx ecx ebp
$B5$16:                         ; Preds $B5$25 $B5$15
$LN75:
        mov       DWORD PTR [esp+4], ebp                        ;227.8
$LN76:
        mov       edi, eax                                      ;224.8
        mov       edi, DWORD PTR [edi]                          ;224.8
        add       eax, 4                                        ;224.8
$LN77:
        mov       DWORD PTR [esp+8], eax                        ;227.8
$LN78:
        mov       ebx, edx                                      ;224.8
$LN79:
        mov       esi, DWORD PTR [ebx]                          ;225.10
        add       edx, 4                                        ;225.10
$LN80:
        mov       DWORD PTR [esp+12], edx                       ;227.8
        xor       ebx, ebx                                      ;227.8
                                ; LOE ecx ebx esi edi
$B5$17:                         ; Preds $B5$24 $B5$16
$LN81:
        mov       eax, esi                                      ;229.18
        and       eax, 64                                       ;229.18
$LN82:
        shr       eax, 3                                        ;229.25
$LN83:
        mov       ebp, esi                                      ;230.26
        and       ebp, 7                                        ;230.26
$LN84:
        add       ebp, ebp                                      ;230.29
        add       ebp, ebp                                      ;230.29
$LN85:
        mov       ebp, DWORD PTR ?zx_colours@@4QBIB[ebp+eax*4]  ;230.10
$LN86:
        mov       edx, esi                                      ;231.30
        shr       edx, 3                                        ;231.30
$LN87:
        and       edx, 7                                        ;231.33
$LN88:
        add       edx, edx                                      ;231.36
        add       edx, edx                                      ;231.36
$LN89:
        mov       edx, DWORD PTR ?zx_colours@@4QBIB[edx+eax*4]  ;231.12
$LN90:
        test      esi, ecx                                      ;233.16
$LN91:
        je        $B5$19        ; Prob 50%                      ;233.4
                                ; LOE edx ecx ebx ebp esi edi
$B5$18:                         ; Preds $B5$17
$LN92:
        mov       eax, ebp                                      ;230.4
$LN93:
        mov       ebp, edx                                      ;231.4
$LN94:

;;; 			{
;;; 				unsigned int t;
;;; 				t = ink;

        mov       edx, eax                                      ;236.5
                                ; LOE edx ecx ebx ebp esi edi
$B5$19:                         ; Preds $B5$18 $B5$17
$LN95:

;;; 				ink = paper;
;;; 				paper = t;
;;; 			}
;;; 
;;; 			for (b = 0x80; b > 0; b>>=1)
;;; 			{
;;; 				if (c&b)

        mov       DWORD PTR [esp+20], esi                       ;243.11
        mov       DWORD PTR [esp+16], ecx                       ;243.11
        mov       ecx, DWORD PTR [esp+24]                       ;243.11
        mov       eax, 128                                      ;243.11
        
                                ; LOE eax edx ecx ebx ebp edi
$B5$20:                         ; Preds $B5$23 $B5$19
        test      edi, eax                                      ;243.11
$LN96:
        je        $B5$22        ; Prob 50%                      ;243.5
                                ; LOE eax edx ecx ebx ebp edi
$B5$21:                         ; Preds $B5$20
        mov       esi, ecx                                      ;243.5
$LN97:

;;; 					*dst++ = ink;

        add       ecx, 4                                        ;244.7
        mov       DWORD PTR [esi], ebp                          ;244.7
        jmp       $B5$23        ; Prob 100%                     ;244.7
        ALIGN     4
                                ; LOE eax edx ecx ebx ebp edi
$B5$22:                         ; Preds $B5$20
$LN98:
        mov       esi, ecx                                      ;243.5
$LN99:

;;; 				else
;;; 					*dst++ = paper;

        add       ecx, 4                                        ;246.7
        mov       DWORD PTR [esi], edx                          ;246.7
                                ; LOE eax edx ecx ebx ebp edi
$B5$23:                         ; Preds $B5$21 $B5$22
$LN100:
        shr       eax, 1                                        ;241.26
$LN101:
        test      eax, eax                                      ;241.4
        jg        $B5$20        ; Prob 90%                      ;241.4
                                ; LOE eax edx ecx ebx ebp edi
$B5$24:                         ; Preds $B5$23
        mov       esi, DWORD PTR [esp+20]                       ;
        mov       DWORD PTR [esp+24], ecx                       ;
        mov       ecx, DWORD PTR [esp+16]                       ;
$LN102:

;;; 			}
;;; 			c>>=8;

        shr       edi, 8                                        ;248.4
$LN103:

;;; 			col >>= 8;

        shr       esi, 8                                        ;249.4
$LN104:
        add       ebx, 1                                        ;227.22
$LN105:
        cmp       ebx, 4                                        ;227.3
        jl        $B5$17        ; Prob 75%                      ;227.3
                                ; LOE ecx ebx esi edi cl ch
$B5$25:                         ; Preds $B5$24
        mov       ebp, DWORD PTR [esp+4]                        ;
        mov       eax, DWORD PTR [esp+8]                        ;
        mov       edx, DWORD PTR [esp+12]                       ;
$LN106:
        add       ebp, 1                                        ;188.21
$LN107:
        cmp       ebp, 8                                        ;188.2
        jb        $B5$16        ; Prob 87%                      ;188.2
                                ; LOE eax edx ecx ebp
$B5$26:                         ; Preds $B5$25
        mov       ebx, DWORD PTR [esp]                          ;

;;; 		}
;;; 	}
;;; }

$LN108:
        add       esp, 28                                       ;252.1
        pop       ebp                                           ;252.1
        pop       esi                                           ;252.1
        pop       edi                                           ;252.1
        ret       20                                            ;252.1
        ALIGN     4
                                ; LOE
; mark_end;
?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z ENDP
.LN?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z:
;?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?convert_scanline@ZXSCREEN@@QAEXIIPAEEE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?wide_border@ZXSCREEN@@AAEXIE@Z
; -- Begin  ?wide_border@ZXSCREEN@@AAEXIE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?wide_border@ZXSCREEN@@AAEXIE@Z

?wide_border@ZXSCREEN@@AAEXIE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(line): 4 + esp
; parameter 3(border): 8 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN109:
$LN110:
        mov       eax, DWORD PTR [esp+4]                        ;67.16
$LN111:

;;; 	unsigned int i;
;;; 	unsigned int *dst;
;;; 	i = SCANLINE_WIDTH;
;;; 	dst = output_screen + SCANLINE_WIDTH *line;

        lea       edx, DWORD PTR [eax+eax*8]                    ;72.8
        lea       edx, DWORD PTR [eax+edx*4]                    ;72.8
        add       edx, edx                                      ;72.8
        add       edx, edx                                      ;72.8
        add       edx, edx                                      ;72.8
        add       edx, edx                                      ;72.8
        add       edx, edx                                      ;72.8
$LN112:

;;; 	while (i--)

        mov       eax, 295                                      ;73.9
$LN113:
        add       edx, DWORD PTR [ecx]                          ;72.8
$LN114:

;;; 		*dst++ = zx_colours[border];

        movzx     ecx, BYTE PTR [esp+8]                         ;74.12
        mov       ecx, DWORD PTR ?zx_colours@@4QBIB[0+ecx*4]    ;74.12
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B6$2:                          ; Preds $B6$2 $B6$1
$LN115:
        mov       DWORD PTR [edx], ecx                          ;74.4
        add       edx, 4                                        ;74.4
$LN116:
        add       eax, -1                                       ;73.9
$LN117:
        cmp       eax, -1                                       ;73.2
        jne       $B6$2         ; Prob 90%                      ;73.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B6$3:                          ; Preds $B6$2

;;; }

$LN118:
        ret       8                                             ;75.1
        ALIGN     4
                                ; LOE
; mark_end;
?wide_border@ZXSCREEN@@AAEXIE@Z ENDP
.LN?wide_border@ZXSCREEN@@AAEXIE@Z:
;?wide_border@ZXSCREEN@@AAEXIE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?wide_border@ZXSCREEN@@AAEXIE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?narrow_borders@ZXSCREEN@@AAEXIE@Z
; -- Begin  ?narrow_borders@ZXSCREEN@@AAEXIE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?narrow_borders@ZXSCREEN@@AAEXIE@Z

?narrow_borders@ZXSCREEN@@AAEXIE@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(line): 4 + esp
; parameter 3(border): 8 + esp
$B7$1:                          ; Preds $B7$0

;;; {

$LN119:
$LN120:
        mov       eax, DWORD PTR [esp+4]                        ;80.16
$LN121:

;;; 	unsigned int i;
;;; 	unsigned int *dst;
;;; 	i = BORDER_WIDTH;
;;; 	dst = output_screen + SCANLINE_WIDTH *line;

        lea       edx, DWORD PTR [eax+eax*8]                    ;85.8
        lea       edx, DWORD PTR [eax+edx*4]                    ;85.8
        add       edx, edx                                      ;85.8
        add       edx, edx                                      ;85.8
        add       edx, edx                                      ;85.8
        add       edx, edx                                      ;85.8
        add       edx, edx                                      ;85.8
$LN122:

;;; 	while (i--)

        mov       eax, 19                                       ;86.9
$LN123:
        add       edx, DWORD PTR [ecx]                          ;85.8
$LN124:

;;; 	{
;;; 		*(dst+BORDER_WIDTH+256) = zx_colours[border];

        movzx     ecx, BYTE PTR [esp+8]                         ;88.29
        mov       ecx, DWORD PTR ?zx_colours@@4QBIB[0+ecx*4]    ;88.29
        
                                ; LOE eax edx ecx ebx ebp esi edi
$B7$2:                          ; Preds $B7$2 $B7$1
$LN125:
        mov       DWORD PTR [edx+1104], ecx                     ;88.5
$LN126:

;;; 		*dst++ = zx_colours[border];

        mov       DWORD PTR [edx], ecx                          ;89.4
        add       edx, 4                                        ;89.4
$LN127:
        add       eax, -1                                       ;86.9
$LN128:
        cmp       eax, -1                                       ;86.2
        jne       $B7$2         ; Prob 90%                      ;86.2
                                ; LOE eax edx ecx ebx ebp esi edi
$B7$3:                          ; Preds $B7$2

;;; 	}
;;; }

$LN129:
        ret       8                                             ;91.1
        ALIGN     4
                                ; LOE
; mark_end;
?narrow_borders@ZXSCREEN@@AAEXIE@Z ENDP
.LN?narrow_borders@ZXSCREEN@@AAEXIE@Z:
;?narrow_borders@ZXSCREEN@@AAEXIE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?narrow_borders@ZXSCREEN@@AAEXIE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?repaint_screen@ZXSCREEN@@QAEXI@Z
; -- Begin  ?repaint_screen@ZXSCREEN@@QAEXI@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?repaint_screen@ZXSCREEN@@QAEXI@Z

?repaint_screen@ZXSCREEN@@QAEXI@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(first_line): 12 + esp
$B8$1:                          ; Preds $B8$0

;;; {

$LN130:
        push      ebp                                           ;300.1
        push      ebx                                           ;300.1
        mov       ebx, ecx                                      ;300.1
$LN131:

;;; 	HDC hdc;
;;; 
;;; 	if (emu_window==NULL) return;

        mov       eax, DWORD PTR ?emu_window@@3PAUHWND__@@A     ;303.6
$LN132:
        test      eax, eax                                      ;303.2
        je        $B8$5         ; Prob 15%                      ;303.2
                                ; LOE eax ebx esi edi
$B8$2:                          ; Preds $B8$1
$LN133:
        push      eax                                           ;303.18
$LN134:

;;; 
;;; 	hdc = GetDC(emu_window);

        call      DWORD PTR __imp__GetDC@4                      ;305.8
                                ; LOE eax ebx esi edi
$B8$10:                         ; Preds $B8$2
        mov       ebp, eax                                      ;305.8
                                ; LOE ebx ebp esi edi
$B8$3:                          ; Preds $B8$10
$LN135:
        push      DWORD PTR [esp+12]                            ;300.1
        push      ebp                                           ;300.1
$LN136:

;;; 	paint_screen(hdc, first_line);

        mov       ecx, ebx                                      ;306.2
        call      ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z     ;306.2
                                ; LOE ebp esi edi
$B8$4:                          ; Preds $B8$3
$LN137:
        push      ebp                                           ;305.8
        push      DWORD PTR ?emu_window@@3PAUHWND__@@A          ;305.8
$LN138:

;;; 	ReleaseDC(emu_window, hdc);

        call      DWORD PTR __imp__ReleaseDC@8                  ;307.2
                                ; LOE esi edi
$B8$5:                          ; Preds $B8$4 $B8$1

;;; }

$LN139:
        pop       ebx                                           ;308.1
        pop       ebp                                           ;308.1
        ret       4                                             ;308.1
        ALIGN     4
                                ; LOE
; mark_end;
?repaint_screen@ZXSCREEN@@QAEXI@Z ENDP
.LN?repaint_screen@ZXSCREEN@@QAEXI@Z:
;?repaint_screen@ZXSCREEN@@QAEXI@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?repaint_screen@ZXSCREEN@@QAEXI@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z
; -- Begin  ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z

?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(hdc): 4 + esp
; parameter 3(first_line): 8 + esp
$B9$1:                          ; Preds $B9$0

;;; {

$LN140:
$LN141:
        mov       edx, DWORD PTR [esp+8]                        ;270.16
$LN142:

;;; 	//SetStretchBltMode(hdc, HALFTONE);
;;; 	//SetStretchBltMode(hdc, COLORONCOLOR);
;;; 	//SetBrushOrgEx(hdc, 0,0, NULL);
;;; 	StretchDIBits(hdc, 0,0, screen_width,screen_height, 0,first_line-BORDER_WIDTH-7, SCANLINE_WIDTH,192+2*BORDER_WIDTH, output_screen, &spec_screen_bmi, DIB_RGB_COLORS, SRCCOPY);

        xor       eax, eax                                      ;275.2
$LN143:
        lea       edx, DWORD PTR [edx-27]                       ;275.80
$LN144:
        push      13369376                                      ;275.167
        push      eax                                           ;275.167
        push      OFFSET FLAT: ?spec_screen_bmi@@4UtagBITMAPINFO@@B ;275.167
        push      DWORD PTR [ecx]                               ;275.167
        push      232                                           ;275.167
        push      296                                           ;275.167
        push      edx                                           ;275.167
        push      eax                                           ;275.167
        push      DWORD PTR [ecx+320]                           ;275.167
        push      DWORD PTR [ecx+316]                           ;275.167
        push      eax                                           ;275.167
        push      eax                                           ;275.167
        push      DWORD PTR [esp+52]                            ;275.167
$LN145:
        call      DWORD PTR __imp__StretchDIBits@52             ;275.2
                                ; LOE ebx ebp esi edi
$B9$2:                          ; Preds $B9$1

;;; }

$LN146:
        ret       8                                             ;276.1
        ALIGN     4
                                ; LOE
; mark_end;
?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z ENDP
.LN?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z:
;?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?paint_screen@ZXSCREEN@@QAEXPAUHDC__@@I@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dirty_screen@ZXSCREEN@@QAEXIG@Z
; -- Begin  ?dirty_screen@ZXSCREEN@@QAEXIG@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?dirty_screen@ZXSCREEN@@QAEXIG@Z

?dirty_screen@ZXSCREEN@@QAEXIG@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(first_line): 12 + esp
; parameter 3(address): 16 + esp
$B10$1:                         ; Preds $B10$0

;;; {

$LN147:
        push      edi                                           ;97.1
        push      esi                                           ;97.1
$LN148:
        movzx     eax, WORD PTR [esp+16]                        ;96.16
$LN149:

;;; 	
;;; 	if (address >= 16384 && address < 16384+6144)

        cmp       eax, 16384                                    ;99.2
        jl        $B10$4        ; Prob 50%                      ;99.2
                                ; LOE eax ecx ebx ebp
$B10$2:                         ; Preds $B10$1
        cmp       eax, 22528                                    ;99.2
        jge       $B10$4        ; Prob 50%                      ;99.2
                                ; LOE eax ecx ebx ebp
$B10$3:                         ; Preds $B10$2
$LN150:

;;; 	{
;;; 		unsigned short A,B,C;
;;; 		//pixels
;;; 		address -= 16384;

        lea       esi, DWORD PTR [eax-16384]                    ;103.3
        movzx     edi, si                                       ;103.3
$LN151:

;;; 		address /= 32;

        mov       eax, edi                                      ;104.3
        sar       eax, 4                                        ;104.3
        shr       eax, 27                                       ;104.3
        add       eax, edi                                      ;104.3
        sar       eax, 5                                        ;104.3
        movzx     eax, ax                                       ;104.3
$LN152:

;;; 		A = address & 7;

        mov       edx, eax                                      ;105.17
        and       edx, 7                                        ;105.17
$LN153:

;;; 		address /= 8;

        mov       esi, eax                                      ;106.3
        sar       esi, 2                                        ;106.3
        shr       esi, 29                                       ;106.3
        add       esi, eax                                      ;106.3
        sar       esi, 3                                        ;106.3
        movzx     esi, si                                       ;106.3
$LN154:

;;; 		B = address & 7;

        mov       eax, esi                                      ;107.17
        and       eax, 7                                        ;107.17
$LN155:

;;; 		address /= 8;

        mov       edi, esi                                      ;108.3
        sar       edi, 2                                        ;108.3
        shr       edi, 29                                       ;108.3
        add       edi, esi                                      ;108.3
        sar       edi, 3                                        ;108.3
        movzx     edi, di                                       ;108.3
$LN156:

;;; 		C = address;
;;; 
;;; 		clean[first_line+C*64+A*8+B] = 0;

        mov       esi, DWORD PTR [esp+12]                       ;111.3
        add       ecx, esi                                      ;111.3
$LN157:
        add       edx, edx                                      ;111.27
        add       edx, edx                                      ;111.27
        add       edx, edx                                      ;111.27
$LN158:
        add       edx, eax                                      ;111.22
$LN159:
        add       ecx, edx                                      ;111.27
$LN160:
        add       edi, edi                                      ;111.22
        add       edi, edi                                      ;111.22
        add       edi, edi                                      ;111.22
$LN161:
        mov       BYTE PTR [ecx+edi*8+4], 0                     ;111.3
        pop       esi                                           ;111.3
        pop       edi                                           ;111.3
        ret       8                                             ;111.3
                                ; LOE ebx ebp
$B10$4:                         ; Preds $B10$2 $B10$1
$LN162:

;;; 	}
;;; 	else if (address >= 16384+6144 && address < 16384+6912)

        cmp       eax, 22528                                    ;113.7
        jl        $B10$7        ; Prob 50%                      ;113.7
                                ; LOE eax ecx ebx ebp
$B10$5:                         ; Preds $B10$4
        cmp       eax, 23296                                    ;113.7
        jge       $B10$7        ; Prob 50%                      ;113.7
                                ; LOE eax ecx ebx ebp
$B10$6:                         ; Preds $B10$5
$LN163:

;;; 	{
;;; 		int i;
;;; 		//colours
;;; 		address -= 16384+6144;
;;; 		address /= 32;
;;; 		address *= 8;
;;; 		for (i = 0; i < 8; i++)
;;; 			clean[first_line+address+i] = 0;

        mov       edx, DWORD PTR [esp+12]                       ;121.21
$LN164:
        lea       esi, DWORD PTR [eax-22528]                    ;117.3
        movzx     edi, si                                       ;117.3
$LN165:
        mov       eax, edi                                      ;118.3
        sar       eax, 4                                        ;118.3
        shr       eax, 27                                       ;118.3
        add       eax, edi                                      ;118.3
        sar       eax, 5                                        ;118.3
$LN166:
        add       eax, eax                                      ;119.3
        add       eax, eax                                      ;119.3
        add       eax, eax                                      ;119.3
        movzx     esi, ax                                       ;119.3
$LN167:
        add       ecx, edx                                      ;121.21
$LN168:
        xor       eax, eax                                      ;121.4
        mov       BYTE PTR [ecx+esi+4], al                      ;121.4
        mov       BYTE PTR [ecx+esi+5], al                      ;121.4
        mov       BYTE PTR [ecx+esi+6], al                      ;121.4
        mov       BYTE PTR [ecx+esi+7], al                      ;121.4
        mov       BYTE PTR [ecx+esi+8], al                      ;121.4
        mov       BYTE PTR [ecx+esi+9], al                      ;121.4
        mov       BYTE PTR [ecx+esi+10], al                     ;121.4
        mov       BYTE PTR [ecx+esi+11], al                     ;121.4
                                ; LOE ebx ebp
$B10$7:                         ; Preds $B10$5 $B10$4 $B10$6

;;; 	}
;;; }

$LN169:
        pop       esi                                           ;123.1
        pop       edi                                           ;123.1
        ret       8                                             ;123.1
        ALIGN     4
                                ; LOE
; mark_end;
?dirty_screen@ZXSCREEN@@QAEXIG@Z ENDP
.LN?dirty_screen@ZXSCREEN@@QAEXIG@Z:
;?dirty_screen@ZXSCREEN@@QAEXIG@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dirty_screen@ZXSCREEN@@QAEXIG@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?set_screen_size@ZXSCREEN@@QAEXII@Z
; -- Begin  ?set_screen_size@ZXSCREEN@@QAEXII@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?set_screen_size@ZXSCREEN@@QAEXII@Z

?set_screen_size@ZXSCREEN@@QAEXII@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(width): 4 + esp
; parameter 3(height): 8 + esp
$B11$1:                         ; Preds $B11$0

;;; {

$LN170:
$LN171:
        mov       eax, DWORD PTR [esp+4]                        ;281.16
        mov       edx, DWORD PTR [esp+8]                        ;281.16
$LN172:

;;; 	screen_width  = width;

        mov       DWORD PTR [ecx+316], eax                      ;283.2
$LN173:

;;; 	screen_height = height;

        mov       DWORD PTR [ecx+320], edx                      ;284.2

;;; }

$LN174:
        ret       8                                             ;285.1
        ALIGN     4
                                ; LOE
; mark_end;
?set_screen_size@ZXSCREEN@@QAEXII@Z ENDP
.LN?set_screen_size@ZXSCREEN@@QAEXII@Z:
;?set_screen_size@ZXSCREEN@@QAEXII@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?set_screen_size@ZXSCREEN@@QAEXII@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?get_screen_size@ZXSCREEN@@QAEXPAI0@Z
; -- Begin  ?get_screen_size@ZXSCREEN@@QAEXPAI0@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?get_screen_size@ZXSCREEN@@QAEXPAI0@Z

?get_screen_size@ZXSCREEN@@QAEXPAI0@Z	PROC NEAR
; parameter 1(this): ecx
; parameter 2(width): 4 + esp
; parameter 3(height): 8 + esp
$B12$1:                         ; Preds $B12$0

;;; {

$LN175:
$LN176:
        mov       edx, DWORD PTR [esp+4]                        ;290.16
$LN177:

;;; 	*width  = screen_width;

        mov       eax, DWORD PTR [ecx+316]                      ;292.12
$LN178:
        mov       DWORD PTR [edx], eax                          ;292.2
$LN179:

;;; 	*height = screen_height;

        mov       eax, DWORD PTR [ecx+320]                      ;293.12
$LN180:
        mov       edx, DWORD PTR [esp+8]                        ;293.2
        mov       DWORD PTR [edx], eax                          ;293.2

;;; }

$LN181:
        ret       8                                             ;294.1
        ALIGN     4
                                ; LOE
; mark_end;
?get_screen_size@ZXSCREEN@@QAEXPAI0@Z ENDP
.LN?get_screen_size@ZXSCREEN@@QAEXPAI0@Z:
;?get_screen_size@ZXSCREEN@@QAEXPAI0@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?get_screen_size@ZXSCREEN@@QAEXPAI0@Z
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?zx_colours@@4QBIB	DD	0
	DD	223
	DD	14614528
	DD	14614751
	DD	57088
	DD	57311
	DD	14671616
	DD	14671839
	DD	0
	DD	255
	DD	16711680
	DD	16711935
	DD	65280
	DD	65535
	DD	16776960
	DD	16777215
?spec_screen_bmi@@4UtagBITMAPINFO@@B	DD	40
	DD	296
	DD	-312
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
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@output_screen?$AA@
;??_C@_0O@A@output_screen?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@output_screen?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@output_screen?$AA@
??_C@_0O@A@output_screen?$AA@	DB	111
	DB	117
	DB	116
	DB	112
	DB	117
	DB	116
	DB	95
	DB	115
	DB	99
	DB	114
	DB	101
	DB	101
	DB	110
	DB	0
;??_C@_0O@A@output_screen?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@
;??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@
??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@	DB	46
	DB	92
	DB	122
	DB	120
	DB	103
	DB	102
	DB	120
	DB	50
	DB	99
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0O@A@?4?2zxgfx2c?4cpp?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__StretchDIBits@52:BYTE
EXTRN	__imp__GetDC@4:BYTE
EXTRN	__imp__ReleaseDC@8:BYTE
EXTRN	?emu_window@@3PAUHWND__@@A:BYTE
_DATA	ENDS
EXTRN	__assert:PROC
EXTRN	??3@YAXPAX@Z:PROC
EXTRN	??2@YAPAXI@Z:PROC
EXTRN	__intel_fast_memset:PROC
	END
