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
;	COMDAT ?kill_sound@@YAXXZ
; -- Begin  ?kill_sound@@YAXXZ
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
	PUBLIC ?kill_sound@@YAXXZ

?kill_sound@@YAXXZ	PROC NEAR
$B1$1:                          ; Preds $B1$0

;;; {

$LN1:
        push      ebx                                           ;144.1
$LN2:

;;; 	HRESULT err;
;;; 	int x;
;;; 
;;; 	for (x = 0; x < 4; x++)

        xor       eax, eax                                      ;148.7
        mov       ebx, eax                                      ;148.7
        
                                ; LOE ebx ebp esi edi
$B1$2:                          ; Preds $B1$5 $B1$1
$LN3:

;;; 	{
;;; 		err = dsnd_output8[x]->Stop();

        mov       edx, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebx] ;150.9
        push      edx                                           ;150.9
        mov       ecx, DWORD PTR [edx]                          ;150.9
        call      DWORD PTR [ecx+72]                            ;150.9
                                ; LOE eax ebx ebp esi edi
$B1$3:                          ; Preds $B1$2
$LN4:

;;; 		assert(!err);

        test      eax, eax                                      ;151.3
        je        $B1$5         ; Prob 78%                      ;151.3
                                ; LOE ebx ebp esi edi
$B1$4:                          ; Preds $B1$3
        push      151                                           ;151.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;151.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;151.3
        call      __assert                                      ;151.3
                                ; LOE ebx ebp esi edi
$B1$36:                         ; Preds $B1$4
        add       esp, 12                                       ;151.3
                                ; LOE ebx ebp esi edi
$B1$5:                          ; Preds $B1$36 $B1$3
$LN5:
        add       ebx, 4                                        ;148.21
$LN6:
        cmp       ebx, 16                                       ;148.2
        jl        $B1$2         ; Prob 75%                      ;148.2
                                ; LOE ebx ebp esi edi
$B1$6:                          ; Preds $B1$5
$LN7:

;;; 	}
;;; 
;;; 	err = dsnd_primary->Stop();

        mov       eax, DWORD PTR ?dsnd_primary@@4PAUIDirectSoundBuffer@@A ;154.8
        push      eax                                           ;154.8
        mov       edx, DWORD PTR [eax]                          ;154.8
        call      DWORD PTR [edx+72]                            ;154.8
                                ; LOE eax ebx ebp esi edi
$B1$7:                          ; Preds $B1$6
$LN8:

;;; 	assert(!err);

        test      eax, eax                                      ;155.2
        je        $B1$9         ; Prob 78%                      ;155.2
                                ; LOE ebx ebp esi edi
$B1$8:                          ; Preds $B1$7
        push      155                                           ;155.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;155.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;155.2
        call      __assert                                      ;155.2
                                ; LOE ebx ebp esi edi
$B1$38:                         ; Preds $B1$8
        add       esp, 12                                       ;155.2
                                ; LOE ebx ebp esi edi
$B1$9:                          ; Preds $B1$38 $B1$7
$LN9:

;;; 
;;; 	//tell update thread to die
;;; 	SetEvent(events[0]);

        push      DWORD PTR ?events@@4PAPAXA                    ;158.11
$LN10:
        call      DWORD PTR __imp__SetEvent@4                   ;158.2
                                ; LOE ebx ebp esi edi
$B1$10:                         ; Preds $B1$9
$LN11:

;;; 	while (sound_running)

        mov       eax, DWORD PTR ?sound_running@@4HC            ;159.22
$LN12:
        test      eax, eax                                      ;159.2
        je        $B1$15        ; Prob 2%                       ;159.2
        
                                ; LOE ebx ebp esi edi
$B1$12:                         ; Preds $B1$10 $B1$13
$LN13:

;;; 	{
;;; 		Sleep(1);

        push      1                                             ;161.9
$LN14:
        call      DWORD PTR __imp__Sleep@4                      ;161.3
                                ; LOE ebx ebp esi edi
$B1$13:                         ; Preds $B1$12
$LN15:
        mov       eax, DWORD PTR ?sound_running@@4HC            ;159.22
$LN16:
        test      eax, eax                                      ;159.2
        jne       $B1$12        ; Prob 90%                      ;159.2
                                ; LOE ebx ebp esi edi
$B1$15:                         ; Preds $B1$13 $B1$10
$LN17:

;;; 	}
;;; 
;;; 	SetEvent(events[3]);

        push      DWORD PTR ?events@@4PAPAXA+12                 ;164.11
$LN18:
        call      DWORD PTR __imp__SetEvent@4                   ;164.2
                                ; LOE ebx ebp esi edi
$B1$16:                         ; Preds $B1$15
$LN19:

;;; 
;;; 	err = dsnd_notify8->Release();

        mov       eax, DWORD PTR ?dsnd_notify8@@4PAUIDirectSoundNotify@@A ;166.8
        push      eax                                           ;166.8
        mov       edx, DWORD PTR [eax]                          ;166.8
        call      DWORD PTR [edx+8]                             ;166.8
                                ; LOE eax ebx ebp esi edi
$B1$17:                         ; Preds $B1$16
$LN20:

;;; 	assert(!err);

        test      eax, eax                                      ;167.2
        je        $B1$19        ; Prob 78%                      ;167.2
                                ; LOE ebx ebp esi edi
$B1$18:                         ; Preds $B1$17
        push      167                                           ;167.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;167.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;167.2
        call      __assert                                      ;167.2
                                ; LOE ebx ebp esi edi
$B1$40:                         ; Preds $B1$18
        add       esp, 12                                       ;167.2
                                ; LOE ebx ebp esi edi
$B1$19:                         ; Preds $B1$40 $B1$17
$LN21:

;;; 
;;; 	for (x = 0; x < 4; x++)

        xor       eax, eax                                      ;169.7
        mov       ebx, eax                                      ;169.7
        
                                ; LOE ebx ebp esi edi
$B1$20:                         ; Preds $B1$21 $B1$19
$LN22:

;;; 	{
;;; 		err = dsnd_output8[x]->Release();

        mov       edx, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebx] ;171.9
        push      edx                                           ;171.9
        mov       ecx, DWORD PTR [edx]                          ;171.9
        call      DWORD PTR [ecx+8]                             ;171.9
                                ; LOE ebx ebp esi edi
$B1$21:                         ; Preds $B1$20
$LN23:
        add       ebx, 4                                        ;169.21
$LN24:
        cmp       ebx, 16                                       ;169.2
        jl        $B1$20        ; Prob 75%                      ;169.2
                                ; LOE ebx ebp esi edi
$B1$22:                         ; Preds $B1$21
$LN25:

;;; 		//err=0 (ref count);
;;; 	}
;;; 
;;; 	err = dsnd_primary->Release();

        mov       eax, DWORD PTR ?dsnd_primary@@4PAUIDirectSoundBuffer@@A ;175.8
        push      eax                                           ;175.8
        mov       edx, DWORD PTR [eax]                          ;175.8
        call      DWORD PTR [edx+8]                             ;175.8
                                ; LOE eax ebx ebp esi edi
$B1$23:                         ; Preds $B1$22
$LN26:

;;; 	assert(!err);

        test      eax, eax                                      ;176.2
        je        $B1$25        ; Prob 78%                      ;176.2
                                ; LOE ebx ebp esi edi
$B1$24:                         ; Preds $B1$23
        push      176                                           ;176.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;176.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;176.2
        call      __assert                                      ;176.2
                                ; LOE ebx ebp esi edi
$B1$42:                         ; Preds $B1$24
        add       esp, 12                                       ;176.2
                                ; LOE ebx ebp esi edi
$B1$25:                         ; Preds $B1$42 $B1$23
$LN27:

;;; 
;;; 	err = dsnd8->Release();

        mov       eax, DWORD PTR ?dsnd8@@4PAUIDirectSound8@@A   ;178.8
        push      eax                                           ;178.8
        mov       edx, DWORD PTR [eax]                          ;178.8
        call      DWORD PTR [edx+8]                             ;178.8
                                ; LOE eax ebx ebp esi edi
$B1$26:                         ; Preds $B1$25
$LN28:

;;; 	assert(!err);

        test      eax, eax                                      ;179.2
        je        $B1$28        ; Prob 78%                      ;179.2
                                ; LOE ebx ebp esi edi
$B1$27:                         ; Preds $B1$26
        push      179                                           ;179.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;179.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;179.2
        call      __assert                                      ;179.2
                                ; LOE ebx ebp esi edi
$B1$44:                         ; Preds $B1$27
        add       esp, 12                                       ;179.2
                                ; LOE ebx ebp esi edi
$B1$28:                         ; Preds $B1$44 $B1$26
$LN29:

;;; 
;;; 	CloseHandle(events[3]);

        push      DWORD PTR ?events@@4PAPAXA+12                 ;181.14
$LN30:
        call      DWORD PTR __imp__CloseHandle@4                ;181.2
                                ; LOE ebx ebp esi edi
$B1$29:                         ; Preds $B1$28
$LN31:

;;; 	CloseHandle(events[2]);

        push      DWORD PTR ?events@@4PAPAXA+8                  ;182.14
$LN32:
        call      DWORD PTR __imp__CloseHandle@4                ;182.2
                                ; LOE ebx ebp esi edi
