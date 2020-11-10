//---------------------------------------------------------------------------------------
// (C) Copyright 2004 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>
#include <assert.h>
#include <stdio.h>

#include "logger.h"
#include "daos.h"
#include "disview.h"
#include "emu.h"
#include "dasm.h"
#include "trace.h"
#include "coverage.h"
#include "labels.h"

typedef struct BRANCH_NODE
{
	unsigned short start;	//start of this block
	unsigned short ret;		//address of the ending ret instruction
	unsigned int end;		//one past the end of the block so (start,end] is the block

	unsigned short from;	//address of the branch/jump instruction
	unsigned short to;		//target of the branch/jump

	struct BRANCH_NODE *taken;
	struct BRANCH_NODE *nottaken;

	BRANCH_TYPE branchtype;	//type af branch taken to get here
	char visited;

} BRANCH_NODE;

static BRANCH_NODE *nodes[65536];
static int node_idx;


static int nc(const void *s0, const void *s1)
{
	BRANCH_NODE *bs0 = *(BRANCH_NODE **)s0;
	BRANCH_NODE *bs1 = *(BRANCH_NODE **)s1;
	return (int)bs0->start - (int)bs1->start;
}

int dump_nodes_ok = 0;
static void dump_nodes(void)
{
	DASM_RES res;

	if (!dump_nodes_ok)
		return;

	static BRANCH_NODE *sorter[65536];
	for (int i = 0; i < node_idx; i++)
		sorter[i] = nodes[i];
	qsort(sorter, node_idx, sizeof(BRANCH_NODE *), nc);

	elog("nodes\n");
	for (int i = 0; i < node_idx; i++)
	{
		BRANCH_NODE *n = sorter[i];
		elog("--- %s %04X->%04X\n", n->branchtype == BT_CALL?"SUB":"", n->start, n->end);
		unsigned int pc = n->start;
		do
		{
			int size = DAsmEx((unsigned short)pc, &res);
			//elog("%04X %-20s %s\n", pc, pc_to_label(pc, 0, 0), res.instr);
			elog("%04X %s\n", pc, res.instr);
			pc += size;
		} while (pc < n->end);
		if (n->taken) elog("-> %04X \n", n->taken->start);
		if (n->nottaken)elog("fall through -> %04X\n", n->nottaken->start);
	}
	elog("\n");
}

static BRANCH_NODE *new_node(int start, BRANCH_TYPE branchtype)
{
	if (start > 65535 || start < 0)
		return NULL;

	//don't bother tracing into the ROM
	//if (start < 16384)
	//	return NULL;

	for (int i = 0; i < node_idx; i++)
	{
		if (start == nodes[i]->start)
		{
			nodes[i]->visited = 1;
			if (branchtype > nodes[i]->branchtype)
				nodes[i]->branchtype = branchtype;

			return nodes[i];
		}
	}

	BRANCH_NODE *c = calloc(1, sizeof * c);
	assert(c);
	c->start = (unsigned short)start;
	c->branchtype = branchtype;
	nodes[node_idx++] = c;
	return c;
}

static void trace(BRANCH_NODE *curr, int depth);

