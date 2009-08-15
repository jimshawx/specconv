//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#include <windows.h>
#include <assert.h>
#include <commctrl.h>
#include <stdio.h>
#include <string.h>
#include "resource.h"

#include <assert.h>

//#include "dis.h"
#include "zxgfx.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
char zxgfx_class[]="ZXGFX";

//HWND zxgfx_window;
HWND zxgfx_dialog;
static BITMAPINFO bmi;
//int quit;
HBITMAP bitmap;
int image_stored = FALSE;

unsigned int gfx_out[65536*8];

int curr_width=8;
int curr_height=8;

int screen_format = 0;
int sprite_format = 0;
int char_format = 1;
int use_attributes = 0;

unsigned char *binary=NULL;
int binary_size;

extern HBRUSH background;
extern HINSTANCE dis_instance;
extern HWND dis_window;
extern HWND emu_window;


//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void killbitmap()
{
	if (image_stored)
	{
		DeleteObject(bitmap);//delete new bitmap
		image_stored = 0;
	}
return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void makebitmap(unsigned int *image, int bpp, int w, int h, int src_w, int src_h)
{
	HDC hdc;
	void *bits;

	killbitmap();

	bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
	bmi.bmiHeader.biWidth = src_w;
	bmi.bmiHeader.biHeight = -src_h;
	bmi.bmiHeader.biPlanes = 1;
	bmi.bmiHeader.biBitCount = bpp;
	bmi.bmiHeader.biCompression = BI_RGB;
	bmi.bmiHeader.biSizeImage = 0;
	bmi.bmiHeader.biXPelsPerMeter = 75;
	bmi.bmiHeader.biYPelsPerMeter = 75;
	bmi.bmiHeader.biClrUsed = 0;
	bmi.bmiHeader.biClrImportant = 0;

	image_stored = TRUE;

	hdc = CreateCompatibleDC(NULL);

	bitmap = CreateDIBSection(hdc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
	assert(bitmap);

	memcpy(bits, image, src_w*src_h*(bpp>>3));
	GdiFlush();//force bits to get into DC!

	DeleteDC(hdc);

	SendDlgItemMessage(zxgfx_dialog, IDC_PICCY, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);
	InvalidateRect(zxgfx_dialog, NULL, TRUE);

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void generate(int dialog)
{
//	int size;
	char *b2;
//	char *q;
//	char *b;
	unsigned int *gfx;
//	unsigned char num;
	int x, y;
	char number[6]="     ";
	int curr_offset;

	if (dialog)
	{
		screen_format  = SendDlgItemMessage(zxgfx_dialog, IDC_SCREEN_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
		sprite_format  = SendDlgItemMessage(zxgfx_dialog, IDC_SPRITE_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
		char_format    = SendDlgItemMessage(zxgfx_dialog, IDC_CHAR_FORMAT, BM_GETCHECK, 0, 0)==BST_CHECKED;
		use_attributes = SendDlgItemMessage(zxgfx_dialog, IDC_ATTRIBUTES, BM_GETCHECK, 0, 0)==BST_CHECKED;

		SendDlgItemMessage(zxgfx_dialog, IDC_WIDTH_EDIT, WM_GETTEXT, 5, (LPARAM)number);
		curr_width = atol(number);
		SendDlgItemMessage(zxgfx_dialog, IDC_HEIGHT_EDIT, WM_GETTEXT, 5, (LPARAM)number);
		curr_height = atol(number);
		SendDlgItemMessage(zxgfx_dialog, IDC_OFFSET_EDIT, WM_GETTEXT, 5, (LPARAM)number);
		curr_offset = atol(number);
	}
	else
	{
		curr_offset = 0;
	}

	if (!curr_width)
		return;

	b2 = NULL;
	memset(gfx_out, 0x7f, 65536*8*sizeof(unsigned int));

	for (x = 0, gfx = gfx_out; x < binary_size-curr_offset; x++)
	{
		for (y = 0x80; y >= 1; y>>=1)
			*gfx++ = (binary[x+curr_offset]&y)?0:0xffffff;
	}

	if (screen_format)
	{
		int size;
		int s, y0, y1;
		unsigned int *src;
		unsigned int *dst, *dst2;
		
		//size = (unsigned int)gfx-(unsigned int)gfx_out;
		size = (curr_width*curr_height)<<2;
		size>>=2;
		dst = dst2 = malloc(size*sizeof(unsigned int));

		for (s = 0; s < 3; s++)
		{
			for (y0 = 0; y0 < 8; y0++)
			{
				for (y1 = 0; y1 < 8; y1++)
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
		for (x = 0; x < curr_width/8; x++)
		{
			dst = dst2 + 8*x;
			for (y = 0; y < curr_height; y++)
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
		int size, s;
		unsigned int *src;
		unsigned int *dst, *dst2;
		
		size = curr_width*curr_height;
		dst = dst2 = malloc(size*sizeof(unsigned int));

		src = gfx_out;
		for (s = 0; s < curr_height; s += 8)
		{
			for (x = 0; x < curr_width/8; x++)
			{
				dst = dst2 + s*curr_width + 8*x;
				for (y = 0; y < 8; y++)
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
		int px, py;
		unsigned int ink, paper;
		static const unsigned int zx_colours[]={0x000000, 0x0000ff, 0x00ff0000, 0x00ff00ff, 0x00ff00, 0x00ffff, 0xffff00, 0xffffff};
		unsigned char col;

		src = (unsigned char *)(binary + curr_width*curr_height/8 + curr_offset);
		for (y = 0; y < curr_height/8; y++)
		{
			for (x = 0; x < curr_width/8; x++)
			{
				dst = gfx_out+y*8*curr_width+x*8;
				col = *src++;
				ink = zx_colours[col&7];
				paper = zx_colours[(col>>3)&7];
				for (py = 0; py < 8; py++)
				{
					for (px = 0; px < 8; px++)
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

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void save_bmp(char *name)
{
	OPENFILENAME ofn;
	char filename[_MAX_PATH];
	BOOL res;

	if (name)
	{
		strcpy(filename, name);
		ofn.lpstrFile = filename;
		res = 1;
	}
	else
	{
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
		ofn.lpstrTitle = "Select Binary File"; 
		ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER; 
		ofn.nFileOffset=0; 
		ofn.nFileExtension=0; 
		ofn.lpstrDefExt="bmp";
		ofn.lCustData=0; 
		ofn.lpfnHook=NULL; 
		ofn.lpTemplateName=""; 

		res = GetSaveFileName(&ofn);
	}

	if (res)
	{
		FILE *f;
		BITMAPFILEHEADER bmfh;


		bmfh.bfType = ('M'<<8)|'B';
		bmfh.bfSize = sizeof(BITMAPFILEHEADER)+sizeof(BITMAPINFOHEADER)+curr_width*curr_height*sizeof(unsigned int);
		bmfh.bfReserved1 = 0;
		bmfh.bfReserved2 = 0;
		bmfh.bfOffBits = sizeof(BITMAPFILEHEADER)+sizeof(BITMAPINFOHEADER);

		bmi.bmiHeader.biWidth = curr_width;
		bmi.bmiHeader.biHeight = curr_height;
		bmi.bmiHeader.biSizeImage = curr_width*curr_height*sizeof(unsigned int);

		f = fopen(ofn.lpstrFile, "wb");
		if (f)
		{
			fwrite(&bmfh, sizeof(BITMAPFILEHEADER), 1, f);
			fwrite(&bmi, sizeof(BITMAPINFOHEADER), 1, f);
			fwrite(gfx_out, sizeof(unsigned int), curr_width*curr_height, f);
			fclose(f);
		}
	}

return;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
BOOL CALLBACK GfxDialogProc(
  HWND hwndDlg,  // handle to dialog box
  UINT uMsg,     // message
  WPARAM wParam, // first message parameter
  LPARAM lParam  // second message parameter
  )
{
	static const UDACCEL accelh[] = {{0,-1}, {2,-2}, {3,-8}};
	static const UDACCEL accelw[] = {{0,-8}, {2,-16}, {3,-32}};
	static const UDACCEL accelo[] = {{0,-1}, {2,-32}, {3,-1024}, {4,-8192}};
	char num[6];

	zxgfx_dialog = hwndDlg;

	switch (uMsg)
	{
		case WM_INITDIALOG:
			sprintf(num, "%d", curr_width);
			SendDlgItemMessage(hwndDlg, IDC_WIDTH_EDIT, WM_SETTEXT, 0, (LPARAM)num);
			sprintf(num, "%d", curr_height);
			SendDlgItemMessage(hwndDlg, IDC_HEIGHT_EDIT, WM_SETTEXT, 0, (LPARAM)num);
			SendDlgItemMessage(hwndDlg, IDC_WIDTH, UDM_SETRANGE, 0, (256<<16)|0);
			SendDlgItemMessage(hwndDlg, IDC_WIDTH, UDM_SETACCEL, 3, (LPARAM)accelw);
			SendDlgItemMessage(hwndDlg, IDC_HEIGHT, UDM_SETRANGE, 0, (256<<16)|1);
			SendDlgItemMessage(hwndDlg, IDC_HEIGHT, UDM_SETACCEL, 3, (LPARAM)accelh);
//			SendDlgItemMessage(hwndDlg, IDC_OFFSET, UDM_SETRANGE, 0, (32767<<16)|0);
			SendDlgItemMessage(hwndDlg, IDC_OFFSET, UDM_SETACCEL, 3, (LPARAM)accelo);
			SendDlgItemMessage(hwndDlg, IDC_OFFSET, UDM_SETRANGE32, 65536, 0);

//			SendDlgItemMessage(hwndDlg, IDC_WIDTH, UDM_SETRANGE, 0, (768<<16)|0);
//			SendDlgItemMessage(hwndDlg, IDC_HEIGHT, UDM_SETRANGE, 0, (768<<16)|1);

			bitmap = CreateBitmap(32,32,1,32,NULL);
			image_stored = 1;
			SendDlgItemMessage(hwndDlg, IDC_PICCY, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);
			SendDlgItemMessage(hwndDlg, IDC_SCREEN_FORMAT, BM_SETCHECK, screen_format?BST_CHECKED:BST_UNCHECKED, 0);
			SendDlgItemMessage(hwndDlg, IDC_SPRITE_FORMAT, BM_SETCHECK, sprite_format?BST_CHECKED:BST_UNCHECKED, 0);
			SendDlgItemMessage(hwndDlg, IDC_CHAR_FORMAT, BM_SETCHECK, char_format?BST_CHECKED:BST_UNCHECKED, 0);

			SendDlgItemMessage(hwndDlg, IDC_ATTRIBUTES, BM_SETCHECK, use_attributes?BST_CHECKED:BST_UNCHECKED, 0);
			generate(TRUE);
			return 0;

		case WM_PAINT:
			{
			PAINTSTRUCT paint={0};
//			int e;
			paint.hdc = (HDC)wParam;
			if (GetUpdateRect(hwndDlg, &paint.rcPaint,TRUE))
			{
				BeginPaint(hwndDlg, &paint);
//				e=FillRect(paint.hdc, &paint.rcPaint, background);
				EndPaint(hwndDlg, &paint);
			}
			}
			break;

		case WM_COMMAND:
			switch (LOWORD(wParam))
			{
				case IDC_GENERATE:
					generate(TRUE);
					break;

				case IDC_DONE:
					EndDialog(hwndDlg, 1);
					break;

				case IDC_CANCEL:
					EndDialog(hwndDlg, 0);
					break;

				case IDC_SCREEN_FORMAT:
				case IDC_SPRITE_FORMAT:
				case IDC_RAW_FORMAT:
				case IDC_CHAR_FORMAT:
				case IDC_ATTRIBUTES:
					generate(TRUE);
					break;
			}
			break;

		case WM_VSCROLL:
		case WM_HSCROLL:
			if (wParam)
			{	
				int id = GetDlgCtrlID((HWND)lParam);
				if (id == IDC_WIDTH || id== IDC_HEIGHT || id == IDC_OFFSET)
					generate(TRUE);
			}
			break;
	}

return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
/*
int APIENTRY WinMain(HINSTANCE hInstance,
                     HINSTANCE hPrevInstance,
                     LPSTR     lpCmdLine,
                     int       nCmdShow)
{

	WNDCLASSEX clas;
	MSG msg;
	int style;
	RECT rect;

	InitCommonControls();

	clas.cbSize = sizeof(WNDCLASSEX);
	clas.style = CS_HREDRAW | CS_VREDRAW;
	clas.lpfnWndProc = WindowProc;
	clas.cbClsExtra = 0;
	clas.cbWndExtra = 0;
	clas.hInstance = hInstance;
	clas.hIcon = NULL;
	clas.hCursor = NULL;
	clas.hbrBackground = (HBRUSH)(COLOR_WINDOW+1);
	clas.lpszMenuName = NULL;
	clas.lpszClassName = zxgfx_class;
	clas.hIconSm = 0;
	RegisterClassEx(&clas);

	style = WS_CAPTION|WS_SYSMENU|WS_MAXIMIZEBOX|WS_MINIMIZEBOX|WS_VISIBLE;
	zxgfx_window = CreateWindowEx(0, zxgfx_class, "ZXGFX", style, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, NULL, NULL, hInstance, 0);
	zxgfx_dialog = CreateDialog(hInstance, (LPCTSTR)IDD_GFXDIALOG, zxgfx_window, DialogProc);
	GetWindowRect(zxgfx_dialog, &rect);
//	rect.right += 512;
//	rect.bottom += 512;
	AdjustWindowRectEx(&rect, style , FALSE, 0);
	SetWindowPos(zxgfx_window, NULL, 0,0, rect.right - rect.left, rect.bottom - rect.top, SWP_NOMOVE|SWP_NOZORDER);

	ShowWindow(zxgfx_dialog, SW_SHOWNORMAL);
	ShowWindow(zxgfx_window, nCmdShow);
	quit = 0;
	do
	{
		if (GetMessage(&msg, zxgfx_window, 0,0) < 0)
			break;

		if (!IsDialogMessage(zxgfx_dialog, &msg))
		{
			TranslateMessage(&msg);
			DispatchMessage(&msg);
		}

	} while (!quit);

	if (binary)
		free(binary);
	
	killbitmap();

return 0;
}
*/

unsigned char *code;

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
int gfx_dialog(int offset, int w, int h)
{
	int res;

	curr_width = w;
	curr_height = h;

	binary = code+offset;
	binary_size = 65536-offset;

	res = DialogBox(dis_instance, (LPCTSTR)IDD_GFXDIALOG, dis_window, GfxDialogProc);
	binary = NULL;

	if (res)
	{
		save_bmp(NULL);
	}

	killbitmap();

return res;
}

void gfx_auto(int offset, int w, int h, unsigned int flags, char *name)
{
	curr_width = w;
	curr_height = h;

	binary = code+offset;
	binary_size = 65536-offset;

	screen_format  	 = flags & GFX_SCREEN;
	sprite_format  	 = flags & GFX_SPRITE;
	char_format    	 = flags & GFX_CHAR;
	use_attributes 	 = flags & GFX_ATTR;

	generate(FALSE);
	
	save_bmp(name);

	killbitmap();
return;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static HBITMAP spec_screen=0;
static HDC spec_hdc = 0;
//static BITMAPINFO spec_screen_bmi;

static BITMAPINFO spec_screen_bmi=
{
	sizeof(BITMAPINFOHEADER),
	256,
	-192,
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
static void *spec_screen_bits;
unsigned int spec_screen_out[256*192];
static unsigned char *stored_borders;

static const unsigned int zx_colours[]={0x00000000, 0x000000ff, 0x00ff0000, 0x00ff00ff, 0x00ff00, 0x00ffff, 0xffff00, 0xffffff};

static HPEN zx_pens[8];

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void convert_screen(unsigned char *borders, unsigned char *screen, unsigned int *rgb, int flash)
{
	unsigned int *dst;
	int s, y, y0, y1;
	unsigned char *src;
	int x;
	unsigned char b;
	int px, py;
	unsigned int ink, paper;
	unsigned char col;

	stored_borders = borders;

	dst = spec_screen_out;

	for (s = 0; s < 3; s++)
	{
		for (y0 = 0; y0 < 8; y0++)
		{
			for (y1 = 0; y1 < 8; y1++)
			{
				assert(s*64+y1*8+y0 < 192);
				src = screen + (s*64+y1*8+y0)*32;

				for (x = 0; x < 32; x++)
				{
					unsigned char c = *src++;
					for (b = 0x80; b > 0; b>>=1)
					{
						if (c&b)
							*dst++ = 0x000000;
						else
							*dst++ = 0xffffff;
					}
				}
			}
		}
	}

	src = screen+((256*192)>>3);
	for (y = 0; y < 24; y++)
	{
		for (x = 0; x < 32; x++)
		{
			dst = spec_screen_out+y*8*256+x*8;
			col = *src++;
			ink = zx_colours[col&7];
			paper = zx_colours[(col>>3)&7];
			//bright = 64, flash = 128
			if (flash && (col&0x80))
			{
				unsigned int t;
				t = ink;
				ink = paper;
				paper = t;
			}
			for (py = 0; py < 8; py++)
			{
				for (px = 0; px < 8; px++)
				{
					if (!dst[px])
						dst[px] = ink;
					else
						dst[px] = paper;
				}
				dst+=256;
			}
		}
	}

//	memcpy(spec_screen_bits, spec_screen_out, 256*192*sizeof(unsigned int));
//	GdiFlush();//force bits to get into DC!

//	{
//	HDC wdc = GetDC(NULL);
//	BitBlt(wdc,0,0,256,192,spec_hdc,0,0,SRCCOPY);
//	ReleaseDC(NULL, wdc);
//	}

	InvalidateRect(emu_window, NULL, TRUE);
	UpdateWindow(emu_window);

return;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
static float f_scale = 1.0f;
static int bord_x=20, bord_y=20;
void set_screen_scale(float ss, int border_x, int border_y)
{
	f_scale = ss;
	bord_x = border_x;
	bord_y = border_y;
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void get_emu_screen_size(int *x, int *y)
{
	*x = 2*bord_x + (int)(f_scale * 256);
	*y = 2*bord_y + (int)(f_scale * 192);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void paint_screen(HDC hdc)
{
//	if (spec_screen && spec_hdc)
//		BitBlt(hdc,0,0,256,192,spec_hdc,0,0,SRCCOPY);
//		SelectObject(hdc, spec_screen);
	int y;
	HGDIOBJ open;

	open = SelectObject(hdc, zx_pens[stored_borders[0]]);

	for (y = 0; y < bord_y; y++)
	{
		SelectObject(hdc, zx_pens[stored_borders[y]]);
		MoveToEx(hdc, 0,y,NULL);
		LineTo(hdc, 256+2*bord_x, y);
	}
	for (; y < 192+bord_y; y++)
	{
		SelectObject(hdc, zx_pens[stored_borders[y]]);
		MoveToEx(hdc, 0,y,NULL);
		LineTo(hdc, bord_x,y);
		MoveToEx(hdc, 256+bord_x,y,NULL);
		LineTo(hdc, 256+2*bord_x,y);
	}
	for (; y < 192+2*bord_y; y++)
	{
		SelectObject(hdc, zx_pens[stored_borders[y]]);
		MoveToEx(hdc, 0,y,NULL);
		LineTo(hdc, 256+2*bord_x, y);
	}
	SelectObject(hdc, open);

	SetDIBitsToDevice(hdc, bord_x, bord_y, (int)(256*f_scale),(int)(192*f_scale), 0,0, 0,192, spec_screen_out, &spec_screen_bmi, DIB_RGB_COLORS);
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void create_screen()
{
	int x;

	/*
	spec_screen_bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
	spec_screen_bmi.bmiHeader.biWidth = 256;
	spec_screen_bmi.bmiHeader.biHeight = -192;
	spec_screen_bmi.bmiHeader.biPlanes = 1;
	spec_screen_bmi.bmiHeader.biBitCount = 32;
	spec_screen_bmi.bmiHeader.biCompression = BI_RGB;
	spec_screen_bmi.bmiHeader.biSizeImage = 0;
	spec_screen_bmi.bmiHeader.biXPelsPerMeter = 75;
	spec_screen_bmi.bmiHeader.biYPelsPerMeter = 75;
	spec_screen_bmi.bmiHeader.biClrUsed = 0;
	spec_screen_bmi.bmiHeader.biClrImportant = 0;
	*/
//	spec_hdc = CreateCompatibleDC(NULL);
//	spec_screen = CreateDIBSection(spec_hdc, &bmi, DIB_RGB_COLORS, &spec_screen_bits, NULL, 0);
//	assert(spec_screen);

	memset(spec_screen_out, 0, 256*192*sizeof(unsigned int));

	spec_screen=(HBITMAP)1;
	spec_hdc=(HDC)1;

	for (x = 0; x < 8; x++)
		zx_pens[x] = CreatePen(PS_SOLID, 0, ((zx_colours[x]&0xff)<<16)|((zx_colours[x]>>16)&0xff)|(zx_colours[x]&0xff00));
}

//----------------------------------------------------------------------------------------------------------
//
//----------------------------------------------------------------------------------------------------------
void kill_screen()
{
	int x;

//	if (spec_screen)
//		DeleteObject(spec_screen);
//	if (spec_hdc)
//		DeleteDC(spec_hdc);
	spec_screen = 0;
	spec_hdc = 0;

	for (x = 0; x < 8; x++)
		DeleteObject(zx_pens[x]);
}

