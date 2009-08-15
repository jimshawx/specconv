//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

enum
{
	FLAGS_CF=1,
	FLAGS_NF=2,
	FLAGS_PF=4,
	FLAGS_XF=8,
	FLAGS_HF=16,
	FLAGS_YF=32,
	FLAGS_ZF=64,
	FLAGS_SF=128,
};

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#pragma pack(push,1)

typedef struct
{
	unsigned char l, h;
} IXIY_HIGHLOW;

typedef struct
{
	union
	{
		IXIY_HIGHLOW b;
		unsigned short i;
	};
} IXIY_PACK;

typedef struct
{
	unsigned char f,a,c,b,e,d,l,h;
} BYTE_REGS;

typedef struct
{
	unsigned short af,bc,de,hl;
} WORD_REGS;

typedef struct
{
	union
	{
		BYTE_REGS b;
		WORD_REGS w;
	};
	unsigned short sp;
	unsigned short pc;
	unsigned char i, r, r7;
	unsigned char iff1, iff2, im;
	IXIY_PACK ix[2];
	WORD_REGS exregs;
} REG_PACK;

#pragma pack(pop)

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------

enum
{
	SPEC_16K,
	SPEC_48K,
	SPEC_128K,
	SPEC_PLUS2,
	SPEC_PLUS2A,
	SPEC_PLUS3,
};

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
unsigned short emulate_start_game(START_REGS *start_regs);
unsigned short emulate_next(void);
void emulate_init(void);
void emulate_stop(void);
REG_PACK *get_regs(void);
void init_machine(int machine_id);
void kill_machine(void);
void reset_machine(void);
void load_ram(unsigned char *code);
unsigned char peek_fast(unsigned short a);
unsigned short peek_fastw(unsigned short a);
void update_screen(void);
void set_ram(unsigned short dest, unsigned char *src, unsigned int length);
void machine_play_tape(int motor);
void reset_coverage();
void page_ram(int bank);