void start_pc_trace(unsigned short pc)
{
	elog("tracing...\n");
	memset(nodes, 0, sizeof nodes);
	node_idx = 0;

	trace(new_node(pc, BT_FALLTHROUGH), 0);

	elog("found %d blocks...fixing overlaps...", node_idx);

	//some of the blocks will overlap, where we have jumped into an existing block but not at the top.
	//split those blocks and link everything up
	//elog("\n");

	static BRANCH_NODE *sorter[65536];
	for (int i = 0; i < node_idx; i++)
		sorter[i] = nodes[i];
	qsort(sorter, node_idx, sizeof(BRANCH_NODE *), nc);
	//for (int i = 0; i < node_idx; i++)
	//	elog("%04X->%04X\n", sorter[i]->start, sorter[i]->end);
	//elog("\n");
	//BRANCH_NODE **sorter = nodes;

	BRANCH_NODE *curr, *over;
	char dirty;
	do
	{
		dirty = 0;
		for (int i = 0; i < node_idx; i++)
		{
			curr = sorter[i];

			for (int j = i + 1; j < node_idx; j++)
			{
				over = sorter[j];

				//early out (only works if sorted)
				if (curr->end < curr->start) break;

				if (over->start >= curr->start && over->start < curr->end)
				{
					//the blocks overlap
					//elog("%u->%u overlaps with %u->%u\n", curr->start, curr->end, over->start, over->end);

					//shrink curr to only go as far as the start of overlapping block
					curr->end = over->start;

					//clear out its jumps/calls/ret/end
					//the taken/nottaken branches from overlapping block will be the same
					curr->ret = 0;//doesn't finish with a ret/jump/call
					curr->from = 0;
					curr->to = 0;

					//point it at the overlapping block on the nottaken path
					curr->nottaken = over;
					curr->taken = NULL;

					//elog("resolved %u->%u , %u->%u\n\n", curr->start, curr->end, over->start, over->end);

					//restart the process
					//dirty = 1;
					//break;
				}
			}
			//if (dirty) break;
		}
	} while (dirty);

	dump_nodes();

	elog("saving %d...", node_idx);

	//now the nodes contain all the code
	//with those marked as branchtype == CALL as subroutines
	bulk_insert_begin();

	for (int i = 0; i < node_idx; i++)
	{
		ZX_TYPE zxt = { 0 };
		zxt.type = CODE;
		zxt.address = nodes[i]->start;
		zxt.size = nodes[i]->end - nodes[i]->start;
		zxt.source = SR_PCTRACE;
		if (zxt.address >= 16384)
			make_code_with_size(zxt.source, zxt.address, zxt.size);

		if (nodes[i]->branchtype != BT_FALLTHROUGH)
		{
			char name[100];
			if (nodes[i]->branchtype == BT_CALL)
				format_label(name, 100, nodes[i]->start, LBL_SUB);
			else
				format_label(name, 100, nodes[i]->start, LBL_JUMP);

			ZX_LABEL zxl = { 0 };
			zxl.address = nodes[i]->start;
			zxl.name = name;
			zxl.source = SR_PCTRACE;
			zxl.type = label_type_from_branch_type(nodes[i]->branchtype);
			if (zxl.address >= 16384)
				make_label(zxl.name, zxl.source, zxl.address, zxl.type);
		}
	}

	bulk_insert_end();

	while (--node_idx >= 0)
	{
		free(nodes[node_idx]);
		nodes[node_idx] = NULL;
	}

	elog("done!\n");
}

static void trace(BRANCH_NODE *curr, int depth)
{
	if (curr == NULL) return;
	if (curr->visited) return;
	if (depth > 200) { elog("[TRACE] too deep!\n"); curr->end = curr->start + 1; return; }

	static char disasm[256];
	M_TYPE type;//extended code
	int target;//target of jump/call

	int pc = curr->start;

	do
	{
		unsigned char ins = peek_fast((unsigned short)pc);

		// returns - if we hit a return, that's the end of the block

		if ((ins == 0xC9) || // ret C9 (201)
			(ins == 0xED && peek_fast((unsigned short)(pc + 1)) == 0x4D) || //reti ED 4D (237 77)
			(ins == 0xED && peek_fast((unsigned short)(pc + 1)) == 0x45))   //retn ED 45 (237 69)
		{
			curr->ret = (unsigned short)pc;
			curr->end = pc + 1 + (ins == 0xED);
			return;
		}

		// dead ends - if we hit a jump where the address is computed, that's a dead end

		if ((ins == 0xE9) || // jp (hl) E9 (223)
			((ins == 0xDD || ins == 0xFD) && peek_fast((unsigned short)(pc + 1)) == 0xE9))// jp (ix) DD E9 (221 223) or jp (iy) FD E9 (237 223),
		{
			curr->end = pc + 1 + (ins == 0xDD || ins == 0xFD);
			return;
		}

		int size = DAsm(disasm, (unsigned short)pc, &type, &target);

		pc += size;

		switch (type)
		{
			case M_CDST: //jump abs
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)target;
				curr->end = pc;

				curr->taken = new_node(target, BT_JP);
				trace(curr->taken, depth+1);

				//if it's an unconditional jump (jp NN, C3 (195)) don't follow the drop through case
				if (peek_fast((unsigned short)(pc - size)) != 0xC3)
				{
					curr->nottaken = new_node(pc, BT_FALLTHROUGH);
					trace(curr->nottaken, depth+1);
				}

				return;

			case M_CDSTR: //jump rel
				//care, because pc+target can wrap over the end of memory
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)target;
				curr->end = pc;

				curr->taken = new_node(target, BT_JR);
				trace(curr->taken, depth+1);

				//if it's an unconditional jump (jr NN, 18 (24)) don't follow the drop through case
				if (peek_fast((unsigned short)(pc - size)) != 0x18)
				{
					curr->nottaken = new_node(pc, BT_FALLTHROUGH);
					trace(curr->nottaken, depth + 1);
				}

				return;

			case M_CDSTS: //call abs
				curr->from = (unsigned short)(pc - size);
				curr->to = (unsigned short)target;
				curr->end = pc;

				curr->taken = new_node(target, BT_CALL);
				trace(curr->taken, depth+1);

				curr->nottaken = new_node(pc, BT_FALLTHROUGH);
				trace(curr->nottaken, depth+1);

				return;
		}

	} while (pc < 65536);

	//wrapped around the end of memory
	curr->end = 65536;

	//pc should not drop off the end of RAM...
}
