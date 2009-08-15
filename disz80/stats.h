//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------

#define MK_UNKN 0
#define MK_CODE 1
#define MK_DATA_RD 2
#define MK_DATA_WR 4

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void reset_coverage(void);
void pc_trace(unsigned short address);
void do_stats(int type, unsigned char i);
void mark_type(unsigned short address, int type);
