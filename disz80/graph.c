#include <windows.h>
#include "graphviz\cgraph.h"
#include "graphviz\gvc.h"

int graph()
{
#ifdef _WIN64
	SetDllDirectory("c:\\source\\specconv\\disz80\\graphviz\\x64");
#else
	SetDllDirectory("c:\\source\\specconv\\disz80\\graphviz\\x86");
#endif

	HMODULE cgraph_dll = LoadLibrary("cgraph.dll");
	HMODULE gvc_dll = LoadLibrary("gvc.dll");

	if (cgraph_dll == NULL || gvc_dll == NULL) return -1;

	//CGRAPH_API Agraph_t *agopen(char *name, Agdesc_t desc, Agdisc_t * disc);
	Agraph_t *(*agopen)(char *name, Agdesc_t desc, Agdisc_t * disc) = (Agraph_t *(*)(char *name, Agdesc_t desc, Agdisc_t * disc))GetProcAddress(cgraph_dll, "agopen");
	//CGRAPH_API Agnode_t *agnode(Agraph_t * g, char *name, int createflag);
	Agnode_t *(*agnode)(Agraph_t * g, char *name, int createflag) = (Agnode_t *(*)(Agraph_t * g, char *name, int createflag))GetProcAddress(cgraph_dll, "agnode");
	//CGRAPH_API Agedge_t *agedge(Agraph_t * g, Agnode_t * t, Agnode_t * h, char *name, int createflag);
	Agedge_t *(*agedge)(Agraph_t * g, Agnode_t * t, Agnode_t * h, char *name, int createflag) = (Agedge_t * (*)(Agraph_t * g, Agnode_t * t, Agnode_t * h, char *name, int createflag))GetProcAddress(cgraph_dll, "agedge");
	//CGRAPH_API Agsym_t *agattr(Agraph_t * g, int kind, char *name, char *value);
	Agsym_t *(*agattr)(Agraph_t * g, int kind, char *name, char *value) = (Agsym_t * (*)(Agraph_t * g, int kind, char *name, char *value))GetProcAddress(cgraph_dll, "agattr");
	//CGRAPH_API int agxset(void *obj, Agsym_t * sym, char *value);
	int (*agxset)(void *obj, Agsym_t * sym, char *value) = (int (*)(void *obj, Agsym_t * sym, char *value))GetProcAddress(cgraph_dll, "agxset");
	//CGRAPH_API int agclose(Agraph_t * g);
	int (*agclose)(Agraph_t * g) = (int (*)(Agraph_t * g))GetProcAddress(cgraph_dll, "agclose");

	//extern GVC_t *gvContext(void);
	GVC_t *(*gvContext)(void) = (GVC_t *(*)(void))GetProcAddress(gvc_dll, "gvContext");
	//extern int gvLayout(GVC_t *gvc, graph_t *g, const char *engine);
	int (*gvLayout)(GVC_t * gvc, graph_t * g, const char *engine) = (int (*)(GVC_t * gvc, graph_t * g, const char *engine))GetProcAddress(gvc_dll, "gvLayout");
	//extern int gvRenderFilename(GVC_t *gvc, graph_t *g, const char *format, const char *filename);
	int (*gvRenderFilename)(GVC_t * gvc, graph_t * g, const char *format, const char *filename) = (int (*)(GVC_t * gvc, graph_t * g, const char *format, const char *filename))GetProcAddress(gvc_dll, "gvRenderFilename");
	//extern int gvRenderData(GVC_t *gvc, graph_t *g, const char *format, char **result, unsigned int *length);
	int (*gvRenderData)(GVC_t * gvc, graph_t * g, const char *format, char **result, unsigned int *length) = (int (*)(GVC_t * gvc, graph_t * g, const char *format, char **result, unsigned int *length))GetProcAddress(gvc_dll, "gvRenderData");
	//extern void gvFreeRenderData (char* data);
	void (*gvFreeRenderData)(char *data) = (void (*)(char *data))GetProcAddress(gvc_dll, "gvFreeRenderData");
	//extern int gvFreeLayout(GVC_t *gvc, graph_t *g);
	int (*gvFreeLayout)(GVC_t * gvc, graph_t * g) = (int (*)(GVC_t * gvc, graph_t * g))GetProcAddress(gvc_dll, "gvFreeLayout");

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

	char *graph=NULL; unsigned int length;
	err = gvRenderData(gvc, g, "dot", &graph, &length);
	MessageBox(NULL, graph, "Hello", MB_OK);
	if (graph)
		gvFreeRenderData(graph);

	gvFreeLayout(gvc, g);

	agclose(g);

	return 0;
}