$B1$30:                         ; Preds $B1$29
$LN33:

;;; 	CloseHandle(events[1]);

        push      DWORD PTR ?events@@4PAPAXA+4                  ;183.14
$LN34:
        call      DWORD PTR __imp__CloseHandle@4                ;183.2
                                ; LOE ebx ebp esi edi
$B1$31:                         ; Preds $B1$30
$LN35:

;;; 	CloseHandle(events[0]);

        push      DWORD PTR ?events@@4PAPAXA                    ;184.14
$LN36:
        call      DWORD PTR __imp__CloseHandle@4                ;184.2
                                ; LOE ebx ebp esi edi
$B1$32:                         ; Preds $B1$31

;;; }

$LN37:
        pop       ebx                                           ;185.1
        ret                                                     ;185.1
        ALIGN     4
                                ; LOE
; mark_end;
?kill_sound@@YAXXZ ENDP
.LN?kill_sound@@YAXXZ:
;?kill_sound@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?kill_sound@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?dsnd_update_thread@@YGIPAX@Z
; -- Begin  ?dsnd_update_thread@@YGIPAX@Z
; mark_begin;
       ALIGN     4

?dsnd_update_thread@@YGIPAX@Z	PROC NEAR PRIVATE
; parameter 1(lpParameter): 48 + esp
$B2$1:                          ; Preds $B2$0

