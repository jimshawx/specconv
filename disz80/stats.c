//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
#include <string.h>

#include "stats.h"
#include "dbgmem.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
int code_stats[7][256];
int coverage[65536];
unsigned short pc_track[512];
int pc_track_pos=0;

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void do_stats(int type, unsigned char i)
{
	code_stats[type][i]++;
}

void reset_coverage(void)
{
	memset(code_stats, 0, sizeof code_stats);
	memset(coverage, 0, sizeof coverage);
	pc_track_pos = 0;
}

void mark_type(unsigned short address, MK_TYPE type)
{
	coverage[address] |= type;
}

void pc_trace(unsigned short address)
{
	pc_track[pc_track_pos++] = address;
	pc_track_pos&=511;
}
