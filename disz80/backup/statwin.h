//---------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//---------------------------------------------------------------------------------------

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

enum
{
	EMU_STOP,
	EMU_RUN,
	EMU_STEP,
	EMU_STEPINTO,
	EMU_QUIT,
};

typedef struct
{
//	int line_no;
	unsigned short pc;
} PC_ENTRY;

void create_stats_dialogs(HINSTANCE);
void disassemble(void);
void disassemble_plain(void);
void show_startup(void);
void update_display(void);
unsigned short find_next_pc(void);

void toggle_mem_dialog(int show_mem);
void toggle_reg_dialog(int show_reg);
void toggle_stk_dialog(int show_stk);
void toggle_fpu_dialog(int show_fpu);
void toggle_cov_dialog(int show_cov);
unsigned short get_pc_entry(unsigned int line);