;;; {

$LN38:
        push      edi                                           ;197.1
        push      esi                                           ;197.1
        push      ebp                                           ;197.1
        push      ebx                                           ;197.1
        sub       esp, 28                                       ;197.1
$LN39:

;;; 	DWORD flagged;
;;; 	VOID *buffer0, *buffer1;
;;; 	DWORD length0, length1;
;;; 	HRESULT err;
;;; 	int x;
;;; 
;;; 	lpParameter;
;;; 
;;; 	sound_running = 1;

        mov       DWORD PTR ?sound_running@@4HC, 1              ;206.2
                                ; LOE
$B2$2:                          ; Preds $B2$26 $B2$1
$LN40:

;;; 	for (;;)
;;; 	{
;;; 		//wait for an event...
;;; 		flagged = WaitForMultipleObjects(3, events, FALSE, INFINITE);

        push      -1                                            ;210.54
        push      0                                             ;210.54
        push      OFFSET FLAT: ?events@@4PAPAXA                 ;210.54
        push      3                                             ;210.54
$LN41:
        call      DWORD PTR __imp__WaitForMultipleObjects@16    ;210.13
                                ; LOE eax
$B2$31:                         ; Preds $B2$2
        mov       ebp, eax                                      ;210.13
                                ; LOE ebp
$B2$3:                          ; Preds $B2$31
$LN42:

;;; 
;;; 		if (flagged == WAIT_OBJECT_0)

        test      ebp, ebp                                      ;212.3
        je        $B2$28        ; Prob 10%                      ;212.3
                                ; LOE ebp
$B2$4:                          ; Preds $B2$3
$LN43:

;;; 			break;
;;; 
;;; 		for (x = 0; x < 4; x++)

        xor       ebx, ebx                                      ;215.8
        
                                ; LOE ebx ebp
$B2$5:                          ; Preds $B2$24 $B2$4
$LN44:

;;; 		{
;;; 			if (flagged == WAIT_OBJECT_0+1)

        cmp       ebp, 1                                        ;217.4
        jne       $B2$8         ; Prob 50%                      ;217.4
                                ; LOE ebx ebp
$B2$6:                          ; Preds $B2$5
$LN45:

;;; 				err = dsnd_output8[x]->Lock(BUFFER_SIZE/2, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);

        mov       eax, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[0+ebx*4] ;218.11
$LN46:
        lea       ecx, DWORD PTR [esp+20]                       ;218.73
$LN47:
        lea       edi, DWORD PTR [esp+16]                       ;218.83
$LN48:
        lea       esi, DWORD PTR [esp+12]                       ;218.93
$LN49:
        mov       edx, DWORD PTR [eax]                          ;218.11
$LN50:
        push      0                                             ;218.103
        push      esi                                           ;218.103
        push      edi                                           ;218.103
        push      ecx                                           ;218.103
        lea       esi, DWORD PTR [esp+40]                       ;218.103
        push      esi                                           ;218.103
        mov       esi, 1024                                     ;218.103
        push      esi                                           ;218.103
        push      esi                                           ;218.103
        push      eax                                           ;218.103
        call      DWORD PTR [edx+44]                            ;218.103
        jmp       $B2$10        ; Prob 100%                     ;218.103
        ALIGN     4
                                ; LOE eax ebx ebp
$B2$8:                          ; Preds $B2$5
$LN51:

;;; 			else
;;; 				err = dsnd_output8[x]->Lock(0, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);

        mov       edx, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[0+ebx*4] ;220.11
$LN52:
        lea       ecx, DWORD PTR [esp+16]                       ;220.71
$LN53:
        lea       edi, DWORD PTR [esp+12]                       ;220.81
$LN54:
        mov       esi, DWORD PTR [edx]                          ;220.11
$LN55:
        xor       eax, eax                                      ;220.91
        push      eax                                           ;220.91
        push      edi                                           ;220.91
        push      ecx                                           ;220.91
        lea       edi, DWORD PTR [esp+32]                       ;220.91
        push      edi                                           ;220.91
        lea       edi, DWORD PTR [esp+40]                       ;220.91
        push      edi                                           ;220.91
        push      1024                                          ;220.91
        push      eax                                           ;220.91
        push      edx                                           ;220.91
        call      DWORD PTR [esi+44]                            ;220.91
                                ; LOE eax ebx ebp
$B2$10:                         ; Preds $B2$8 $B2$6
$LN56:

;;; 			assert(!err);

        test      eax, eax                                      ;221.4
        je        $B2$12        ; Prob 78%                      ;221.4
                                ; LOE ebx ebp
$B2$11:                         ; Preds $B2$10
        push      221                                           ;221.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;221.4
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;221.4
        call      __assert                                      ;221.4
                                ; LOE ebx ebp
$B2$34:                         ; Preds $B2$11
        add       esp, 12                                       ;221.4
                                ; LOE ebx ebp
$B2$12:                         ; Preds $B2$34 $B2$10
$LN57:

;;; 
;;; 			assert(!buffer1);

        mov       eax, DWORD PTR [esp+16]                       ;223.4
        test      eax, eax                                      ;223.4
        je        $B2$14        ; Prob 32%                      ;223.4
                                ; LOE ebx ebp
$B2$13:                         ; Preds $B2$12
        push      223                                           ;223.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;223.4
        push      OFFSET FLAT: ??_C@_08A@?$CBbuffer1?$AA@       ;223.4
        call      __assert                                      ;223.4
                                ; LOE ebx ebp
$B2$35:                         ; Preds $B2$13
        add       esp, 12                                       ;223.4
                                ; LOE ebx ebp
$B2$14:                         ; Preds $B2$35 $B2$12
$LN58:

;;; 			assert(!length1);

        mov       eax, DWORD PTR [esp+12]                       ;224.4
        test      eax, eax                                      ;224.4
        je        $B2$16        ; Prob 78%                      ;224.4
                                ; LOE ebx ebp
$B2$15:                         ; Preds $B2$14
        push      224                                           ;224.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;224.4
        push      OFFSET FLAT: ??_C@_08A@?$CBlength1?$AA@       ;224.4
        call      __assert                                      ;224.4
                                ; LOE ebx ebp
$B2$36:                         ; Preds $B2$15
        add       esp, 12                                       ;224.4
                                ; LOE ebx ebp
$B2$16:                         ; Preds $B2$36 $B2$14
$LN59:

;;; 			assert(buffer0);

        mov       eax, DWORD PTR [esp+24]                       ;225.4
        test      eax, eax                                      ;225.4
        je        $B2$27        ; Prob 4%                       ;225.4
                                ; LOE ebx ebp
$B2$17:                         ; Preds $B2$40 $B2$16
$LN60:

;;; 			assert(length0 == BUFFER_SIZE/2);

        mov       edx, DWORD PTR [esp+20]                       ;226.4
        cmp       edx, 1024                                     ;226.4
        je        $B2$20        ; Prob 78%                      ;226.4
                                ; LOE edx ebx ebp
$B2$18:                         ; Preds $B2$17
        push      226                                           ;226.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;226.4
        push      OFFSET FLAT: ??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@ ;226.4
        call      __assert                                      ;226.4
                                ; LOE ebx ebp
$B2$37:                         ; Preds $B2$18
        add       esp, 12                                       ;226.4
                                ; LOE ebx ebp
$B2$19:                         ; Preds $B2$37
$LN61:

;;; 
;;; 			convert_clicks(buffer0, length0, x);

        mov       edx, DWORD PTR [esp+20]                       ;228.28
                                ; LOE edx ebx ebp
$B2$20:                         ; Preds $B2$19 $B2$17
$LN62:
        mov       eax, DWORD PTR [esp+24]                       ;228.4
        mov       ecx, ebx                                      ;228.4
        call      ?convert_clicks@@YAXPAXHH@Z                   ;228.4
                                ; LOE ebx ebp
$B2$21:                         ; Preds $B2$20
$LN63:

;;; 
;;; 			err = dsnd_output8[x]->Unlock(buffer0, length0, buffer1, length1);

        push      DWORD PTR [esp+12]                            ;230.61
        push      DWORD PTR [esp+20]                            ;230.61
        push      DWORD PTR [esp+28]                            ;230.61
$LN64:
        mov       eax, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[0+ebx*4] ;230.10
$LN65:
        push      DWORD PTR [esp+36]                            ;230.61
        push      eax                                           ;230.61
$LN66:
        mov       edx, DWORD PTR [eax]                          ;230.10
$LN67:
        call      DWORD PTR [edx+76]                            ;230.61
                                ; LOE eax ebx ebp
$B2$22:                         ; Preds $B2$21
$LN68:

;;; 			assert(!err);

        test      eax, eax                                      ;231.4
        je        $B2$24        ; Prob 78%                      ;231.4
                                ; LOE ebx ebp
$B2$23:                         ; Preds $B2$22
        push      231                                           ;231.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;231.4
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;231.4
        call      __assert                                      ;231.4
                                ; LOE ebx ebp
$B2$39:                         ; Preds $B2$23
        add       esp, 12                                       ;231.4
                                ; LOE ebx ebp
$B2$24:                         ; Preds $B2$39 $B2$22
$LN69:
        add       ebx, 1                                        ;215.22
$LN70:
        cmp       ebx, 4                                        ;215.3
        jl        $B2$5         ; Prob 75%                      ;215.3
                                ; LOE ebx ebp
$B2$25:                         ; Preds $B2$24
$LN71:

;;; 		}
;;; 		reset_clicks();

        call      ?reset_clicks@@YAXXZ                          ;233.3
                                ; LOE
$B2$26:                         ; Preds $B2$25
$LN72:

;;; 
;;; 		SetEvent(events[3]);

        push      DWORD PTR ?events@@4PAPAXA+12                 ;235.12
$LN73:
        call      DWORD PTR __imp__SetEvent@4                   ;235.3
        jmp       $B2$2         ; Prob 100%                     ;235.3
        ALIGN     4
                                ; LOE
$B2$27:                         ; Preds $B2$16                  ; Infreq
$LN74:
        push      225                                           ;225.4
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;225.4
        push      OFFSET FLAT: ??_C@_07A@buffer0?$AA@           ;225.4
        call      __assert                                      ;225.4
                                ; LOE ebx ebp
$B2$40:                         ; Preds $B2$27                  ; Infreq
        add       esp, 12                                       ;225.4
        jmp       $B2$17        ; Prob 100%                     ;225.4
        ALIGN     4
                                ; LOE ebx ebp
$B2$28:                         ; Preds $B2$3                   ; Infreq
$LN75:

;;; 	}
;;; 	sound_running = 0;

        mov       DWORD PTR ?sound_running@@4HC, 0              ;237.2
$LN76:

;;; 	return 0;

        xor       eax, eax                                      ;238.9
        add       esp, 28                                       ;238.9
        pop       ebx                                           ;238.9
        pop       ebp                                           ;238.9
        pop       esi                                           ;238.9
        pop       edi                                           ;238.9
        ret       4                                             ;238.9
        ALIGN     4
                                ; LOE
; mark_end;
?dsnd_update_thread@@YGIPAX@Z ENDP
.LN?dsnd_update_thread@@YGIPAX@Z:
;?dsnd_update_thread@@YGIPAX@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?dsnd_update_thread@@YGIPAX@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?convert_clicks@@YAXPAXHH@Z
; -- Begin  ?convert_clicks@@YAXPAXHH@Z
; mark_begin;
       ALIGN     4

?convert_clicks@@YAXPAXHH@Z	PROC NEAR PRIVATE
; parameter 1(address): eax
; parameter 2(length): edx
; parameter 3(channel): ecx
$B3$1:                          ; Preds $B3$0

;;; {

$LN77:
        push      ebx                                           ;269.1
        push      esi                                           ;269.1
        mov       ebx, eax                                      ;269.1
$LN78:

;;; 	
;;; 	char *dst = (char *)address;
;;; 	int x;
;;; 
;;; 	for (x = 0; x < length; x++)

        test      edx, edx                                      ;274.2
        jle       $B3$5         ; Prob 2%                       ;274.2
                                ; LOE edx ecx ebx ebp esi edi
$B3$2:                          ; Preds $B3$1
        mov       DWORD PTR [esp], esi                          ;
        xor       eax, eax                                      ;
        shl       ecx, 10                                       ;
        mov       esi, ebx                                      ;
        
                                ; LOE eax edx ecx ebp esi edi
$B3$3:                          ; Preds $B3$3 $B3$2
$LN79:

;;; 	{
;;; 		*dst++ = clicks[channel][x];

        movzx     ebx, BYTE PTR ?clicks@@4PAY0EAA@EA[ecx+eax]   ;276.12
$LN80:
        add       esi, 1                                        ;276.4
        mov       BYTE PTR [esi-1], bl                          ;276.4
$LN81:
        add       eax, 1                                        ;274.26
$LN82:
        cmp       eax, edx                                      ;274.2
        jl        $B3$3         ; Prob 99%                      ;274.2
                                ; LOE eax edx ecx ebp esi edi
$B3$4:                          ; Preds $B3$3
        mov       esi, DWORD PTR [esp]                          ;
                                ; LOE ebp esi edi
$B3$5:                          ; Preds $B3$4 $B3$1

;;; 	}
;;; 	
;;; 	/*
;;; 	char *dst = (char *)address;
;;; 	int x;
;;; 	unsigned int samp[3];
;;; 
;;; 	*dst++ = samp[0] = clicks[channel][0];
;;; 	*dst++ = samp[1] = clicks[channel][1];
;;; 	*dst++ = samp[2] = clicks[channel][2];
;;; 
;;; 	samp[2]>>=1;
;;; 	samp[1]>>=2;
;;; 	samp[0]>>=3;
;;; 
;;; 	for (x = 3; x < length; x++)
;;; 	{
;;; 		*dst++ = ((int)clicks[channel][x]+(int)samp[0]+(int)samp[1]+(int)samp[2])/2;
;;; 		samp[0] = samp[1]>>1;
;;; 		samp[1] = samp[2]>>1;
;;; 		samp[2] = clicks[channel][x]>>1;
;;; 	}
;;; 	*/
;;; 	//memcpy(address, &clicks[channel][0], length);
;;; }

$LN83:
        pop       ecx                                           ;301.1
        pop       ebx                                           ;301.1
        ret                                                     ;301.1
        ALIGN     4
                                ; LOE
; mark_end;
?convert_clicks@@YAXPAXHH@Z ENDP
.LN?convert_clicks@@YAXPAXHH@Z:
;?convert_clicks@@YAXPAXHH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?convert_clicks@@YAXPAXHH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?reset_clicks@@YAXXZ
; -- Begin  ?reset_clicks@@YAXXZ
; mark_begin;
       ALIGN     4

?reset_clicks@@YAXXZ	PROC NEAR PRIVATE
$B4$1:                          ; Preds $B4$0

;;; {

$LN84:
$LN85:

;;; 	click_buffer[0] = clicks[0];
;;; 	click_buffer[1] = clicks[1];

        mov       DWORD PTR ?click_buffer@@4PAPAEA+4, OFFSET FLAT: ?clicks@@4PAY0EAA@EA+1024 ;250.2
$LN86:
        mov       eax, OFFSET FLAT: ?clicks@@4PAY0EAA@EA        ;249.20
$LN87:
        mov       DWORD PTR ?click_buffer@@4PAPAEA, eax         ;249.2
$LN88:

;;; 	click_buffer[2] = clicks[2];

        mov       DWORD PTR ?click_buffer@@4PAPAEA+8, OFFSET FLAT: ?clicks@@4PAY0EAA@EA+2048 ;251.2
$LN89:

;;; 	click_buffer[3] = clicks[3];

        mov       DWORD PTR ?click_buffer@@4PAPAEA+12, OFFSET FLAT: ?clicks@@4PAY0EAA@EA+3072 ;252.2
$LN90:

;;; 
;;; 	memset(clicks, 127, sizeof clicks);

        push      4096                                          ;254.2
        push      127                                           ;254.2
        push      eax                                           ;254.2
        call      __intel_fast_memset                           ;254.2
                                ; LOE ebx ebp esi edi
$B4$5:                          ; Preds $B4$1
        add       esp, 12                                       ;254.2
                                ; LOE ebx ebp esi edi
$B4$2:                          ; Preds $B4$5

;;; }

$LN91:
        ret                                                     ;255.1
        ALIGN     4
                                ; LOE
; mark_end;
?reset_clicks@@YAXXZ ENDP
.LN?reset_clicks@@YAXXZ:
;?reset_clicks@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?reset_clicks@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?add_click@@YAXE@Z
; -- Begin  ?add_click@@YAXE@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?add_click@@YAXE@Z

?add_click@@YAXE@Z	PROC NEAR
; parameter 1(click): 4 + esp
$B5$1:                          ; Preds $B5$0

;;; {

$LN92:
$LN93:

;;; 	if (!sound_on)

        mov       eax, DWORD PTR ?sound_on@@4HA                 ;259.15
$LN94:
        test      eax, eax                                      ;259.2
        je        $B5$9         ; Prob 28%                      ;259.2
                                ; LOE ebx ebp esi edi
$B5$2:                          ; Preds $B5$1
$LN95:

;;; 		return;
;;; 
;;; 	if (click_buffer[0] >= clicks[0]+BUFFER_SIZE/2)

        mov       eax, DWORD PTR ?click_buffer@@4PAPAEA         ;262.6
$LN96:
        mov       edx, OFFSET FLAT: ?clicks@@4PAY0EAA@EA+1024   ;262.2
        cmp       eax, edx                                      ;262.2
        jb        $B5$5         ; Prob 33%                      ;262.2
                                ; LOE eax ebx ebp esi edi
$B5$3:                          ; Preds $B5$2
$LN97:

;;; 		WaitForSingleObject(events[3], INFINITE);

        push      -1                                            ;263.34
        push      DWORD PTR ?events@@4PAPAXA+12                 ;263.34
$LN98:
        call      DWORD PTR __imp__WaitForSingleObject@8        ;263.3
                                ; LOE ebx ebp esi edi
$B5$4:                          ; Preds $B5$3
$LN99:

;;; 
;;; 	*click_buffer[0]++ = click?159:127;

        mov       eax, DWORD PTR ?click_buffer@@4PAPAEA         ;265.3
                                ; LOE eax ebx ebp esi edi
$B5$5:                          ; Preds $B5$4 $B5$2
$LN100:
        movzx     edx, BYTE PTR [esp+4]                         ;265.23
        test      edx, edx                                      ;265.23
        je        $B5$7         ; Prob 50%                      ;265.23
                                ; LOE eax ebx ebp esi edi
$B5$6:                          ; Preds $B5$5
        mov       ecx, 159                                      ;265.23
        jmp       $B5$8         ; Prob 100%                     ;265.23
                                ; LOE eax ecx ebx ebp esi edi
$B5$7:                          ; Preds $B5$5
        mov       ecx, 127                                      ;265.23
                                ; LOE eax ecx ebx ebp esi edi
$B5$8:                          ; Preds $B5$6 $B5$7
$LN101:
        lea       edx, DWORD PTR [eax+1]                        ;265.3
        mov       DWORD PTR ?click_buffer@@4PAPAEA, edx         ;265.3
        mov       BYTE PTR [eax], cl                            ;265.3

;;; }

$LN102:
        ret                                                     ;266.1
                                ; LOE
$B5$9:                          ; Preds $B5$1
$LN103:
        ret                                                     ;260.3
        ALIGN     4
                                ; LOE
; mark_end;
?add_click@@YAXE@Z ENDP
.LN?add_click@@YAXE@Z:
;?add_click@@YAXE@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?add_click@@YAXE@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?send_byte@@YAXHH@Z
; -- Begin  ?send_byte@@YAXHH@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?send_byte@@YAXHH@Z

?send_byte@@YAXHH@Z	PROC NEAR
; parameter 1(a): 4 + esp
; parameter 2(channel): 8 + esp
$B6$1:                          ; Preds $B6$0

;;; {

$LN104:
$LN105:
        mov       edx, DWORD PTR [esp+8]                        ;303.6
$LN106:

;;; 	if (click_buffer[channel] >= clicks[channel]+BUFFER_SIZE/2)

        mov       eax, DWORD PTR ?click_buffer@@4PAPAEA[0+edx*4] ;305.6
$LN107:
        mov       ecx, edx                                      ;305.2
        shl       ecx, 10                                       ;305.2
        lea       ecx, DWORD PTR ?clicks@@4PAY0EAA@EA[ecx+1024] ;305.2
        cmp       eax, ecx                                      ;305.2
        jb        $B6$3         ; Prob 12%                      ;305.2
                                ; LOE eax edx ebx ebp esi edi
$B6$2:                          ; Preds $B6$1

;;; 		return;

$LN108:
        ret                                                     ;306.3
                                ; LOE
$B6$3:                          ; Preds $B6$1                   ; Infreq
$LN109:

;;; 		//click_buffer[channel] = clicks[channel];
;;; 	*click_buffer[channel]++ = (unsigned char)a;

        lea       ecx, DWORD PTR [eax+1]                        ;308.3
        mov       DWORD PTR ?click_buffer@@4PAPAEA[0+edx*4], ecx ;308.3
        mov       edx, DWORD PTR [esp+4]                        ;308.3
        mov       BYTE PTR [eax], dl                            ;308.3

;;; }

$LN110:
        ret                                                     ;309.1
        ALIGN     4
                                ; LOE
; mark_end;
?send_byte@@YAXHH@Z ENDP
.LN?send_byte@@YAXHH@Z:
;?send_byte@@YAXHH@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?send_byte@@YAXHH@Z
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?toggle_sound@@YAXXZ
; -- Begin  ?toggle_sound@@YAXXZ
; mark_begin;
       ALIGN     4
	PUBLIC ?toggle_sound@@YAXXZ

?toggle_sound@@YAXXZ	PROC NEAR
$B7$1:                          ; Preds $B7$0

;;; {

$LN111:
$LN112:

;;; 	sound_on ^= 1;

        mov       eax, DWORD PTR ?sound_on@@4HA                 ;313.2
        xor       eax, 1                                        ;313.2
        mov       DWORD PTR ?sound_on@@4HA, eax                 ;313.2

;;; }

$LN113:
        ret                                                     ;314.1
        ALIGN     4
                                ; LOE
; mark_end;
?toggle_sound@@YAXXZ ENDP
.LN?toggle_sound@@YAXXZ:
;?toggle_sound@@YAXXZ	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?toggle_sound@@YAXXZ
_TEXT	SEGMENT DWORD PUBLIC FLAT 'CODE'
;	COMDAT ?init_sound@@YAXPAUHWND__@@@Z
; -- Begin  ?init_sound@@YAXPAUHWND__@@@Z
; mark_begin;
       ALIGN     4
	PUBLIC ?init_sound@@YAXPAUHWND__@@@Z

?init_sound@@YAXPAUHWND__@@@Z	PROC NEAR
; parameter 1(hwnd): 108 + esp
$B8$1:                          ; Preds $B8$0

;;; {

$LN114:
        push      edi                                           ;43.1
        push      esi                                           ;43.1
        push      ebp                                           ;43.1
        push      ebx                                           ;43.1
        sub       esp, 88                                       ;43.1
$LN115:

;;; 	HRESULT err;
;;; 	DSBUFFERDESC bdesc;
;;; 	WAVEFORMATEX wavefmt;
;;; 	LPDIRECTSOUNDBUFFER dsnd_output;
;;; 	DSBPOSITIONNOTIFY notify[2];
;;; 	unsigned int thread_id;
;;; 	VOID *buffer0;
;;; 	DWORD length0;
;;; 	int x;
;;; 
;;; 	err = DirectSoundCreate8(NULL, &dsnd8, NULL);

        xor       eax, eax                                      ;54.8
$LN116:
        push      eax                                           ;54.41
        push      OFFSET FLAT: ?dsnd8@@4PAUIDirectSound8@@A     ;54.41
        push      eax                                           ;54.41
$LN117:
        call      _DirectSoundCreate8@12                        ;54.8
                                ; LOE eax ebx ebp esi edi
$B8$2:                          ; Preds $B8$1
$LN118:

;;; 	assert(!err);

        test      eax, eax                                      ;55.2
        je        $B8$4         ; Prob 78%                      ;55.2
                                ; LOE ebx ebp esi edi
$B8$3:                          ; Preds $B8$2
        push      55                                            ;55.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;55.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;55.2
        call      __assert                                      ;55.2
                                ; LOE ebx ebp esi edi
$B8$63:                         ; Preds $B8$3
        add       esp, 12                                       ;55.2
                                ; LOE ebx ebp esi edi
$B8$4:                          ; Preds $B8$63 $B8$2
$LN119:

;;; 
;;; 	err = dsnd8->SetCooperativeLevel(hwnd, DSSCL_EXCLUSIVE);

        mov       eax, DWORD PTR ?dsnd8@@4PAUIDirectSound8@@A   ;57.8
$LN120:
        push      3                                             ;57.41
$LN121:
        mov       edx, DWORD PTR [eax]                          ;57.8
$LN122:
        push      DWORD PTR [esp+112]                           ;57.41
        push      eax                                           ;57.41
        call      DWORD PTR [edx+24]                            ;57.41
                                ; LOE eax ebx ebp esi edi
$B8$5:                          ; Preds $B8$4
$LN123:

;;; 	assert(!err);

        test      eax, eax                                      ;58.2
        je        $B8$7         ; Prob 78%                      ;58.2
                                ; LOE ebx ebp esi edi
$B8$6:                          ; Preds $B8$5
        push      58                                            ;58.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;58.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;58.2
        call      __assert                                      ;58.2
                                ; LOE ebx ebp esi edi
$B8$65:                         ; Preds $B8$6
        add       esp, 12                                       ;58.2
                                ; LOE ebx ebp esi edi
$B8$7:                          ; Preds $B8$65 $B8$5
$LN124:

;;; 
;;; 	bdesc.dwSize = sizeof(DSBUFFERDESC);
;;; 	bdesc.dwFlags = DSBCAPS_PRIMARYBUFFER;
;;; 	bdesc.dwBufferBytes = 0;
;;; 	bdesc.dwReserved = 0;
;;; 	bdesc.lpwfxFormat = NULL;
;;; 	bdesc.guid3DAlgorithm = GUID_NULL;

        mov       ebx, DWORD PTR _GUID_NULL                     ;65.26
        mov       eax, DWORD PTR _GUID_NULL+4                   ;65.26
$LN125:
        mov       DWORD PTR [esp+36], 36                        ;60.2
$LN126:
        mov       edx, 1                                        ;61.2
$LN127:

;;; 
;;; 	wavefmt.wFormatTag = WAVE_FORMAT_PCM;
;;; 	wavefmt.nChannels = 2;
;;; 	wavefmt.nSamplesPerSec = SOUND_RATE;

        mov       DWORD PTR [esp+4], 44100                      ;69.2
$LN128:
        mov       DWORD PTR [esp+40], edx                       ;61.2
$LN129:
        xor       ecx, ecx                                      ;62.2
$LN130:

;;; 	wavefmt.wBitsPerSample = 16;
;;; 	wavefmt.nBlockAlign = (wavefmt.nChannels * wavefmt.wBitsPerSample) / 8;
;;; 	wavefmt.nAvgBytesPerSec = wavefmt.nBlockAlign * wavefmt.nSamplesPerSec;

        mov       DWORD PTR [esp+8], 176400                     ;72.2
$LN131:
        mov       DWORD PTR [esp+44], ecx                       ;62.2
$LN132:
        mov       DWORD PTR [esp+48], ecx                       ;63.2
$LN133:
        mov       DWORD PTR [esp+52], ecx                       ;64.2
$LN134:
        mov       DWORD PTR [esp+56], ebx                       ;65.26
$LN135:

;;; 	wavefmt.cbSize = sizeof(WAVEFORMATEX);
;;; 	err = dsnd8->CreateSoundBuffer(&bdesc, &dsnd_primary, NULL);

        mov       ebx, DWORD PTR ?dsnd8@@4PAUIDirectSound8@@A   ;74.8
$LN136:
        mov       DWORD PTR [esp+60], eax                       ;65.26
        mov       eax, DWORD PTR _GUID_NULL+8                   ;65.26
        mov       DWORD PTR [esp+64], eax                       ;65.26
        mov       eax, DWORD PTR _GUID_NULL+12                  ;65.26
        mov       DWORD PTR [esp+68], eax                       ;65.26
$LN137:
        mov       eax, 2                                        ;68.2
$LN138:
        mov       WORD PTR [esp], dx                            ;67.2
$LN139:
        mov       WORD PTR [esp+2], ax                          ;68.2
$LN140:
        lea       edx, DWORD PTR [esp+36]                       ;74.34
$LN141:
        mov       eax, 16                                       ;70.2
        mov       WORD PTR [esp+14], ax                         ;70.2
$LN142:
        mov       eax, 4                                        ;71.2
        mov       WORD PTR [esp+12], ax                         ;71.2
$LN143:
        mov       eax, 18                                       ;73.2
        mov       WORD PTR [esp+16], ax                         ;73.2
$LN144:
        push      ecx                                           ;74.56
$LN145:
        mov       eax, DWORD PTR [ebx]                          ;74.8
$LN146:
        push      OFFSET FLAT: ?dsnd_primary@@4PAUIDirectSoundBuffer@@A ;74.56
        push      edx                                           ;74.56
        push      ebx                                           ;74.56
        call      DWORD PTR [eax+12]                            ;74.56
                                ; LOE eax ebx ebp esi edi
$B8$8:                          ; Preds $B8$7
$LN147:

;;; 	assert(!err);

        test      eax, eax                                      ;75.2
        je        $B8$10        ; Prob 78%                      ;75.2
                                ; LOE ebx ebp esi edi
$B8$9:                          ; Preds $B8$8
        push      75                                            ;75.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;75.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;75.2
        call      __assert                                      ;75.2
                                ; LOE ebx ebp esi edi
$B8$67:                         ; Preds $B8$9
        add       esp, 12                                       ;75.2
                                ; LOE ebx ebp esi edi
$B8$10:                         ; Preds $B8$67 $B8$8
$LN148:

;;; 
;;; 	err = dsnd_primary->SetFormat(&wavefmt);

        mov       edx, DWORD PTR ?dsnd_primary@@4PAUIDirectSoundBuffer@@A ;77.8
$LN149:
        lea       eax, DWORD PTR [esp]                          ;77.33
        push      eax                                           ;77.33
$LN150:
        mov       ecx, DWORD PTR [edx]                          ;77.8
$LN151:
        push      edx                                           ;77.33
        call      DWORD PTR [ecx+56]                            ;77.33
                                ; LOE eax ebx ebp esi edi
$B8$11:                         ; Preds $B8$10
$LN152:

;;; 	assert(!err);

        test      eax, eax                                      ;78.2
        je        $B8$13        ; Prob 78%                      ;78.2
                                ; LOE ebx ebp esi edi
$B8$12:                         ; Preds $B8$11
        push      78                                            ;78.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;78.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;78.2
        call      __assert                                      ;78.2
                                ; LOE ebx ebp esi edi
$B8$69:                         ; Preds $B8$12
        add       esp, 12                                       ;78.2
                                ; LOE ebx ebp esi edi
$B8$13:                         ; Preds $B8$69 $B8$11
$LN153:

;;; 
;;; 	err = dsnd_primary->Play(0, 0, DSBPLAY_LOOPING);

        mov       edx, DWORD PTR ?dsnd_primary@@4PAUIDirectSoundBuffer@@A ;80.8
$LN154:
        push      1                                             ;80.33
$LN155:
        mov       ecx, DWORD PTR [edx]                          ;80.8
$LN156:
        xor       eax, eax                                      ;80.33
        push      eax                                           ;80.33
        push      eax                                           ;80.33
        push      edx                                           ;80.33
        call      DWORD PTR [ecx+48]                            ;80.33
                                ; LOE eax ebx ebp esi edi
$B8$14:                         ; Preds $B8$13
$LN157:

;;; 	assert(!err);

        test      eax, eax                                      ;81.2
        je        $B8$16        ; Prob 78%                      ;81.2
                                ; LOE ebx ebp esi edi
$B8$15:                         ; Preds $B8$14
        push      81                                            ;81.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;81.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;81.2
        call      __assert                                      ;81.2
                                ; LOE ebx ebp esi edi
$B8$71:                         ; Preds $B8$15
        add       esp, 12                                       ;81.2
                                ; LOE ebx ebp esi edi
$B8$16:                         ; Preds $B8$71 $B8$14
$LN158:

;;; 
;;; 	wavefmt.nChannels = 1;
;;; 	wavefmt.wBitsPerSample = 8;
;;; 	wavefmt.nBlockAlign = (wavefmt.nChannels * wavefmt.wBitsPerSample) / 8;
;;; 	wavefmt.nAvgBytesPerSec = wavefmt.nBlockAlign * wavefmt.nSamplesPerSec;

        mov       ecx, DWORD PTR [esp+4]                        ;86.50
$LN159:

;;; 	bdesc.dwFlags = DSBCAPS_GETCURRENTPOSITION2|DSBCAPS_CTRLPOSITIONNOTIFY;

        mov       DWORD PTR [esp+40], 65792                     ;87.2
$LN160:
        mov       edx, 1                                        ;83.2
$LN161:
        mov       eax, 8                                        ;84.2
$LN162:

;;; 	bdesc.dwBufferBytes = BUFFER_SIZE;

        mov       DWORD PTR [esp+44], 2048                      ;88.2
$LN163:
        mov       WORD PTR [esp+2], dx                          ;83.2
$LN164:
        mov       WORD PTR [esp+14], ax                         ;84.2
$LN165:
        mov       WORD PTR [esp+12], dx                         ;85.2
$LN166:
        mov       DWORD PTR [esp+8], ecx                        ;86.2
$LN167:

;;; 	bdesc.lpwfxFormat = &wavefmt;

        lea       eax, DWORD PTR [esp]                          ;89.22
$LN168:
        mov       DWORD PTR [esp+52], eax                       ;89.2
$LN169:

;;; 
;;; 	for (x = 0; x < 4; x++)

        xor       edx, edx                                      ;91.7
        xor       eax, eax                                      ;91.7
        mov       ebx, eax                                      ;91.7
        mov       ebp, edx                                      ;91.7
        
                                ; LOE ebx ebp
$B8$17:                         ; Preds $B8$31 $B8$16
$LN170:

;;; 	{
;;; 		err = IDirectSound8_CreateSoundBuffer(dsnd8, &bdesc, &dsnd_output, NULL);

        mov       edi, DWORD PTR ?dsnd8@@4PAUIDirectSound8@@A   ;93.9
        lea       esi, DWORD PTR [esp+36]                       ;93.9
        lea       ecx, DWORD PTR [esp+76]                       ;93.9
        push      0                                             ;93.9
        mov       eax, DWORD PTR [edi]                          ;93.9
        push      ecx                                           ;93.9
        push      esi                                           ;93.9
        push      edi                                           ;93.9
        call      DWORD PTR [eax+12]                            ;93.9
                                ; LOE eax ebx ebp
$B8$18:                         ; Preds $B8$17
$LN171:

;;; 		assert(!err);

        test      eax, eax                                      ;94.3
        je        $B8$20        ; Prob 78%                      ;94.3
                                ; LOE ebx ebp
$B8$19:                         ; Preds $B8$18
        push      94                                            ;94.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;94.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;94.3
        call      __assert                                      ;94.3
                                ; LOE ebx ebp
$B8$73:                         ; Preds $B8$19
        add       esp, 12                                       ;94.3
                                ; LOE ebx ebp
$B8$20:                         ; Preds $B8$73 $B8$18
$LN172:

;;; 
;;; 		err = dsnd_output->QueryInterface(IID_IDirectSoundBuffer8, (LPVOID *)&dsnd_output8[x]);

        mov       esi, DWORD PTR [esp+76]                       ;96.9
        lea       ecx, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebp] ;
$LN173:
        push      ecx                                           ;96.73
$LN174:
        mov       edi, DWORD PTR [esi]                          ;96.9
$LN175:
        push      OFFSET FLAT: _IID_IDirectSoundBuffer8         ;96.73
        push      esi                                           ;96.73
        call      DWORD PTR [edi]                               ;96.73
                                ; LOE eax ebx ebp
$B8$21:                         ; Preds $B8$20
$LN176:

;;; 		assert(!err);

        test      eax, eax                                      ;97.3
        je        $B8$23        ; Prob 78%                      ;97.3
                                ; LOE ebx ebp
$B8$22:                         ; Preds $B8$21
        push      97                                            ;97.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;97.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;97.3
        call      __assert                                      ;97.3
                                ; LOE ebx ebp
$B8$75:                         ; Preds $B8$22
        add       esp, 12                                       ;97.3
                                ; LOE ebx ebp
$B8$23:                         ; Preds $B8$75 $B8$21
$LN177:

;;; 
;;; 		err = dsnd_output->Release();

        mov       ecx, DWORD PTR [esp+76]                       ;99.9
        push      ecx                                           ;99.9
        mov       esi, DWORD PTR [ecx]                          ;99.9
        call      DWORD PTR [esi+8]                             ;99.9
                                ; LOE ebx ebp
$B8$24:                         ; Preds $B8$23
$LN178:

;;; 		//err=1 (ref count);
;;; 
;;; 		err = dsnd_output8[x]->Lock(0,0, &buffer0, &length0, NULL, NULL, DSBLOCK_ENTIREBUFFER);

        mov       eax, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebx] ;102.9
$LN179:
        lea       esi, DWORD PTR [esp+84]                       ;102.36
$LN180:
        lea       ecx, DWORD PTR [esp+80]                       ;102.46
$LN181:
        push      2                                             ;102.68
$LN182:
        mov       edx, DWORD PTR [eax]                          ;102.9
$LN183:
        xor       edi, edi                                      ;102.68
        push      edi                                           ;102.68
        push      edi                                           ;102.68
        push      ecx                                           ;102.68
        push      esi                                           ;102.68
        push      edi                                           ;102.68
        push      edi                                           ;102.68
        push      eax                                           ;102.68
        call      DWORD PTR [edx+44]                            ;102.68
                                ; LOE eax ebx ebp
$B8$25:                         ; Preds $B8$24
$LN184:

;;; 		assert(!err);

        test      eax, eax                                      ;103.3
        je        $B8$27        ; Prob 78%                      ;103.3
                                ; LOE ebx ebp
$B8$26:                         ; Preds $B8$25
        push      103                                           ;103.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;103.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;103.3
        call      __assert                                      ;103.3
                                ; LOE ebx ebp
$B8$77:                         ; Preds $B8$26
        add       esp, 12                                       ;103.3
                                ; LOE ebx ebp
$B8$27:                         ; Preds $B8$77 $B8$25
$LN185:

;;; 		memset(buffer0, 128, length0);

        push      DWORD PTR [esp+80]                            ;104.3
        push      128                                           ;104.3
        push      DWORD PTR [esp+92]                            ;104.3
        call      __intel_fast_memset                           ;104.3
                                ; LOE ebx ebp
$B8$78:                         ; Preds $B8$27
        add       esp, 12                                       ;104.3
                                ; LOE ebx ebp
$B8$28:                         ; Preds $B8$78
$LN186:

;;; 		err = dsnd_output8[x]->Unlock(buffer0, length0, NULL, 0);

        mov       esi, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebx] ;105.9
        mov       edi, DWORD PTR [esi]                          ;105.9
