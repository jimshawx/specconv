//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

#include <windows.h>
#include "graphviz\cgraph.h"
#include "graphviz\gvc.h"

#include <stdlib.h>
#include <stdio.h>

#include "dbgmem.h"
#include "logger.h"
#include "trace.h"
#include "graph.h"
#include "daos.h"
#include "disview.h"

static HMODULE cgraph_dll = NULL;
static HMODULE gvc_dll = NULL;

int graph_init(void)
{
#ifdef _WIN64
	SetDllDirectory(".\\graphviz\\x64");
#else
	SetDllDirectory(".\\graphviz\\x86");
#endif

	cgraph_dll = LoadLibrary("cgraph.dll");
	gvc_dll = LoadLibrary("gvc.dll");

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

	for (int i = 0; i < node_idx; i++)
		sorter[i] = branches[i];
	qsort(sorter, node_idx, sizeof(BRANCH_NODE *), nc);

	struct Agdesc_s strictdirected = { 1, 1, 0, 1 };

	Agraph_t *g;
	g = agopen("G", strictdirected, NULL);

	Agnode_t **node = malloc(node_idx * sizeof * node);
	for (int i = 0; i < node_idx; i++)
	{
		char tmp[1000];
		sprintf_s(tmp, 1000, "%s",  pc_to_label(sorter[i]->start,0,0));
		node[i] = agnode(g, tmp, TRUE);

		sorter[i]->node = node[i];
	}

	Agsym_t *w, *h;
	w = agattr(g, AGNODE, "width", "1.0");
	h = agattr(g, AGNODE, "height", "1.0");

	for (int i = 0; i < node_idx; i++)
	{
		agxset(sorter[i]->node, w, "1.0");
		char height[10];
		sprintf_s(height, 10, "%9.4f", 0.02 + (double)(sorter[i]->end - sorter[i]->start) / 75.0);
		agxset(sorter[i]->node, h, height);

		if (sorter[i]->nottaken)
			agedge(g, sorter[i]->node, sorter[i]->nottaken->node, "", TRUE);
		if (sorter[i]->taken)
			agedge(g, sorter[i]->node, sorter[i]->taken->node, "", TRUE);
	}

	agattr(g, AGRAPH, "splines", "polyline");
	agattr(g, AGNODE, "shape", "box");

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
		gvFreeRenderData(graph);
	gvFreeLayout(gvc, g);

	gvFreeContext(gvc);

	agclose(g);

	free(node);
	free(sorter);
}
