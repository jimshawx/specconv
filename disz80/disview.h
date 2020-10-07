//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserverd
//---------------------------------------------------------------------------------------

typedef unsigned char byte;   /* This type is exactly 1 byte  */
typedef unsigned short word;  /* This type is exactly 2 bytes */

#define MAX_LABEL_LEN 16

enum
{
	TYP_NULL,
	TYP_CODE,
	TYP_DATAB,
	TYP_DATAW,
	TYP_ARRAYB,
	TYP_ARRAYW,
	TYP_SCREEN,
	TYP_SPRITE,
	TYP_CHAR,
	TYP_ATTRIBUTES,
	TYP_ASCIIZ,
};

typedef struct
{
	unsigned int flags;
	int w, h;
	char fname[_MAX_PATH];
} SCREEN_DATA;

#define TF_SUB   1
#define TF_LOCAL 2

typedef struct
{
	int type;
	unsigned int flags;
	unsigned short address;
	int dim_x;
	int dim_y;
	char label[MAX_LABEL_LEN];
	char instr[32];
	char C[256];
	SCREEN_DATA screen_data;
	int target;
} ASM_ENTRY;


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

void get_name(void);
void tag(int type);

void disassemble_plain(void);
//void disassemble(void);
unsigned short find_next_pc(void);
int get_pc_text_line(void);
unsigned short get_pc_at_line(int line);

typedef struct
{
	unsigned short address;
	char *const label;
} ROM_LABEL;

void disview_database_changed(void);