$LN187:
        xor       ecx, ecx                                      ;105.57
        push      ecx                                           ;105.57
        push      ecx                                           ;105.57
        push      DWORD PTR [esp+88]                            ;105.57
        push      DWORD PTR [esp+96]                            ;105.57
        push      esi                                           ;105.57
        call      DWORD PTR [edi+76]                            ;105.57
                                ; LOE eax ebx ebp
$B8$29:                         ; Preds $B8$28
$LN188:

;;; 		assert(!err);

        test      eax, eax                                      ;106.3
        je        $B8$31        ; Prob 78%                      ;106.3
                                ; LOE ebx ebp
$B8$30:                         ; Preds $B8$29
        push      106                                           ;106.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;106.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;106.3
        call      __assert                                      ;106.3
                                ; LOE ebx ebp
$B8$80:                         ; Preds $B8$30
        add       esp, 12                                       ;106.3
                                ; LOE ebx ebp
$B8$31:                         ; Preds $B8$80 $B8$29
$LN189:
        add       ebp, 4                                        ;91.21
        add       ebx, 4                                        ;91.21
$LN190:
        cmp       ebx, 16                                       ;91.2
        jl        $B8$17        ; Prob 75%                      ;91.2
                                ; LOE ebx ebp
$B8$32:                         ; Preds $B8$31
$LN191:

