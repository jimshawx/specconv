//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

#include <windows.h>
#include <commctrl.h>

#include <assert.h>
#include <stdio.h>
#include <string.h>

#include "resource.h"

#include "machine.h"
#include "gfxview.h"
#include "specem.h"
#include "logger.h"

int curr_width = 256;
int curr_height = 192;

int screen_format = 1;
int sprite_format = 0;
int char_format = 0;
int use_attributes = 1;

HBITMAP bitmap;
static BITMAPINFO bmi;

HBITMAP bitmap;

unsigned int *gfx_out;

unsigned char *binary = NULL;
int binary_size;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
extern HWND zxgfx_dialog;
extern HWND dis_window;
void toggle_dialog(HWND dlg, DIALOG_ID id, int toggleset);

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void killbitmap()
{
	if (bitmap)
	{
		DeleteObject(bitmap);//delete new bitmap
		bitmap = 0;
	}
return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void makebitmap(unsigned int *image, int bpp, int w, int h, int src_w, int src_h)
{
	void *bits;

	h; w;

	killbitmap();

	bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
	bmi.bmiHeader.biWidth = src_w;
	bmi.bmiHeader.biHeight = -src_h;
	bmi.bmiHeader.biPlanes = 1;
	bmi.bmiHeader.biBitCount = (WORD)bpp;
	bmi.bmiHeader.biCompression = BI_RGB;
	bmi.bmiHeader.biSizeImage = 0;
	bmi.bmiHeader.biXPelsPerMeter = 75;
	bmi.bmiHeader.biYPelsPerMeter = 75;
	bmi.bmiHeader.biClrUsed = 0;
	bmi.bmiHeader.biClrImportant = 0;

	HDC hdc = CreateCompatibleDC(NULL);

	bitmap = CreateDIBSection(hdc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
	assert(bitmap);

	memcpy(bits, image, src_w*src_h*(bpp>>3));
	GdiFlush();//force bits to get into DC!

	DeleteDC(hdc);

	SendDlgItemMessage(zxgfx_dialog, IDC_PICCY, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);
	InvalidateRect(zxgfx_dialog, NULL, TRUE);

return;
}

static void copy_memory(void)
{

	//hacky - copy zx spectrum memory locally for speed
	binary_size = 65536;
	binary = malloc(binary_size);
	assert(binary);
	memcpy(binary, peeka_fast(0), 16384);
	memcpy(binary + 16384, peeka_fast(16384), 16384);
	memcpy(binary + 32768, peeka_fast(32768), 16384);
	memcpy(binary + 49152, peeka_fast(49152), 16384);
}

static const unsigned int zx_colours[16] =
{
	0x00000000, 0x000000df, 0x00df0000, 0x00df00df, 0x00df00, 0x00dfdf, 0xdfdf00, 0xdfdfdf,//normal
	0x00000000, 0x000000ff, 0x00ff0000, 0x00ff00ff, 0x00ff00, 0x00ffff, 0xffff00, 0xffffff,//bright
};

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void generate()
{
	unsigned int *gfx;

	gfx_out = calloc(1, 65536 * 8 * sizeof *gfx_out);
	if (gfx_out == NULL) return;

	char number[6]="     ";
	int curr_offset;

	if (binary == NULL) return;

	screen_format = SendDlgItemMessage(zxgfx_dialog, IDC_SCREEN_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
	sprite_format = SendDlgItemMessage(zxgfx_dialog, IDC_SPRITE_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
	char_format = SendDlgItemMessage(zxgfx_dialog, IDC_CHAR_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
	use_attributes = SendDlgItemMessage(zxgfx_dialog, IDC_ATTRIBUTES, BM_GETCHECK, 0, 0)==BST_CHECKED;

	SendDlgItemMessage(zxgfx_dialog, IDC_WIDTH_EDIT, WM_GETTEXT, 5, (LPARAM)number);
	curr_width = atol(number);
	SendDlgItemMessage(zxgfx_dialog, IDC_HEIGHT_EDIT, WM_GETTEXT, 5, (LPARAM)number);
	curr_height = atol(number);

	if (!curr_width)
		return;

	SendDlgItemMessage(zxgfx_dialog, IDC_OFFSET_EDIT, WM_GETTEXT, 5, (LPARAM)number);
	curr_offset = atol(number);

	//transform the remaining part of the screen into 32bit rgb
	{
		gfx = gfx_out;
		unsigned char *src = binary + curr_offset;
		for (int x = 0; x < binary_size - curr_offset; x++)
		{
			unsigned char pix = *src++;
			for (unsigned char b = 0x80; b >= 1; b >>= 1)
				*gfx++ = (pix & b) ? zx_colours[0] : zx_colours[7];
		}
	}

	if (screen_format)
	{
		int size;
		unsigned int *src;
		unsigned int *dst, *dst2;

		size = curr_width * curr_height;
		dst = dst2 = malloc(size*sizeof(unsigned int));

		for (int s = 0; s < 3; s++)
		{
			for (int y0 = 0; y0 < 8; y0++)
			{
				for (int y1 = 0; y1 < 8; y1++)
				{
					if (s*64+y1*8+y0 >= curr_height) break;
					src = gfx_out + ((s*64+y1*8+y0)*curr_width);
					memcpy(dst, src, curr_width * sizeof(unsigned int));
					dst += curr_width;
				}
			}
		}
		memcpy(gfx_out, dst2, size*sizeof(unsigned int));
		free(dst2);
	}
	else if (sprite_format)
	{
		int size;
		unsigned int *src;
		unsigned int *dst, *dst2;

		size = curr_width*curr_height;
		dst = dst2 = malloc(size*sizeof(unsigned int));

		src = gfx_out;
		for (int x = 0; x < curr_width/8; x++)
		{
			dst = dst2 + 8*x;
			for (int y = 0; y < curr_height; y++)
			{
				if (dst+8>dst2+size)
					break;
				memcpy(dst, src, 8*sizeof(unsigned int));
				src += 8;
				dst += curr_width;
			}
		}

		memcpy(gfx_out, dst2, size*sizeof(unsigned int));
		free(dst2);
	}
	else if (char_format)
	{
		int size;
		unsigned int *src;
		unsigned int *dst, *dst2;

		size = curr_width*curr_height;
		dst = dst2 = malloc(size*sizeof(unsigned int));

		src = gfx_out;
		for (int s = 0; s < curr_height; s += 8)
		{
			for (int x = 0; x < curr_width/8; x++)
			{
				dst = dst2 + s*curr_width + 8*x;
				for (int y = 0; y < 8; y++)
				{
					if (dst+8>dst2+size)
						break;
					memcpy(dst, src, 8*sizeof(unsigned int));
					src += 8;
					dst += curr_width;
				}
			}
		}

		memcpy(gfx_out, dst2, size*sizeof(unsigned int));
		free(dst2);
	}

	if (use_attributes)
	{
		unsigned char *src;
		unsigned int *dst;
		unsigned int ink, paper;

		unsigned char col;
		unsigned char bright;

		src = (unsigned char *)(binary + curr_width*curr_height/8 + curr_offset);
		for (int y = 0; y < curr_height/8; y++)
		{
			for (int x = 0; x < curr_width/8; x++)
			{
				dst = gfx_out+y*8*curr_width+x*8;
				col = (src < binary + binary_size) ? *src++ : (7<<3);
				
				bright = (col & 0x40) >> 3;

				ink = zx_colours[(col&7)+bright];
				paper = zx_colours[((col>>3)&7)+bright];

				for (int py = 0; py < 8; py++)
				{
					for (int px = 0; px < 8; px++)
					{
						if (!dst[px])
							dst[px] = ink;
						else
							dst[px] = paper;
					}
					dst+=curr_width;
				}
			}
		}
	}

	makebitmap(gfx_out, 32, curr_width, curr_height, curr_width, curr_height);

	free(gfx_out);

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
static void savegfx()
{
	OPENFILENAME ofn;
	char filename[_MAX_PATH];
	BOOL res;

	filename[0] = '\0';
	ofn.lStructSize = sizeof(OPENFILENAME);
	ofn.hwndOwner = dis_window;
	ofn.hInstance = NULL;
	ofn.lpstrFilter = "BMP Files\0*.bmp\0All Files\0*.*\0";
	ofn.lpstrCustomFilter = NULL;
	ofn.nMaxCustFilter = 0;
	ofn.nFilterIndex = 0;
	ofn.lpstrFile = filename;
	ofn.nMaxFile = _MAX_PATH;
	ofn.lpstrFileTitle = NULL;
	ofn.nMaxFileTitle = 0;
	ofn.lpstrInitialDir = NULL;
	ofn.lpstrTitle = "Select BMP File";
	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER;
	ofn.nFileOffset=0;
	ofn.nFileExtension=0;
	ofn.lpstrDefExt="bmp";
	ofn.lCustData=0;
	ofn.lpfnHook=NULL;
	ofn.lpTemplateName="";

	res = GetSaveFileName(&ofn);
	if (res)
	{
		FILE *f;
		BITMAPFILEHEADER bmfh;

		bmfh.bfType = ('M'<<8)|'B';
		bmfh.bfSize = sizeof(BITMAPFILEHEADER)+sizeof(BITMAPINFO)+curr_width*curr_height*sizeof(unsigned int);
		bmfh.bfReserved1 = 0;
		bmfh.bfReserved2 = 0;
		bmfh.bfOffBits = sizeof(BITMAPFILEHEADER)+sizeof(BITMAPINFO);

		fopen_s(&f, ofn.lpstrFile, "wb");
		if (f)
		{
			fwrite(&bmfh, 1, sizeof(BITMAPFILEHEADER), f);
			fwrite(&bmi, 1, sizeof(BITMAPINFO), f);
			fwrite(gfx_out, 1, curr_width*curr_height*sizeof(unsigned int), f);
			fclose(f);
		}
	}

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
LRESULT CALLBACK GfxDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	static const UDACCEL accelh[] = {{0,(UINT)-1}, {2,(UINT)-2},  {3,(UINT)-8}};
	static const UDACCEL accelw[] = {{0,(UINT)-8}, {2,(UINT)-16}, {3,(UINT)-32}};
	static const UDACCEL accelo[] = {{0,(UINT)-1}, {2,(UINT)-32}, {3,(UINT)-1024}, {4,(UINT)-8192}};
	char num[6];

	switch (uMsg)
	{
		case WM_INITDIALOG:
			
			sprintf_s(num, 6, "%d", curr_width);
			SendDlgItemMessage(hwndDlg, IDC_WIDTH_EDIT, WM_SETTEXT, 0, (LPARAM)num);
			
			sprintf_s(num, 6, "%d", curr_height);
			SendDlgItemMessage(hwndDlg, IDC_HEIGHT_EDIT, WM_SETTEXT, 0, (LPARAM)num);

			SendDlgItemMessage(hwndDlg, IDC_OFFSET_EDIT, WM_SETTEXT, 0, (LPARAM)"16384");

			SendDlgItemMessage(hwndDlg, IDC_WIDTH, UDM_SETRANGE, 0, (256<<16)|8);
			SendDlgItemMessage(hwndDlg, IDC_WIDTH, UDM_SETACCEL, 3, (LPARAM)accelw);

			SendDlgItemMessage(hwndDlg, IDC_HEIGHT, UDM_SETRANGE, 0, (256<<16)|1);
			SendDlgItemMessage(hwndDlg, IDC_HEIGHT, UDM_SETACCEL, 3, (LPARAM)accelh);

			SendDlgItemMessage(hwndDlg, IDC_OFFSET, UDM_SETACCEL, 3, (LPARAM)accelo);
			SendDlgItemMessage(hwndDlg, IDC_OFFSET, UDM_SETRANGE32, 65536, 0);

			bitmap = CreateBitmap(32,32,1,32,NULL);
			SendDlgItemMessage(hwndDlg, IDC_PICCY, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);
			SendDlgItemMessage(hwndDlg, IDC_SCREEN_FORMAT, BM_SETCHECK, screen_format?BST_CHECKED:BST_UNCHECKED, 0);
			SendDlgItemMessage(hwndDlg, IDC_SPRITE_FORMAT, BM_SETCHECK, sprite_format?BST_CHECKED:BST_UNCHECKED, 0);
			SendDlgItemMessage(hwndDlg, IDC_CHAR_FORMAT, BM_SETCHECK, char_format?BST_CHECKED:BST_UNCHECKED, 0);

			SendDlgItemMessage(hwndDlg, IDC_ATTRIBUTES, BM_SETCHECK, use_attributes?BST_CHECKED:BST_UNCHECKED, 0);

			copy_memory();

			generate();
			
			return 0;

		case WM_SHOWWINDOW:
			if (wParam)
			{
				copy_memory();
				generate();
			}
			break;

		case WM_COMMAND:
			switch (LOWORD(wParam))
			{
				case IDC_GENERATE:
					generate();
					break;

				case IDC_SAVE:
					savegfx();
					break;

				case IDC_WIDTH:
				case IDC_HEIGHT:
				case IDC_OFFSET:
					elog("%08X %u  %08X %u\n", wParam, wParam, lParam, lParam);
					break;

				case IDC_SCREEN_FORMAT:
				case IDC_SPRITE_FORMAT:
				case IDC_RAW_FORMAT:
				case IDC_CHAR_FORMAT:
				case IDC_ATTRIBUTES:
					generate();
					break;
			}
			break;

		case WM_NOTIFY:
			{
				NMHDR *nmhdr = (NMHDR *)lParam;
				if (nmhdr->idFrom == IDC_WIDTH || nmhdr->idFrom == IDC_HEIGHT || nmhdr->idFrom == IDC_OFFSET)
				{
					elog("%08X %u\n", nmhdr->code, nmhdr->code);
				}
			}
			return 0;

		case WM_VSCROLL:
		case WM_HSCROLL:
			if (wParam)
			{
				int id = GetDlgCtrlID((HWND)lParam);
				if (id == IDC_WIDTH || id== IDC_HEIGHT || id == IDC_OFFSET)
					generate();
			}
			break;

		case WM_CLOSE:
			toggle_dialog(hwndDlg, DLG_ZXGFX, 0);

			if (binary)
			{
				free(binary);
				binary = NULL;
			}

			killbitmap();
			break;
	}

return 0;
}
