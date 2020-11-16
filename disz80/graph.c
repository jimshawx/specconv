//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

#include <windows.h>
#include "resource.h"

#include "graphviz\cgraph.h"
#include "graphviz\gvc.h"

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

#include "dbgmem.h"
#include "logger.h"
#include "trace.h"
#include "graph.h"
#include "daos.h"
#include "disview.h"
#include "dasm.h"

#define MARGIN_X 5
#define MARGIN_Y 5

typedef struct
{
	int maxwidth, maxheight;
} SIZEINFO;

static HMODULE cgraph_dll = NULL;
static HMODULE gvc_dll = NULL;

//static char graph_class[]="specconvGraph";
extern HINSTANCE dis_instance;
extern HWND dis_window;

int graph_init(void)
{
#ifdef _WIN64
	SetDllDirectory(".\\graphviz\\x64");
#else
	SetDllDirectory(".\\graphviz\\x86");
#endif

	cgraph_dll = LoadLibrary("cgraph.dll");
	gvc_dll = LoadLibrary("gvc.dll");
	
	GVC_t *gvc = gvContext();
	elog("[GVC] version %s\n", gvcVersion(gvc));
	//elog("[GVC] %s\n", gvcBuildDate(gvc));
	//doesn't seem any way of telling how much is here
	//char **info = gvcInfo(gvc);
	//while (*info != NULL && *info != (char *)-1)
	//	elog("[GVC]\t%s\n", *info++);
	gvFreeContext(gvc);

	//WNDCLASSEX clas;
	//clas.cbSize = sizeof(WNDCLASSEX);
	//clas.style = CS_HREDRAW | CS_VREDRAW | CS_OWNDC;
	//clas.lpfnWndProc = DefWindowProc;
	//clas.cbClsExtra = 0;
	//clas.cbWndExtra = 0;
	//clas.hInstance = dis_instance;
	//clas.hIcon = NULL;
	//clas.hCursor = NULL;
	//clas.hbrBackground = GetSysColorBrush(COLOR_3DFACE);
	//clas.lpszMenuName = NULL;
	//clas.lpszClassName = graph_class;
	//clas.hIconSm = 0;
	//RegisterClassEx(&clas);

	return cgraph_dll == NULL || gvc_dll == NULL;
}

void graph_shutdown(void)
{
	if (gvc_dll)
		FreeLibrary(gvc_dll);
	if (cgraph_dll)
		FreeLibrary(cgraph_dll);
}

void graphtest()
{
	//can't use the built-in because then the gchart.dll cannot be delay-loaded.
	struct Agdesc_s strictdirected = { 1, 1, 0, 1 };

	Agraph_t *g;
	g = agopen("G", strictdirected, NULL);

	Agnode_t *n0, *n1, *n2, *n3, *n4;
	n0 = agnode(g, "n0", TRUE);
	n1 = agnode(g, "n1", TRUE);
	n2 = agnode(g, "n2", TRUE);
	n3 = agnode(g, "n3", TRUE);
	n4 = agnode(g, "n4", TRUE);

	Agedge_t *e0, *e1, *e2, *e3, *e4, *e5;
	e0 = agedge(g, n0, n1, "e0", TRUE);
	e1 = agedge(g, n1, n2, "e1", TRUE);
	e2 = agedge(g, n2, n3, "e2", TRUE);
	e3 = agedge(g, n2, n4, "e3", TRUE);
	e4 = agedge(g, n4, n0, "e3", TRUE);
	e5 = agedge(g, n1, n3, "e5", TRUE);

	agattr(g, AGRAPH, "splines", "polyline");
	agattr(g, AGNODE, "shape", "box");

	Agsym_t *w, *h;
	w = agattr(g, AGNODE, "width", "1.0");
	h = agattr(g, AGNODE, "height", "1.0");
	agxset(n4, w, "0.2");
	agxset(n4, h, "0.3");

	GVC_t *gvc;
	gvc = gvContext();

	int err;
	err = gvLayout(gvc, g, "dot");
	err = gvRenderFilename(gvc, g, "dot", "gv.txt");
	err = gvRenderFilename(gvc, g, "png", "gv.png");
	assert(err == 0);

	char *graph=NULL; unsigned int length;
	err = gvRenderData(gvc, g, "dot", &graph, &length);
	if (graph)
	{
		elog("%s", graph);
		gvFreeRenderData(graph);
	}
	gvFreeLayout(gvc, g);

	gvFreeContext(gvc);

	agclose(g);

	return;
}