;;; 	}
;;; 
;;; 	err = dsnd_output8[0]->QueryInterface(IID_IDirectSoundNotify8, (LPVOID *)&dsnd_notify8);

        push      OFFSET FLAT: ?dsnd_notify8@@4PAUIDirectSoundNotify@@A ;109.75
        push      OFFSET FLAT: _IID_IDirectSoundNotify          ;109.75
$LN192:
        mov       eax, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A ;109.8
$LN193:
        push      eax                                           ;109.75
$LN194:
        mov       edx, DWORD PTR [eax]                          ;109.8
$LN195:
        call      DWORD PTR [edx]                               ;109.75
                                ; LOE eax ebx ebp esi edi
$B8$33:                         ; Preds $B8$32
$LN196:

;;; 	assert(!err);

        test      eax, eax                                      ;110.2
        je        $B8$35        ; Prob 78%                      ;110.2
                                ; LOE ebx ebp esi edi
$B8$34:                         ; Preds $B8$33
        push      110                                           ;110.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;110.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;110.2
        call      __assert                                      ;110.2
                                ; LOE ebx ebp esi edi
$B8$82:                         ; Preds $B8$34
        add       esp, 12                                       ;110.2
                                ; LOE ebx ebp esi edi
$B8$35:                         ; Preds $B8$82 $B8$33
$LN197:

