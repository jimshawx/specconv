//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------
int DAsm(char *instr, unsigned short address, int *code, int *loc);

typedef unsigned char byte;   /* This type is exactly 1 byte  */
typedef unsigned short word;  /* This type is exactly 2 bytes */
							 
//code dest (absolute) jump (jp)
//data dest
//data src
//code dest relative
//data dest relative
//data src relative
//code dest (absolute) subroutine (call)
#define M_CDST 1
#define M_DDSTB 2
#define M_DSRCB 4
#define M_DDSTW 16
#define M_DSRCW 32
#define M_CDSTR 8
#define M_CDSTS 64
