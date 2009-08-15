typedef struct
{
	unsigned char I;
	unsigned short HL_alt;
	unsigned short DE_alt;
	unsigned short BC_alt;
	unsigned short AF_alt;
	unsigned short HL;
	unsigned short DE;
	unsigned short BC;
	unsigned short IY;
	unsigned short IX;
	unsigned char interrupt;
	unsigned char R;
	unsigned short AF;
	unsigned short SP;
	unsigned char interrupt_mode;
	unsigned char border_colour;

	//extend this to your heart's content.
	unsigned short PC;

} START_REGS;

int load_tape(void);
START_REGS *load(void);
void save(void);
void init_tape(void);
void stop_tape(void);
void start_tape(void);

int get_next_bit(unsigned int cycles);
void reset_tape_state(void);