;;; 
;;; 	events[0] = CreateEvent(NULL, 0, 0, "shutdown");

        push      OFFSET FLAT: ??_C@_08A@shutdown?$AA@          ;112.38
$LN198:
        xor       eax, eax                                      ;112.14
$LN199:
        push      eax                                           ;112.38
        push      eax                                           ;112.38
        push      eax                                           ;112.38
$LN200:
        call      DWORD PTR __imp__CreateEventA@16              ;112.14
                                ; LOE eax ebx ebp esi edi
$B8$36:                         ; Preds $B8$35
$LN201:
        mov       DWORD PTR ?events@@4PAPAXA, eax               ;112.2
$LN202:

;;; 	assert(events[0]);

        test      eax, eax                                      ;113.2
        je        $B8$59        ; Prob 4%                       ;113.2
                                ; LOE ebx ebp esi edi
$B8$37:                         ; Preds $B8$96 $B8$36
$LN203:

;;; 	events[1] = CreateEvent(NULL, 0, 0, "bufferstart");

        push      OFFSET FLAT: ??_C@_0M@A@bufferstart?$AA@      ;114.38
$LN204:
        xor       eax, eax                                      ;114.14
$LN205:
        push      eax                                           ;114.38
        push      eax                                           ;114.38
        push      eax                                           ;114.38
$LN206:
        call      DWORD PTR __imp__CreateEventA@16              ;114.14
                                ; LOE eax ebx ebp esi edi
$B8$38:                         ; Preds $B8$37
$LN207:
        mov       DWORD PTR ?events@@4PAPAXA+4, eax             ;114.2
$LN208:

;;; 	assert(events[1]);

        test      eax, eax                                      ;115.2
        je        $B8$58        ; Prob 4%                       ;115.2
                                ; LOE ebx ebp esi edi
$B8$39:                         ; Preds $B8$95 $B8$38
$LN209:

;;; 	events[2] = CreateEvent(NULL, 0, 0, "buffermiddle");

        push      OFFSET FLAT: ??_C@_0N@A@buffermiddle?$AA@     ;116.38
