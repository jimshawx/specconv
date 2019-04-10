//--------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//--------------------------------------------------------------------------------------

#pragma pack(push,1)
typedef struct
{
	char zxtape[7];
	unsigned char hex_0x1A;
	unsigned char major;
	unsigned char minor;
} TZX_HEADER;

typedef struct
{
	unsigned short pause_ms;
//	unsigned short data_len;
	unsigned char  data[1];
} STANDARD_DATA;

typedef struct
{
	unsigned short pilot;
	unsigned short sync1;
	unsigned short sync2;
	unsigned short zero;
	unsigned short one;
	unsigned short pilot_tone;
	unsigned char  used_bits;
	unsigned short pause_ms;
	unsigned char  data_len[3];
} TURBO_DATA;

typedef struct
{
	unsigned short zero;
	unsigned short one;
	unsigned char  used_bits;
	unsigned short pause_ms;
	unsigned char  data_len[3];
} PURE_DATA;

typedef struct
{
	unsigned short tstates;
	unsigned short pause_ms;
	unsigned char  used_bits;
	unsigned char  data_len[3];
} DIRECT_DATA;

typedef struct
{
	unsigned short emu_flags;
	unsigned char  refresh_delay;
	unsigned short interrupt_frequency;
	unsigned char  reserved[3];
} EMULATION_DATA;

#pragma pack(pop)
//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
enum
{
	TS_STOPPED,
	TS_PILOT,
	TS_SYNC1,
	TS_SYNC2,
	TS_DATA,
	TS_TONE,
	TS_MULTITONE,
	TS_END,
};

typedef struct
{
	int state;// = 0;// ' state 0 - playing pulse
	unsigned char bit;

	int pilot;// = 2168
	int sync1;// = 667
	int sync2;// = 735
	int zero;// = 855
	int one;// = 1710
	int pilot_tone;//        if tzxarray(tzxpointer + 5) = &hff then tzxpulsetonelen = 3220 else tzxpulsetonelen = 8064
	int used_bits;// = 8
	int pause_ms;// = tzxarray(tzxpointer + 1) + (tzxarray(tzxpointer + 2) * 256&)

	int block_len;// = tzxblocklength(blocknum) + tzxoffsets(blocknum)
//	int byte;// = 0
	int no_pilots;
	unsigned char *byte_ptr;
	unsigned char *byte_start;
	int cur_block;// = blocknum
	int data_pos;// = tzxpointer + 5
	int pulses_done;// = 2
	int pulse_count;
	unsigned short *pulse_ptr;
	int bit_counter;
	int bit_limit;
	int countdown;

} TAPE_STATE;

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
enum
{
	TAP_STANDARD=0x10,
	TAP_TURBO=0x11,
	TAP_TONE=0x12,
	TAP_PULSES=0x13,
	TAP_DATA=0x14,
	TAP_DIRECT=0x15,
	TAP_C64=0x16,
	TAP_C64_TURBO=0x17,
	TAP_PAUSE=0x20,
	TAP_GROUP=0x21,
	TAP_GROUPEND=0x22,
	TAP_JUMP=0x23,
	TAP_LOOP=0x24,
	TAP_LOOPEND=0x25,
	TAP_CALL=0x26,
	TAP_RET=0x27,
	TAP_SELECT=0x28,
	TAP_STOPTAPE48K=0x2A,
	TAP_DESCRIPTION=0x30,
	TAP_MESSAGE=0x31,
	TAP_ARCHIVEINFO=0x32,
	TAP_HARDWARE=0x33,
	TAP_EMUINFO=0x34,
	TAP_CUSTOM=0x35,
	TAP_SNAPSHOT=0x36,
};

typedef struct __TAPE_ENTRY__
{
	int type;
	unsigned int flags;
	int block_number;
	void *data_ptr;
	unsigned int data_len;
	struct __TAPE_ENTRY__ *prev, *next;
} TAPE_ENTRY;

class TAPE
{
public:
	TAPE();
	~TAPE();
	void show_tape_info();

	void start_tape(void);
	void stop_tape(void);
	void init_tape(void);
	void ff_tape(void);
	void rew_tape(void);
	void reset_tape(void);

	unsigned char get_next_bit(unsigned int elapsed);

	void load_tzx(const char *fname);
	void load_tap(const char *fname);
private:
	unsigned char *tap_file;
	TAPE_ENTRY *curr_tape;
	TAPE_ENTRY *curr_entry;

	int tzx_block_size(void *data, int block_id);
	long calc_length(unsigned char *d);
	void add_tape_block(TAPE_ENTRY *t);
	TAPE_ENTRY *new_block(void);
	void next_tape_block(void);

	TAPE_STATE tape;

	int tzx_loop_start;
	int tzx_loop_count;
	int tzx_call_start;
};

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE *load_tzx(const char *fname);
TAPE *load_tap(const char *fname);
