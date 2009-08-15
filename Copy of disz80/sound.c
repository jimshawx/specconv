//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

#include <windows.h>
#include <dsound.h>

#include <string.h>

#include <assert.h>

#include "sound.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
extern HWND dis_window;

#define BUFFER_SIZE 1024

DWORD WINAPI dsnd_update_thread(LPVOID lpParameter);
void convert_clicks(void *address, int length);
void reset_clicks(void);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LPDIRECTSOUND8 dsnd8;
LPDIRECTSOUNDBUFFER dsnd_primary;
LPDIRECTSOUNDBUFFER8 dsnd_output8;
LPDIRECTSOUNDNOTIFY8 dsnd_notify8;

HANDLE events[10];

HANDLE dsnd_thread;

CRITICAL_SECTION dsnd_critical;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void init_sound(void)
{
	HRESULT err;
	DSBUFFERDESC bdesc;
	WAVEFORMATEX wavefmt;
	LPDIRECTSOUNDBUFFER dsnd_output;
	DSBPOSITIONNOTIFY notify[2];
	DWORD thread_id;
	VOID *buffer0;
	DWORD length0;

	err = DirectSoundCreate8(NULL, &dsnd8, NULL);
	assert(!err);

	err = IDirectSound8_SetCooperativeLevel(dsnd8, dis_window, DSSCL_EXCLUSIVE);
	assert(!err);

	bdesc.dwSize = sizeof(DSBUFFERDESC);
	bdesc.dwFlags = DSBCAPS_PRIMARYBUFFER;
	bdesc.dwBufferBytes = 0;
	bdesc.dwReserved = 0;
	bdesc.lpwfxFormat = NULL;
	bdesc.guid3DAlgorithm = GUID_NULL;

	wavefmt.wFormatTag = WAVE_FORMAT_PCM;
	wavefmt.nChannels = 1;
	wavefmt.nSamplesPerSec = SOUND_RATE;
	wavefmt.wBitsPerSample = 8;
	wavefmt.nBlockAlign = (wavefmt.nChannels * wavefmt.wBitsPerSample) / 8;
	wavefmt.nAvgBytesPerSec = wavefmt.nBlockAlign * wavefmt.nSamplesPerSec;
	wavefmt.cbSize = sizeof(WAVEFORMATEX);
	err = IDirectSound8_CreateSoundBuffer(dsnd8, &bdesc, &dsnd_primary, NULL);
	assert(!err);

	err = IDirectSoundBuffer_SetFormat(dsnd_primary, &wavefmt);
	assert(!err);

	err = IDirectSoundBuffer_Play(dsnd_primary, 0, 0, DSBPLAY_LOOPING);
	assert(!err);

	bdesc.dwFlags = DSBCAPS_GETCURRENTPOSITION2|DSBCAPS_CTRLPOSITIONNOTIFY;
	bdesc.dwBufferBytes = BUFFER_SIZE;
	bdesc.lpwfxFormat = &wavefmt;
	err = IDirectSound8_CreateSoundBuffer(dsnd8, &bdesc, &dsnd_output, NULL);
	assert(!err);

	err = IDirectSoundBuffer_QueryInterface(dsnd_output, &IID_IDirectSoundBuffer8, &dsnd_output8);
	assert(!err);

	err = IDirectSoundBuffer8_QueryInterface(dsnd_output8, &IID_IDirectSoundNotify8, &dsnd_notify8);
	assert(!err);

	err = IDirectSoundBuffer_Release(dsnd_output);
	//err=1 (ref count);

	events[0] = CreateEvent(NULL, 0, 0, "bufferstart");
	assert(events[0]);
	events[1] = CreateEvent(NULL, 0, 0, "buffermiddle");
	assert(events[1]);
	events[2] = CreateEvent(NULL, 0, 0, "shutdown");
	assert(events[2]);
	events[3] = CreateEvent(NULL, 0, 0, "emulate");
	assert(events[3]);

	notify[0].dwOffset = 0;
	notify[0].hEventNotify=events[0];
	notify[1].dwOffset = BUFFER_SIZE/2;
	notify[1].hEventNotify=events[1];
	err = IDirectSoundNotify_SetNotificationPositions(dsnd_notify8, 2, notify);
	assert(!err);

	InitializeCriticalSection(&dsnd_critical);

	dsnd_thread = CreateThread(NULL, 0, dsnd_update_thread, 0, 0, &thread_id);
	assert(dsnd_thread);

	err = IDirectSoundBuffer8_Lock(dsnd_output8, 0,0, &buffer0, &length0, NULL, NULL, DSBLOCK_ENTIREBUFFER);
	assert(!err);
	memset(buffer0, 0, length0);
	err = IDirectSoundBuffer8_Unlock(dsnd_output8, buffer0, length0, NULL, 0);
	assert(!err);

	err = IDirectSoundBuffer8_Play(dsnd_output8, 0, 0, DSBPLAY_LOOPING);
	assert(!err);

	reset_clicks();

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void kill_sound(void)
{
	HRESULT err;

	//tell update thread to die
	EnterCriticalSection(&dsnd_critical);
	SetEvent(events[2]);

	err = IDirectSoundBuffer8_Stop(dsnd_output8);
	assert(!err);

	err = IDirectSoundBuffer8_Release(dsnd_output8);
	//err=0 (ref count);

	err = IDirectSoundBuffer_Stop(dsnd_primary);
	assert(!err);

	err = IDirectSoundBuffer_Release(dsnd_primary);
	assert(!err);

	err = IDirectSound8_Release(dsnd8);
	assert(!err);
	LeaveCriticalSection(&dsnd_critical);

	CloseHandle(events[3]);
	CloseHandle(events[2]);
	CloseHandle(events[1]);
	CloseHandle(events[0]);

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
DWORD WINAPI dsnd_update_thread(LPVOID lpParameter)
{
	DWORD flagged;
	VOID *buffer0, *buffer1;
	DWORD length0, length1;
	HRESULT err;

	for (;;)
	{
		//wait for an event...
		flagged = WaitForMultipleObjects(3, events, FALSE, INFINITE);

		if (flagged == WAIT_OBJECT_0+2)
			return 0;

		EnterCriticalSection(&dsnd_critical);

		if (flagged == WAIT_OBJECT_0)
			err = IDirectSoundBuffer8_Lock(dsnd_output8, BUFFER_SIZE/2, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);
		else
			err = IDirectSoundBuffer8_Lock(dsnd_output8, 0, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);
		assert(!err);

		assert(!buffer1);
		assert(!length1);
		assert(buffer0);
		assert(length0 == BUFFER_SIZE/2);

		convert_clicks(buffer0, length0);

		err = IDirectSoundBuffer8_Unlock(dsnd_output8, buffer0, length0, buffer1, length1);
		assert(!err);

		LeaveCriticalSection(&dsnd_critical);
		SetEvent(events[3]);
	}
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned char clicks[BUFFER_SIZE/2];
unsigned char *click_buffer;

void reset_clicks()
{
	click_buffer = clicks;
}

void add_click(unsigned char click)
{
	if (click_buffer >= clicks+BUFFER_SIZE/2)
	{
		WaitForMultipleObjects(1, events+3, FALSE, INFINITE);
		return;
	}		

	if (click)
		*click_buffer++ = 0xff;
	else
		*click_buffer++ = 0;
		
}

void convert_clicks(void *address, int length)
{
	memcpy(address, clicks, length);
	click_buffer = clicks;
}