$LN210:
        xor       eax, eax                                      ;116.14
$LN211:
        push      eax                                           ;116.38
        push      eax                                           ;116.38
        push      eax                                           ;116.38
$LN212:
        call      DWORD PTR __imp__CreateEventA@16              ;116.14
                                ; LOE eax ebx ebp esi edi
$B8$40:                         ; Preds $B8$39
$LN213:
        mov       DWORD PTR ?events@@4PAPAXA+8, eax             ;116.2
$LN214:

;;; 	assert(events[2]);

        test      eax, eax                                      ;117.2
        je        $B8$57        ; Prob 4%                       ;117.2
                                ; LOE ebx ebp esi edi
$B8$41:                         ; Preds $B8$94 $B8$40
$LN215:

;;; 	events[3] = CreateEvent(NULL, 0, 0, "emulate");

        push      OFFSET FLAT: ??_C@_07A@emulate?$AA@           ;118.38
$LN216:
        xor       eax, eax                                      ;118.14
$LN217:
        push      eax                                           ;118.38
        push      eax                                           ;118.38
        push      eax                                           ;118.38
$LN218:
        call      DWORD PTR __imp__CreateEventA@16              ;118.14
                                ; LOE eax ebx ebp esi edi
$B8$42:                         ; Preds $B8$41
$LN219:
        mov       DWORD PTR ?events@@4PAPAXA+12, eax            ;118.2
$LN220:

;;; 	assert(events[3]);

        test      eax, eax                                      ;119.2
        je        $B8$56        ; Prob 4%                       ;119.2
                                ; LOE ebx ebp esi edi
$B8$43:                         ; Preds $B8$93 $B8$42
$LN221:

;;; 
;;; 	notify[0].dwOffset = 0;
;;; 	notify[0].hEventNotify=events[1];

        mov       eax, DWORD PTR ?events@@4PAPAXA+4             ;122.25
$LN222:

;;; 	notify[1].dwOffset = BUFFER_SIZE/2;
;;; 	notify[1].hEventNotify=events[2];

        mov       edx, DWORD PTR ?events@@4PAPAXA+8             ;124.25
$LN223:
        mov       DWORD PTR [esp+20], 0                         ;121.2
$LN224:
        mov       DWORD PTR [esp+24], eax                       ;122.2
$LN225:

;;; 	err = dsnd_notify8->SetNotificationPositions(2, notify);

        mov       eax, DWORD PTR ?dsnd_notify8@@4PAUIDirectSoundNotify@@A ;125.8
$LN226:
        mov       DWORD PTR [esp+32], edx                       ;124.2
$LN227:
        lea       ecx, DWORD PTR [esp+20]                       ;125.50
$LN228:
        mov       DWORD PTR [esp+28], 1024                      ;123.2
$LN229:
        mov       edx, DWORD PTR [eax]                          ;125.8
$LN230:
        push      ecx                                           ;125.50
        push      2                                             ;125.50
        push      eax                                           ;125.50
        call      DWORD PTR [edx+12]                            ;125.50
                                ; LOE eax ebx ebp esi edi
$B8$44:                         ; Preds $B8$43
$LN231:

;;; 	assert(!err);

        test      eax, eax                                      ;126.2
        je        $B8$46        ; Prob 78%                      ;126.2
                                ; LOE ebx ebp esi edi
$B8$45:                         ; Preds $B8$44
        push      126                                           ;126.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;126.2
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;126.2
        call      __assert                                      ;126.2
                                ; LOE ebx ebp esi edi
$B8$88:                         ; Preds $B8$45
        add       esp, 12                                       ;126.2
                                ; LOE ebx ebp esi edi
$B8$46:                         ; Preds $B8$88 $B8$44
$LN232:

;;; 
;;; 	dsnd_thread = _beginthreadex(NULL, 0, dsnd_update_thread, NULL, 0, &thread_id);

        lea       eax, DWORD PTR [esp+72]                       ;128.69
        push      eax                                           ;128.69
$LN233:
        xor       edx, edx                                      ;128.16
$LN234:
        push      edx                                           ;128.69
        push      edx                                           ;128.69
        push      OFFSET FLAT: ?dsnd_update_thread@@YGIPAX@Z    ;128.69
        push      edx                                           ;128.69
        push      edx                                           ;128.69
$LN235:
        call      __beginthreadex                               ;128.16
                                ; LOE eax ebx ebp esi edi
$B8$89:                         ; Preds $B8$46
        add       esp, 24                                       ;128.16
                                ; LOE eax ebx ebp esi edi
$B8$47:                         ; Preds $B8$89
$LN236:
        mov       DWORD PTR ?dsnd_thread@@4IA, eax              ;128.2
$LN237:

;;; 	assert(dsnd_thread);

        test      eax, eax                                      ;129.2
        jne       $B8$49        ; Prob 78%                      ;129.2
                                ; LOE ebx ebp esi edi
$B8$48:                         ; Preds $B8$47
        push      129                                           ;129.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;129.2
        push      OFFSET FLAT: ??_C@_0M@A@dsnd_thread?$AA@      ;129.2
        call      __assert                                      ;129.2
                                ; LOE ebx ebp esi edi
$B8$90:                         ; Preds $B8$48
        add       esp, 12                                       ;129.2
                                ; LOE ebx ebp esi edi
$B8$49:                         ; Preds $B8$90 $B8$47
$LN238:

;;; 
;;; 	for (x = 0; x < 4; x++)

        xor       eax, eax                                      ;131.7
        mov       ebx, eax                                      ;131.7
        
                                ; LOE ebx ebp esi edi
$B8$50:                         ; Preds $B8$53 $B8$49
$LN239:

;;; 	{
;;; 		err = dsnd_output8[x]->Play(0, 0, DSBPLAY_LOOPING);

        mov       ecx, DWORD PTR ?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A[ebx] ;133.9
$LN240:
        push      1                                             ;133.37
$LN241:
        mov       eax, DWORD PTR [ecx]                          ;133.9
$LN242:
        xor       edx, edx                                      ;133.37
        push      edx                                           ;133.37
        push      edx                                           ;133.37
        push      ecx                                           ;133.37
        call      DWORD PTR [eax+48]                            ;133.37
                                ; LOE eax ebx ebp esi edi
$B8$51:                         ; Preds $B8$50
$LN243:

;;; 		assert(!err);

        test      eax, eax                                      ;134.3
        je        $B8$53        ; Prob 78%                      ;134.3
                                ; LOE ebx ebp esi edi
$B8$52:                         ; Preds $B8$51
        push      134                                           ;134.3
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;134.3
        push      OFFSET FLAT: ??_C@_04A@?$CBerr?$AA@           ;134.3
        call      __assert                                      ;134.3
                                ; LOE ebx ebp esi edi
$B8$92:                         ; Preds $B8$52
        add       esp, 12                                       ;134.3
                                ; LOE ebx ebp esi edi
$B8$53:                         ; Preds $B8$92 $B8$51
$LN244:
        add       ebx, 4                                        ;131.21
$LN245:
        cmp       ebx, 16                                       ;131.2
        jl        $B8$50        ; Prob 75%                      ;131.2
                                ; LOE ebx ebp esi edi
$B8$54:                         ; Preds $B8$53
$LN246:

;;; 	}
;;; 
;;; 	reset_clicks();

        call      ?reset_clicks@@YAXXZ                          ;137.2
                                ; LOE ebx ebp esi edi
$B8$55:                         ; Preds $B8$54
$LN247:

;;; }

        add       esp, 88                                       ;138.1
        pop       ebx                                           ;138.1
        pop       ebp                                           ;138.1
        pop       esi                                           ;138.1
        pop       edi                                           ;138.1
        ret                                                     ;138.1
                                ; LOE
$B8$56:                         ; Preds $B8$42                  ; Infreq
$LN248:
        push      119                                           ;119.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;119.2
        push      OFFSET FLAT: ??_C@_09A@events?$FL3?$FN?$AA@   ;119.2
        call      __assert                                      ;119.2
                                ; LOE ebx ebp esi edi
$B8$93:                         ; Preds $B8$56                  ; Infreq
        add       esp, 12                                       ;119.2
        jmp       $B8$43        ; Prob 100%                     ;119.2
                                ; LOE ebx ebp esi edi
$B8$57:                         ; Preds $B8$40                  ; Infreq
$LN249:
        push      117                                           ;117.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;117.2
        push      OFFSET FLAT: ??_C@_09A@events?$FL2?$FN?$AA@   ;117.2
        call      __assert                                      ;117.2
                                ; LOE ebx ebp esi edi
$B8$94:                         ; Preds $B8$57                  ; Infreq
        add       esp, 12                                       ;117.2
        jmp       $B8$41        ; Prob 100%                     ;117.2
                                ; LOE ebx ebp esi edi
$B8$58:                         ; Preds $B8$38                  ; Infreq
$LN250:
        push      115                                           ;115.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;115.2
        push      OFFSET FLAT: ??_C@_09A@events?$FL1?$FN?$AA@   ;115.2
        call      __assert                                      ;115.2
                                ; LOE ebx ebp esi edi
$B8$95:                         ; Preds $B8$58                  ; Infreq
        add       esp, 12                                       ;115.2
        jmp       $B8$39        ; Prob 100%                     ;115.2
                                ; LOE ebx ebp esi edi
