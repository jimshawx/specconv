//---------------------------------------------------------------------------------------
// (C) Copyright 2004 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

typedef enum
{
	BT_FALLTHROUGH = 0,
	BT_JP = 1,
	BT_JR = 2,
	BT_CALL = 3
} BRANCH_TYPE;

void start_pc_trace(unsigned short pc);
