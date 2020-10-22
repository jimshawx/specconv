//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

int DAsm(char *instr, unsigned short address, M_TYPE *code, int *loc);

typedef struct
{
	char instr[100];
	M_TYPE type;
	int target;
	int cycles;
} DASM_RES;

int DAsmEx(unsigned short address, DASM_RES *res);
