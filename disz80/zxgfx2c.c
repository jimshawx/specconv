//----------------------------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//----------------------------------------------------------------------------------------------------------
#include <windows.h>
#include <stdlib.h>
#include <string.h>

#include <assert.h>

#include "machine.h"
#include "zxgfx.h"
#include "emu.h"
#include "dbgmem.h"

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
#define BORDER_WIDTH 20
#define SCANLINE_WIDTH (2*BORDER_WIDTH+256)
#define SCREEN_HEIGHT 312

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
extern HWND emu_window;
extern FASTSCREEN fast_screen;

static unsigned int *output_screen;
static char clean[312];

static const unsigned int zx_colours[16]=
{
	0x00000000, 0x000000df, 0x00df0000, 0x00df00df, 0x00df00, 0x00dfdf, 0xdfdf00, 0xdfdfdf,//normal
	0x00000000, 0x000000ff, 0x00ff0000, 0x00ff00ff, 0x00ff00, 0x00ffff, 0xffff00, 0xffffff,//bright
};

static const BITMAPINFO spec_screen_bmi=
{
	sizeof(BITMAPINFOHEADER),
	SCANLINE_WIDTH,
	-SCREEN_HEIGHT,
	1,
	32,
	BI_RGB,
	0,
	75,
	75,
	0,
	0,
};

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void create_screen(void)
{
	output_screen = malloc(SCANLINE_WIDTH * SCREEN_HEIGHT * sizeof(unsigned int));
	assert(output_screen);
	dirty_whole_screen();
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void kill_screen(void)
{
	free(output_screen);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void wide_border(unsigned int line, unsigned char border)
{
	unsigned int i;
	unsigned int *dst;
	i = SCANLINE_WIDTH;
	dst = output_screen + SCANLINE_WIDTH *line;
	while (i--)
		*dst++ = zx_colours[border];
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static void narrow_borders(unsigned int line, unsigned char border)
{
	unsigned int i;
	unsigned int *dst;
	i = BORDER_WIDTH;
	dst = output_screen + SCANLINE_WIDTH *line;
	while (i--)
	{
		*(dst+BORDER_WIDTH+256) = zx_colours[border];
		*dst++ = zx_colours[border];
	}
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void dirty_screen(unsigned int first_line, unsigned short address, unsigned char value, unsigned char flash)
{
	if (peek_fast(address) != value)
	{
		address -= 16384;

		if (address >= 0 && address < 6144)
		{
			if (fast_screen == FS_OFF)
			{

			}
			else if (fast_screen == FS_PAINT)
			{
				//changed an 8 pixel block
				unsigned short coff;
				unsigned char col, b;
				unsigned short A,B,C,D;
				unsigned int ink, paper, bright;
				unsigned int *dst;

				//address of the colour block that corresponds to this 8 pixel block
				coff = (address / 32) & 7;
				//coff += address & 0x300; //   address/2048*256
				coff += (address/2048)*256;
				col = peek_fast(16384+6144+coff);

				bright = (col&0x40)>>3;
				ink = zx_colours[(col&7)+bright];
				paper = zx_colours[((col>>3)&7)+bright];

				if (flash & col)
				{
					unsigned int t;
					t = ink;
					ink = paper;
					paper = t;
				}

				//address of this line on the output screen

				//pixels
				D = address & 0x1f;
				address /= 32;
				A = address & 7;
				address /= 8;
				B = address & 7;
				address /= 8;
				C = address;

				dst = output_screen+C*64+(D+A)*8+B;

				for (b = 0x80; b > 0; b>>=1)
				{
					if (value&b)
						*dst++ = ink;
					else
						*dst++ = paper;
				}
			}
			else
			{
				unsigned short A,B,C;
				//pixels
				address /= 32;
				A = address & 7;
				address /= 8;
				B = address & 7;
				address /= 8;
				C = address;

				clean[first_line+C*64+A*8+B] = 0;
			}
		}
		else if (address >= 6144 && address < 6912)
		{
			if (fast_screen == FS_OFF)
			{
				//off
			}
			if (fast_screen == FS_PAINT)
			{
				//changed an 8x8 pixel block
			}
			else
			{
				int i;
				//colours
				address -= 6144;
				address /= 32;
				address *= 8;
				for (i = 0; i < 8; i++)
					clean[first_line+address+i] = 0;
			}
		}
	}
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void dirty_whole_screen(void)
{
	memset(clean, 0, sizeof clean);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void convert_scanline(unsigned int first_line, unsigned int line, unsigned char *screen, unsigned char flash, unsigned char border)
{
	unsigned int *dst;
	unsigned char *src, *csrc;
	unsigned int s,y1,y0;
	unsigned int x;
	
	if (clean[line])
	{
		if (line < first_line || line >= first_line+192)
			wide_border(line, border);
		else
			narrow_borders(line, border);
		return;
	}

	if (line < first_line || line >= first_line+192)
	{
		wide_border(line, border);	
		return;
	}

	clean[line]=1;

	dst = output_screen + line*SCANLINE_WIDTH;

	line -= first_line;
	s = line/64;
	y0 = (line-(s*64))/8;
	y1 = line&7;

	src = screen + (s*64+y1*8+y0)*32;
	csrc = screen+((256*192)>>3)+(line/8)*32;
	
	x = BORDER_WIDTH;
	while (x--)
	{
		*(dst+BORDER_WIDTH+256) = zx_colours[border];
		*dst++ = zx_colours[border];
	}

	if (flash) flash = 0x80;
	
	unsigned long long *dcsrc = (unsigned long long *)csrc;
	unsigned long long *dsrc = (unsigned long long *)src;
	for (x = 0; x < 4; x++)
	{
		unsigned char b;
		unsigned int ink, paper, bright;

		unsigned long long c;
		unsigned long long col;
		int y;

		c = *dsrc++;
		col = *dcsrc++;

		for (y = 0; y < 8; y++)
		{
			bright = (col & 0x40) >> 3;
			ink = zx_colours[(col & 7) + bright];
			paper = zx_colours[((col >> 3) & 7) + bright];

			if (flash & col)
			{
				unsigned int t;
				t = ink;
				ink = paper;
				paper = t;
			}

			for (b = 0x80; b > 0; b >>= 1)
			{
				if (c & b)
					*dst++ = ink;
				else
					*dst++ = paper;
			}
			c >>= 8;
			col >>= 8;
		}
	}
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void convert_screen(unsigned int first_line, unsigned int lines, unsigned char *screen, unsigned char flash, unsigned char *borders)
{
	unsigned int y;

	for (y = 0; y < lines; y++)
		convert_scanline(first_line, y, screen, flash, borders[y]);

	repaint_screen(first_line);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void paint_screen(HDC hdc, unsigned int first_line)
{
	//StretchDIBits(hdc, 0, 0, SCANLINE_WIDTH, 192 + 2 * BORDER_WIDTH, 0, first_line - BORDER_WIDTH - 7, SCANLINE_WIDTH, 192 + 2 * BORDER_WIDTH, output_screen, &spec_screen_bmi, DIB_RGB_COLORS, SRCCOPY);

	int actual_screen_height = 192 + 2 * BORDER_WIDTH;

	HWND hwnd = WindowFromDC(hdc);
	RECT rect;
	GetClientRect(hwnd, &rect);
	rect.right -= rect.left;
	rect.bottom -= rect.top;

	float scale0 = (float)rect.right / (float)SCANLINE_WIDTH;
	float scale1 = (float)rect.bottom / (float)actual_screen_height;

	if (scale1 < scale0) scale0 = scale1;

	StretchDIBits(hdc, 0, 0, (int)(SCANLINE_WIDTH*scale0), (int)(actual_screen_height * scale0), 0, (SCREEN_HEIGHT - actual_screen_height - BORDER_WIDTH/2)/2, SCANLINE_WIDTH, actual_screen_height, output_screen, &spec_screen_bmi, DIB_RGB_COLORS, SRCCOPY);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void repaint_screen(unsigned int first_line)
{
	HDC hdc;
	hdc = GetDC(emu_window);
	paint_screen(hdc, first_line);
	ReleaseDC(emu_window, hdc);
}

