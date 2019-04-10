//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
//#define SOUND_RATE 11025
//#define SOUND_RATE 22050
#define SOUND_RATE 44100
//#define SOUND_RATE 48000

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void init_sound(HWND);
void kill_sound(void);
void add_click(unsigned char click);
void send_byte(int a, int channel);
void toggle_sound(void);