char **tok(char *s)
{
	static char *bits[100];
	static char dup[2000];
	strcpy_s(dup, 2000, s);
	char *context;
	int idx = 0;
	bits[idx] = strtok_s(dup, " ,", &context);
	while (bits[idx] != NULL && idx < 100)
		bits[++idx] = strtok_s(NULL, " ,", &context);
	bits[++idx] = NULL;
	return bits;
}

static INT_PTR CALLBACK GraphDlgProc(HWND hwndDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
	SIZEINFO *s = (SIZEINFO *)GetWindowLongPtr(hwndDlg, GWLP_USERDATA);
	if (s)
	{
		elog("%d,%d\n", s->maxwidth, s->maxheight);
	}
	else
	{
		elog("no window data\n");
	}

	switch (message)
	{
		case WM_INITDIALOG:
		{
			/*HBITMAP bitmap = CreateBitmap(32, 32, 1, 32, NULL);
			SendDlgItemMessage(hwndDlg, IDC_GRAPHPIC, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);*/

			SCROLLBARINFO sbi = { 0 };
			sbi.cbSize = sizeof sbi;
			GetScrollBarInfo(hwndDlg, OBJID_HSCROLL, &sbi);
			SCROLLINFO si = { 0 };
			si.cbSize = sizeof si;
			si.fMask = SIF_ALL;
			GetScrollInfo(hwndDlg, SB_HORZ, &si);
			return 0;
		}
		case WM_ERASEBKGND:
			return 1;

		case WM_CTLCOLORSTATIC:
		{
			char name[10];
			RealGetWindowClass((HWND)lParam, name, 10);
			if (strcmp(name, "Edit")==0)
				return (INT_PTR)GetStockObject(WHITE_BRUSH);
			return (INT_PTR)GetStockObject(DKGRAY_BRUSH);
		}
		//case WM_COMMAND:
		//	if (LOWORD(wParam) == IDOK || LOWORD(wParam) == IDCANCEL)
		//	{
		//		DestroyWindow(hwndDlg);
		//		PostQuitMessage(LOWORD(wParam) - 1);
		//		return (INT_PTR)TRUE;
		//	}
		//	break;
		//case WM_PAINT:
		//{
		//	PAINTSTRUCT paint = { 0 };
		//	int e;
		//	paint.hdc = (HDC)wParam;
		//	e;
		//	if (GetUpdateRect(hwndDlg, &paint.rcPaint, TRUE))
		//	{
		//		BeginPaint(hwndDlg, &paint);
		//		/*MoveToEx(paint.hdc, paint.rcPaint.left, paint.rcPaint.top, NULL);
		//		LineTo(paint.hdc, paint.rcPaint.right, paint.rcPaint.bottom);*/
		//		EndPaint(hwndDlg, &paint);
		//	}
		//}
		//break;

		case WM_SIZING:
			if (s && s->maxwidth != 0 && s->maxheight != 0)
			{
				RECT *r = (RECT *)lParam;
				elog("s (%d,%d)-(%d,%d)\n", r->left, r->top, r->right, r->bottom);
				if (r->right - r->left > s->maxwidth)
					r->right = r->left + s->maxwidth;
				if (r->bottom - r->top > s->maxheight)
					r->bottom = r->top + s->maxheight;
				SetWindowPos(hwndDlg, NULL, 0, 0, r->right - r->left, r->bottom - r->top, SWP_NOZORDER | SWP_NOMOVE);
			}
			break;

		case WM_CLOSE:
			free(s);
			EndDialog(hwndDlg, 0);
			return 0;
	}
	return (INT_PTR)FALSE;
}

static int nc(const void *s0, const void *s1)
{
	BRANCH_NODE *bs0 = *(BRANCH_NODE **)s0;
	BRANCH_NODE *bs1 = *(BRANCH_NODE **)s1;
	return (int)bs0->start - (int)bs1->start;
}

