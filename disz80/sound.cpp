//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------

#include <windows.h>
#include <dsound.h>
#include <process.h>
#include <string.h>
#include <assert.h>

#include "sound.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#define BUFFER_SIZE 2048
//#define BUFFER_SIZE 1024
//#define BUFFER_SIZE 4096

static unsigned int __stdcall dsnd_update_thread(void *lpParameter);
static void convert_clicks(void *address, int length, int channel);
static void reset_clicks(void);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static LPDIRECTSOUND8 dsnd8;
static LPDIRECTSOUNDBUFFER dsnd_primary;

static LPDIRECTSOUNDBUFFER8 dsnd_output8[4];
static LPDIRECTSOUNDNOTIFY8 dsnd_notify8;

static HANDLE events[10];
static uintptr_t dsnd_thread;

static volatile int sound_running;
static int sound_on = 1;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void init_sound(HWND hwnd)
{
	HRESULT err;
	DSBUFFERDESC bdesc;
	WAVEFORMATEX wavefmt;
	LPDIRECTSOUNDBUFFER dsnd_output;
	DSBPOSITIONNOTIFY notify[2];
	unsigned int thread_id;
	VOID *buffer0;
	DWORD length0;
	int x;

	err = DirectSoundCreate8(NULL, &dsnd8, NULL);
	assert(!err);

	err = dsnd8->SetCooperativeLevel(hwnd, DSSCL_EXCLUSIVE);
	assert(!err);

	bdesc.dwSize = sizeof(DSBUFFERDESC);
	bdesc.dwFlags = DSBCAPS_PRIMARYBUFFER;
	bdesc.dwBufferBytes = 0;
	bdesc.dwReserved = 0;
	bdesc.lpwfxFormat = NULL;
	bdesc.guid3DAlgorithm = GUID_NULL;

	wavefmt.wFormatTag = WAVE_FORMAT_PCM;
	wavefmt.nChannels = 2;
	wavefmt.nSamplesPerSec = SOUND_RATE;
	wavefmt.wBitsPerSample = 16;
	wavefmt.nBlockAlign = (wavefmt.nChannels * wavefmt.wBitsPerSample) / 8;
	wavefmt.nAvgBytesPerSec = wavefmt.nBlockAlign * wavefmt.nSamplesPerSec;
	wavefmt.cbSize = sizeof(WAVEFORMATEX);
	err = dsnd8->CreateSoundBuffer(&bdesc, &dsnd_primary, NULL);
	assert(!err);

	err = dsnd_primary->SetFormat(&wavefmt);
	assert(!err);

	err = dsnd_primary->Play(0, 0, DSBPLAY_LOOPING);
	assert(!err);

	wavefmt.nChannels = 1;
	wavefmt.wBitsPerSample = 8;
	wavefmt.nBlockAlign = (wavefmt.nChannels * wavefmt.wBitsPerSample) / 8;
	wavefmt.nAvgBytesPerSec = wavefmt.nBlockAlign * wavefmt.nSamplesPerSec;
	bdesc.dwFlags = DSBCAPS_GETCURRENTPOSITION2|DSBCAPS_CTRLPOSITIONNOTIFY;
	bdesc.dwBufferBytes = BUFFER_SIZE;
	bdesc.lpwfxFormat = &wavefmt;

	for (x = 0; x < 4; x++)
	{
		err = IDirectSound8_CreateSoundBuffer(dsnd8, &bdesc, &dsnd_output, NULL);
		assert(!err);

		err = dsnd_output->QueryInterface(IID_IDirectSoundBuffer8, (LPVOID *)&dsnd_output8[x]);
		assert(!err);

		err = dsnd_output->Release();
		//err=1 (ref count);

		err = dsnd_output8[x]->Lock(0,0, &buffer0, &length0, NULL, NULL, DSBLOCK_ENTIREBUFFER);
		assert(!err);
		memset(buffer0, 128, length0);
		err = dsnd_output8[x]->Unlock(buffer0, length0, NULL, 0);
		assert(!err);
	}

	err = dsnd_output8[0]->QueryInterface(IID_IDirectSoundNotify8, (LPVOID *)&dsnd_notify8);
	assert(!err);

	events[0] = CreateEvent(NULL, 0, 0, "shutdown");
	assert(events[0]);
	events[1] = CreateEvent(NULL, 0, 0, "bufferstart");
	assert(events[1]);
	events[2] = CreateEvent(NULL, 0, 0, "buffermiddle");
	assert(events[2]);
	events[3] = CreateEvent(NULL, 0, 0, "emulate");
	assert(events[3]);

	notify[0].dwOffset = 0;
	notify[0].hEventNotify=events[1];
	notify[1].dwOffset = BUFFER_SIZE/2;
	notify[1].hEventNotify=events[2];
	err = dsnd_notify8->SetNotificationPositions(2, notify);
	assert(!err);

	dsnd_thread = _beginthreadex(NULL, 0, dsnd_update_thread, NULL, 0, &thread_id);
	assert(dsnd_thread);

	for (x = 0; x < 4; x++)
	{
		err = dsnd_output8[x]->Play(0, 0, DSBPLAY_LOOPING);
		assert(!err);
	}

	reset_clicks();
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void kill_sound(void)
{
	HRESULT err;
	int x;

	for (x = 0; x < 4; x++)
	{
		err = dsnd_output8[x]->Stop();
		assert(!err);
	}

	err = dsnd_primary->Stop();
	assert(!err);

	//tell update thread to die
	SetEvent(events[0]);
	while (sound_running)
	{
		Sleep(1);
	}

	SetEvent(events[3]);

	err = dsnd_notify8->Release();
	assert(!err);

	for (x = 0; x < 4; x++)
	{
		err = dsnd_output8[x]->Release();
		//err=0 (ref count);
	}

	err = dsnd_primary->Release();
	assert(!err);

	err = dsnd8->Release();
	assert(!err);

	CloseHandle(events[3]);
	CloseHandle(events[2]);
	CloseHandle(events[1]);
	CloseHandle(events[0]);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void create_buffer()
{
}
//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned int __stdcall dsnd_update_thread(void *lpParameter)
{
	DWORD flagged;
	VOID *buffer0, *buffer1;
	DWORD length0, length1;
	HRESULT err;
	int x;

	lpParameter;

	sound_running = 1;
	for (;;)
	{
		//wait for an event...
		flagged = WaitForMultipleObjects(3, events, FALSE, INFINITE);

		if (flagged == WAIT_OBJECT_0)
			break;

		for (x = 0; x < 4; x++)
		{
			if (flagged == WAIT_OBJECT_0+1)
				err = dsnd_output8[x]->Lock(BUFFER_SIZE/2, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);
			else
				err = dsnd_output8[x]->Lock(0, BUFFER_SIZE/2, &buffer0, &length0, &buffer1, &length1, 0);
			assert(!err);

			assert(!buffer1);
			assert(!length1);
			assert(buffer0);
			assert(length0 == BUFFER_SIZE/2);

			convert_clicks(buffer0, length0, x);

			err = dsnd_output8[x]->Unlock(buffer0, length0, buffer1, length1);
			assert(!err);
		}
		reset_clicks();

		SetEvent(events[3]);
	}
	sound_running = 0;
	return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static unsigned char clicks[4][BUFFER_SIZE/2];
static unsigned char *click_buffer[4];

static void reset_clicks()
{
	click_buffer[0] = clicks[0];
	click_buffer[1] = clicks[1];
	click_buffer[2] = clicks[2];
	click_buffer[3] = clicks[3];

	memset(clicks, 127, sizeof clicks);
}

void add_click(unsigned char click)
{
	if (!sound_on)
		return;

	if (click_buffer[0] >= clicks[0]+BUFFER_SIZE/2)
		WaitForSingleObject(events[3], INFINITE);

	*click_buffer[0]++ = click?159:127;
}

static void convert_clicks(void *address, int length, int channel)
{
	
	char *dst = (char *)address;
	int x;

	for (x = 0; x < length; x++)
	{
		*dst++ = clicks[channel][x];
	}
	
	/*
	char *dst = (char *)address;
	int x;
	unsigned int samp[3];

	*dst++ = samp[0] = clicks[channel][0];
	*dst++ = samp[1] = clicks[channel][1];
	*dst++ = samp[2] = clicks[channel][2];

	samp[2]>>=1;
	samp[1]>>=2;
	samp[0]>>=3;

	for (x = 3; x < length; x++)
	{
		*dst++ = ((int)clicks[channel][x]+(int)samp[0]+(int)samp[1]+(int)samp[2])/2;
		samp[0] = samp[1]>>1;
		samp[1] = samp[2]>>1;
		samp[2] = clicks[channel][x]>>1;
	}
	*/
	//memcpy(address, &clicks[channel][0], length);
}

void send_byte(int a, int channel)
{
	if (click_buffer[channel] >= clicks[channel]+BUFFER_SIZE/2)
		return;
		//click_buffer[channel] = clicks[channel];
	*click_buffer[channel]++ = (unsigned char)a;
}

void toggle_sound(void)
{
	sound_on ^= 1;
}