$B8$59:                         ; Preds $B8$36                  ; Infreq
$LN251:
        push      113                                           ;113.2
        push      OFFSET FLAT: ??_C@_0M@A@?4?2sound?4cpp?$AA@   ;113.2
        push      OFFSET FLAT: ??_C@_09A@events?$FL0?$FN?$AA@   ;113.2
        call      __assert                                      ;113.2
                                ; LOE ebx ebp esi edi
$B8$96:                         ; Preds $B8$59                  ; Infreq
        add       esp, 12                                       ;113.2
        jmp       $B8$37        ; Prob 100%                     ;113.2
        ALIGN     4
                                ; LOE ebx ebp esi edi
; mark_end;
?init_sound@@YAXPAUHWND__@@@Z ENDP
.LN?init_sound@@YAXPAUHWND__@@@Z:
;?init_sound@@YAXPAUHWND__@@@Z	ENDS
_TEXT	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
_DATA	ENDS
; -- End  ?init_sound@@YAXPAUHWND__@@@Z
_BSS	SEGMENT DWORD PUBLIC FLAT 'BSS'
?clicks@@4PAY0EAA@EA	DB ?	; pad
	ORG $+4094	; pad
	DB ?	; pad
	DB ?	; pad
	ORG $+510	; pad
	DB ?	; pad
?dsnd_output8@@4PAPAUIDirectSoundBuffer8@@A	DD 4 DUP (?)	; pad
?dsnd_primary@@4PAUIDirectSoundBuffer@@A	DD 1 DUP (?)	; pad
?events@@4PAPAXA	DD 10 DUP (?)	; pad
?sound_running@@4HC	DD 1 DUP (?)	; pad
?dsnd_notify8@@4PAUIDirectSoundNotify@@A	DD 1 DUP (?)	; pad
?dsnd8@@4PAUIDirectSound8@@A	DD 1 DUP (?)	; pad
?click_buffer@@4PAPAEA	DD 4 DUP (?)	; pad
?dsnd_thread@@4IA	DD 1 DUP (?)	; pad
_BSS	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
?sound_on@@4HA	DD	1
_DATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CBerr?$AA@
;??_C@_04A@?$CBerr?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_04A@?$CBerr?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_04A@?$CBerr?$AA@
??_C@_04A@?$CBerr?$AA@	DB	33
	DB	101
	DB	114
	DB	114
	DB	0
;??_C@_04A@?$CBerr?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?4?2sound?4cpp?$AA@
;??_C@_0M@A@?4?2sound?4cpp?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@?4?2sound?4cpp?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@?4?2sound?4cpp?$AA@
??_C@_0M@A@?4?2sound?4cpp?$AA@	DB	46
	DB	92
	DB	115
	DB	111
	DB	117
	DB	110
	DB	100
	DB	46
	DB	99
	DB	112
	DB	112
	DB	0
;??_C@_0M@A@?4?2sound?4cpp?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@shutdown?$AA@
;??_C@_08A@shutdown?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@shutdown?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@shutdown?$AA@
??_C@_08A@shutdown?$AA@	DB	115
	DB	104
	DB	117
	DB	116
	DB	100
	DB	111
	DB	119
	DB	110
	DB	0
;??_C@_08A@shutdown?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL0?$FN?$AA@
;??_C@_09A@events?$FL0?$FN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@events?$FL0?$FN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL0?$FN?$AA@
??_C@_09A@events?$FL0?$FN?$AA@	DB	101
	DB	118
	DB	101
	DB	110
	DB	116
	DB	115
	DB	91
	DB	48
	DB	93
	DB	0
;??_C@_09A@events?$FL0?$FN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@bufferstart?$AA@
;??_C@_0M@A@bufferstart?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@bufferstart?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@bufferstart?$AA@
??_C@_0M@A@bufferstart?$AA@	DB	98
	DB	117
	DB	102
	DB	102
	DB	101
	DB	114
	DB	115
	DB	116
	DB	97
	DB	114
	DB	116
	DB	0
;??_C@_0M@A@bufferstart?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL1?$FN?$AA@
;??_C@_09A@events?$FL1?$FN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@events?$FL1?$FN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL1?$FN?$AA@
??_C@_09A@events?$FL1?$FN?$AA@	DB	101
	DB	118
	DB	101
	DB	110
	DB	116
	DB	115
	DB	91
	DB	49
	DB	93
	DB	0
;??_C@_09A@events?$FL1?$FN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@buffermiddle?$AA@
;??_C@_0N@A@buffermiddle?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0N@A@buffermiddle?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0N@A@buffermiddle?$AA@
??_C@_0N@A@buffermiddle?$AA@	DB	98
	DB	117
	DB	102
	DB	102
	DB	101
	DB	114
	DB	109
	DB	105
	DB	100
	DB	100
	DB	108
	DB	101
	DB	0
;??_C@_0N@A@buffermiddle?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL2?$FN?$AA@
;??_C@_09A@events?$FL2?$FN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@events?$FL2?$FN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL2?$FN?$AA@
??_C@_09A@events?$FL2?$FN?$AA@	DB	101
	DB	118
	DB	101
	DB	110
	DB	116
	DB	115
	DB	91
	DB	50
	DB	93
	DB	0
;??_C@_09A@events?$FL2?$FN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@emulate?$AA@
;??_C@_07A@emulate?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@emulate?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@emulate?$AA@
??_C@_07A@emulate?$AA@	DB	101
	DB	109
	DB	117
	DB	108
	DB	97
	DB	116
	DB	101
	DB	0
;??_C@_07A@emulate?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL3?$FN?$AA@
;??_C@_09A@events?$FL3?$FN?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_09A@events?$FL3?$FN?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_09A@events?$FL3?$FN?$AA@
??_C@_09A@events?$FL3?$FN?$AA@	DB	101
	DB	118
	DB	101
	DB	110
	DB	116
	DB	115
	DB	91
	DB	51
	DB	93
	DB	0
;??_C@_09A@events?$FL3?$FN?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@dsnd_thread?$AA@
;??_C@_0M@A@dsnd_thread?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0M@A@dsnd_thread?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0M@A@dsnd_thread?$AA@
??_C@_0M@A@dsnd_thread?$AA@	DB	100
	DB	115
	DB	110
	DB	100
	DB	95
	DB	116
	DB	104
	DB	114
	DB	101
	DB	97
	DB	100
	DB	0
;??_C@_0M@A@dsnd_thread?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?$CBbuffer1?$AA@
;??_C@_08A@?$CBbuffer1?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@?$CBbuffer1?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?$CBbuffer1?$AA@
??_C@_08A@?$CBbuffer1?$AA@	DB	33
	DB	98
	DB	117
	DB	102
	DB	102
	DB	101
	DB	114
	DB	49
	DB	0
;??_C@_08A@?$CBbuffer1?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?$CBlength1?$AA@
;??_C@_08A@?$CBlength1?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_08A@?$CBlength1?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_08A@?$CBlength1?$AA@
??_C@_08A@?$CBlength1?$AA@	DB	33
	DB	108
	DB	101
	DB	110
	DB	103
	DB	116
	DB	104
	DB	49
	DB	0
;??_C@_08A@?$CBlength1?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@buffer0?$AA@
;??_C@_07A@buffer0?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_07A@buffer0?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_07A@buffer0?$AA@
??_C@_07A@buffer0?$AA@	DB	98
	DB	117
	DB	102
	DB	102
	DB	101
	DB	114
	DB	48
	DB	0
;??_C@_07A@buffer0?$AA@	ENDS
_RDATA	ENDS
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@
;??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@	ENDS
_RDATA	ENDS
;	COMDAT ??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@
_RDATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
;	COMDAT ??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@
??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@	DB	108
	DB	101
	DB	110
	DB	103
	DB	116
	DB	104
	DB	48
	DB	32
	DB	61
	DB	61
	DB	32
	DB	66
	DB	85
	DB	70
	DB	70
	DB	69
	DB	82
	DB	95
	DB	83
	DB	73
	DB	90
	DB	69
	DB	47
	DB	50
	DB	0
;??_C@_0BJ@A@length0?5?$DN?$DN?5BUFFER_SIZE?12?$AA@	ENDS
_RDATA	ENDS
_DATA	SEGMENT DWORD PUBLIC FLAT 'DATA'
EXTRN	__imp__SetEvent@4:BYTE
EXTRN	__imp__WaitForSingleObject@8:BYTE
EXTRN	__imp__WaitForMultipleObjects@16:BYTE
EXTRN	__imp__Sleep@4:BYTE
EXTRN	__imp__CloseHandle@4:BYTE
EXTRN	__imp__CreateEventA@16:BYTE
EXTRN	_GUID_NULL:BYTE
EXTRN	_IID_IDirectSoundBuffer8:BYTE
EXTRN	_IID_IDirectSoundNotify:BYTE
_DATA	ENDS
; mark_proc_addr_taken ?dsnd_update_thread@@YGIPAX@Z;
EXTRN	__assert:PROC
EXTRN	__beginthreadex:PROC
EXTRN	_DirectSoundCreate8@12:PROC
EXTRN	__intel_fast_memset:PROC
	END
