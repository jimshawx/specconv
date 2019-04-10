//----------------------------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//----------------------------------------------------------------------------------------------------------
#include <windows.h>
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

#include <assert.h>

#include "zxgfx.h"

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
extern HWND emu_window;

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
ZXSCREEN::ZXSCREEN()
{
	screen_width  = SCANLINE_WIDTH;
	screen_height = 192+2*BORDER_WIDTH;
	
	output_screen = new unsigned int[SCANLINE_WIDTH * SCREEN_HEIGHT];
	assert(output_screen);
	dirty_whole_screen();
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
ZXSCREEN::~ZXSCREEN()
{
	delete[] output_screen;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::wide_border(unsigned int line, unsigned char border)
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
void ZXSCREEN::narrow_borders(unsigned int line, unsigned char border)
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
void ZXSCREEN::dirty_screen(unsigned int first_line, unsigned short address)
{
	
	if (address >= 16384 && address < 16384+6144)
	{
		unsigned short A,B,C;
		//pixels
		address -= 16384;
		address /= 32;
		A = address & 7;
		address /= 8;
		B = address & 7;
		address /= 8;
		C = address;

		clean[first_line+C*64+A*8+B] = 0;
	}
	else if (address >= 16384+6144 && address < 16384+6912)
	{
		int i;
		//colours
		address -= 16384+6144;
		address /= 32;
		address *= 8;
		for (i = 0; i < 8; i++)
			clean[first_line+address+i] = 0;
	}
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::dirty_whole_screen(void)
{
	memset(clean, 0, sizeof clean);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::convert_scanline(unsigned int first_line, unsigned int line, unsigned char *screen, unsigned char flash, unsigned char border)
{
	unsigned int *dst;
	unsigned char *src, *csrc;
	unsigned int s,y1,y0;
	unsigned int x;
	unsigned int *dsrc, *dcsrc;
	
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

	csrc = screen+((256*192)>>3)+(line/8)*32;
	dcsrc = (unsigned int *)csrc;

	y1 = line&7;
	line /= 8;
	y0 = line&7;
	s  = line/8;
	
	src = screen + (s*64+y1*8+y0)*32;
	dsrc = (unsigned int *)src;
	
	x = BORDER_WIDTH;
	while (x--)
	{
		*(dst+BORDER_WIDTH+256) = zx_colours[border];
		*dst++ = zx_colours[border];
	}

	if (flash) flash = 0x80;

	/*
	for (x = 0; x < 32; x++)
	*/
	for (x = 0; x < 8; x++)
	{
		unsigned char b;
		unsigned int ink, paper, bright;

		/*
		unsigned char c;
		unsigned char col;

		col = *csrc++;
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

		c = *src++;	
		for (b = 0x80; b > 0; b>>=1)
		{
			if (c&b)
				*dst++ = ink;
			else
				*dst++ = paper;
		}
		*/
		
		unsigned int c;
		unsigned int col;
		int y;

		c = *dsrc++;
		col = *dcsrc++;

		for (y = 0; y < 4; y++)
		{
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

			for (b = 0x80; b > 0; b>>=1)
			{
				if (c&b)
					*dst++ = ink;
				else
					*dst++ = paper;
			}
			c>>=8;
			col >>= 8;
		}
	}
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::convert_screen(unsigned int first_line, unsigned int lines, unsigned char *screen, unsigned char flash, unsigned char *borders)
{
	unsigned int y;

	for (y = 0; y < lines; y++)
		convert_scanline(first_line, y, screen, flash, borders[y]);

	repaint_screen(first_line);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::paint_screen(HDC hdc, unsigned int first_line)
{
	//SetStretchBltMode(hdc, HALFTONE);
	//SetStretchBltMode(hdc, COLORONCOLOR);
	//SetBrushOrgEx(hdc, 0,0, NULL);
	StretchDIBits(hdc, 0,0, screen_width,screen_height, 0,first_line-BORDER_WIDTH-7, SCANLINE_WIDTH,192+2*BORDER_WIDTH, output_screen, &spec_screen_bmi, DIB_RGB_COLORS, SRCCOPY);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::set_screen_size(unsigned int width, unsigned int height)
{
	screen_width  = width;
	screen_height = height;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::get_screen_size(unsigned int *width, unsigned int *height)
{
	*width  = screen_width;
	*height = screen_height;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void ZXSCREEN::repaint_screen(unsigned int first_line)
{
	HDC hdc;

	if (emu_window==NULL) return;

	hdc = GetDC(emu_window);
	paint_screen(hdc, first_line);
	ReleaseDC(emu_window, hdc);
}