void graph_nodes(BRANCH_NODE **branches, int node_idx)
{
	BRANCH_NODE **sorter = malloc(node_idx * sizeof * sorter);
	if (sorter == NULL) return;

	elog("graphing...");

	for (int i = 0; i < node_idx; i++)
		sorter[i] = branches[i];
	qsort(sorter, node_idx, sizeof *sorter, nc);

	struct Agdesc_s strictdirected = { 1, 1, 0, 1 };

	Agraph_t *g;
	g = agopen("G", strictdirected, NULL);

	//graph attributes
	Agsym_t *bb = agattr(g, AGRAPH, "bb", "0,0,0,0");
	agattr(g, AGRAPH, "splines", "polyline");
	agattr(g, AGNODE, "shape", "box");

	//node attrbiutes
	Agsym_t *w = agattr(g, AGNODE, "width", "1.0");
	Agsym_t *h = agattr(g, AGNODE, "height", "1.0");
	Agsym_t *id = agattr(g, AGNODE, "id", "-1");
	Agsym_t *pos = agattr(g, AGNODE, "pos", "0,0");

	//edge attributes
	Agsym_t *epos = agattr(g, AGEDGE, "pos", "0,0");

	Agnode_t **node = malloc(node_idx * sizeof * node);
	for (int i = 0; i < node_idx; i++)
	{
		char tmp[1000];
		
		sprintf_s(tmp, 1000, "%s",  pc_to_label(sorter[i]->start,0,0));
		node[i] = agnode(g, tmp, TRUE);
		
		sprintf_s(tmp, 1000, "%d", i);
		agxset(node[i], id, tmp);

		sorter[i]->node = node[i];
	}

	int n_edges = 0;
	for (int i = 0; i < node_idx; i++)
		n_edges += !!sorter[i]->nottaken + !!sorter[i]->taken;

	Agedge_t **edges = malloc(sizeof *edges * n_edges), **edge = edges;
	if (edges == NULL) return;

	SIZEINFO *sizeinf = calloc(1, sizeof * sizeinf);
	HWND window = CreateDialog(dis_instance, (LPCTSTR)IDD_GRAPH, dis_window, GraphDlgProc);
	SetWindowLongPtr(window, GWLP_USERDATA, (LONG_PTR)sizeinf);

	LOGFONT consolas = { 0 };
	consolas.lfHeight = -11;
	consolas.lfWeight = FW_NORMAL;
	consolas.lfCharSet = ANSI_CHARSET;
	consolas.lfOutPrecision = OUT_DEFAULT_PRECIS;
	consolas.lfClipPrecision = CLIP_DEFAULT_PRECIS;
	consolas.lfQuality = DEFAULT_QUALITY;
	consolas.lfPitchAndFamily = FIXED_PITCH;
	strcpy_s(consolas.lfFaceName, 32, "Consolas");
	HFONT font = CreateFontIndirect(&consolas);
	SendMessage(window, WM_SETFONT, (WPARAM)font, TRUE);

	HDC edc = GetDC(NULL);

	HFONT of = SelectObject(edc, font);

	char *test = "0123456780123456780123467801234567890123456789";
	SIZE size;
	GetTextExtentPoint32(edc, test, (int)strlen(test), &size);
	elog("log %dx%d\n", size.cx, size.cy);
	LPtoDP(edc, (POINT *)&size, 1);
	elog("dev %dx%d\n", size.cx, size.cy);
	SelectObject(edc, of);
	UINT dpi = GetDpiForWindow(window);

	HWND tmp = CreateWindowEx(0, "Edit", "", WS_CHILD | ES_MULTILINE | ES_READONLY, 0, 0, 100, 100, window, NULL, dis_instance, 0);
	SendMessage(tmp, WM_SETTEXT, 0, "1\r\n2\r\n");
	int i0 = SendMessage(tmp, EM_POSFROMCHAR, 0, 0);
	int i1 = SendMessage(tmp, EM_POSFROMCHAR, 1, 0);
	int i2 = SendMessage(tmp, EM_POSFROMCHAR, 2, 0);
	int i3 = SendMessage(tmp, EM_POSFROMCHAR, 3, 0);
	int i4 = SendMessage(tmp, EM_POSFROMCHAR, 4, 0);
	int i5 = SendMessage(tmp, EM_POSFROMCHAR, 5, 0);
	elog("%08X\n", i0);
	elog("%08X\n", i1);
	elog("%08X\n", i2);
	elog("%08X\n", i3);
	elog("%08X\n", i4);
	elog("%08X\n", i5);
	POINT tx;
	tx.x = 0; tx.y = HIWORD(SendMessage(tmp, EM_POSFROMCHAR, 3, 0)) - HIWORD(SendMessage(tmp, EM_POSFROMCHAR, 0, 0));
	DPtoLP(edc, &tx, 1);
	int dcy = tx.y - size.cy;//this is the line spacing
	size.cy = tx.y;
	DestroyWindow(tmp);
	ReleaseDC(NULL, edc);
	elog("dcy %d (%d-%d)\n", dcy, tx.y, 0);


	for (int i = 0; i < node_idx; i++)
	{
		static char asm[1000000];
		char *t = asm;
		unsigned int pc = sorter[i]->start;
		int n_lines = 0;
		do
		{
			DASM_RES res;
			int sz;
			sz = DAsmEx((unsigned short)pc, &res);
			t += sprintf_s(t, asm - t + 1000000, "%04X %s\r\n", pc, res.instr);
			pc += sz;
			n_lines++;
		} while (pc < sorter[i]->end);

		sorter[i]->edit = CreateWindowEx(WS_EX_TOPMOST, "Edit", "", WS_CHILD | ES_MULTILINE | ES_READONLY, 0, 0, size.cx, (2+n_lines) * size.cy, window, NULL, dis_instance, 0);
		SendMessage(sorter[i]->edit, WM_SETFONT, (WPARAM)font, FALSE);
		SendMessage(sorter[i]->edit, WM_SETTEXT, 0, (LPARAM)asm);
		/*
		agxset(sorter[i]->node, w, "1.0");
		char height[20];
		sprintf_s(height, 20, "%9.4f", 0.32 + 0.3 * (double)(sorter[i]->end - sorter[i]->start) / 2.0);
		//elog("%04X %d %s\n", sorter[i]->start, sorter[i]->end - sorter[i]->start,height);
		agxset(sorter[i]->node, h, height);
		*/
		float sx = (float)size.cx / (float)dpi;
		//POINT pcx; pcx.x = 0; pcx.y = 2 * dcy;
		//DPtoLP(edc, &pcx, 1);
		float sy = (float)(size.cy * (n_lines+2)) / (float)dpi;
		char dim[20];
		sprintf_s(dim, 20, "%9.4f", sx);
		elog("%sx", dim);
		agxset(sorter[i]->node, w, dim);
		sprintf_s(dim, 20, "%9.4f", sy);
		elog("%s\n", dim);
		agxset(sorter[i]->node, h, dim);

		if (sorter[i]->nottaken)
			*edge++ = agedge(g, sorter[i]->node, sorter[i]->nottaken->node, "", TRUE);
		if (sorter[i]->taken)
			*edge++ = agedge(g, sorter[i]->node, sorter[i]->taken->node, "", TRUE);
	}

	GVC_t *gvc;
	gvc = gvContext();

	int err;
	err = gvLayout(gvc, g, "dot");
	
	char fname[MAX_PATH];
	
	sprintf_s(fname, MAX_PATH, "gv%04X.txt", sorter[0]->start);
	err = gvRenderFilename(gvc, g, "dot", fname);

	sprintf_s(fname, MAX_PATH, "gv%04X.png", sorter[0]->start);
	err = gvRenderFilename(gvc, g, "png", fname);

	char *graph = NULL; unsigned int length;
	err = gvRenderData(gvc, g, "dot", &graph, &length);
	if (graph)
	{
		OutputDebugString(graph);
		OutputDebugString("\n");
		gvFreeRenderData(graph);
	}
	gvFreeLayout(gvc, g);

	//width and height are in inches (72 points), everything else is in points
	//node position is the middle of the box

	elog("graph\n");
	elog("%s\n", agxget(g, bb));

	int boxw, boxh;
	char **bbox = tok(agxget(g, bb));
	boxw = (int)ceil(atof(bbox[2])) + 2 * MARGIN_X + GetSystemMetrics(SM_CXVSCROLL);
	boxh = (int)ceil(atof(bbox[3])) + 2 * MARGIN_Y + GetSystemMetrics(SM_CYHSCROLL);
	SendMessage(window, WM_SIZE, SIZE_RESTORED, (boxh << 16) | boxw);

	sizeinf->maxwidth = boxw;
	sizeinf->maxheight = boxh;

	HDC hdc = CreateCompatibleDC(NULL);
	
	int e3 = SetGraphicsMode(hdc, GM_ADVANCED);
	XFORM pxf = { 0 };
	pxf.eM11 = 1.0f;
	pxf.eM22 = -1.0f;
	pxf.eDx = 0.0f;
	pxf.eDy = (float)boxh;
	BOOL ew = SetWorldTransform(hdc, &pxf);
	
	//HBITMAP bitmap = CreateCompatibleBitmap(GetDC(NULL), boxw, boxh);
	HBITMAP bitmap = CreateCompatibleBitmap(hdc, boxw, boxh);
	HBITMAP obm = SelectObject(hdc, bitmap);

	BITMAP bmp;
	GetObject(bitmap, sizeof(BITMAP), (LPSTR)&bmp);

	//HWND window = CreateDialog(NULL, 1000, NULL, DlgProc);
	//HWND window = CreateWindowEx(0, graph_class, "Graph", WS_CAPTION | WS_SYSMENU | WS_MINIMIZEBOX | WS_VISIBLE | WS_SIZEBOX, CW_USEDEFAULT, CW_USEDEFAULT, boxw, boxh, NULL, NULL, dis_instance, 0);
	//HWND pic = CreateWindowEx(0, "STATIC", "Graph", WS_VISIBLE | WS_CHILD | SS_BITMAP, 0, 0, boxw, boxh, window, NULL, dis_instance, 0);

	SendDlgItemMessage(window, IDC_GRAPHPIC, WM_SIZE, SIZE_RESTORED, (boxh << 16) | boxw);
	//SendDlgItemMessage(window, IDC_GRAPHPIC, WM_SHOWWINDOW, 0,0);

	
	HBRUSH pen = SelectObject(hdc, GetStockObject(DC_PEN));
	HBRUSH brush = SelectObject(hdc, GetStockObject(DC_BRUSH));

	SetDCPenColor(hdc, RGB(0xff, 0xff, 0xff));
	SetDCBrushColor(hdc, RGB(0xff, 00, 00));

	elog("nodes %d\n", node_idx);
	for (int i = 0; i < node_idx; i++)
	{
		Agnode_t *n = sorter[i]->node;
		double width = atof(agxget(n, w))*72.0;
		double height = atof(agxget(n, h))*72.0;
		char *p = agxget(n, pos);
		char *idp = agxget(n, id);
		elog(" %s %s %fx%f\n", idp, p, width, height);

		char **ppos = tok(p);
		double x = atof(ppos[0]);
		double y = atof(ppos[1]);
		x -= width * 0.5;
		y -= height * 0.5;
		x = floor(x);
		y = floor(y);
		width = ceil(width);
		height = ceil(height);
		elog("(%d,%d)-(%d,%d)\n", (int)x, (int)y, (int)(x + width), (int)(y + height));

		BOOL re = Rectangle(hdc, MARGIN_X+(int)x, MARGIN_Y + (int)y, MARGIN_X + (int)(x + width), MARGIN_Y + (int)(y + height));

		MoveWindow(sorter[i]->edit, 5+MARGIN_X + (int)x, boxh-(int)height-(int)y - 2*MARGIN_Y - GetSystemMetrics(SM_CYHSCROLL), (int)width, (int)height, TRUE);
		ShowWindow(sorter[i]->edit, SW_SHOW);
	}

	//HDC wdc = GetDC(window);
	HDC wdc = hdc;
	elog("edges %d\n", n_edges);
	edge = edges;
	for (int i = 0; i < n_edges; i++)
	{
		char *p = agxget(*edge++, epos);
		//elog("%s\n", p);
		char **pp = tok(p);
		elog("(%d,%d)->", atol(pp[3]), atol(pp[4]));
		MoveToEx(wdc, MARGIN_X + atol(pp[3]), MARGIN_Y + atol(pp[4]), NULL);
		int j = 5;
		while (pp[j])
		{
			elog("(%d,%d)->", atol(pp[j]), atol(pp[j+1]));
			LineTo(wdc, MARGIN_X + atol(pp[j]), MARGIN_Y + atol(pp[j + 1]));
			j += 2;
		}
		LineTo(wdc, MARGIN_X + atol(pp[1]), MARGIN_Y + atol(pp[2]));
		elog("(%d,%d)\n", atol(pp[1]), atol(pp[2]));
	}

	//ReleaseDC(window, wdc);

	ShowWindow(window, SW_SHOWNORMAL);

	SelectObject(hdc, obm);
	SelectObject(hdc, pen);
	SelectObject(hdc, brush);

	LRESULT er2r = SendDlgItemMessage(window, IDC_GRAPHPIC, STM_SETIMAGE, IMAGE_BITMAP, (LPARAM)bitmap);
	//elog("err %u %08X\n", er2r, er2r);
	BOOL be = InvalidateRect(window, NULL, TRUE);

	//DeleteDC(hdc);
	//DeleteObject(bitmap);

	gvFreeContext(gvc);

	agclose(g);

	free(edges);
	free(node);
	free(sorter);

	elog("done\n");
}
