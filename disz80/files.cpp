//--------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//--------------------------------------------------------------------------------------
#include <windows.h>

#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>

#include "files.h"
#include "tapes.h"
#include "zxgfx.h"
#include "machine.h"
#include "emu.h"

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
extern HWND dis_window;
extern MACHINE *machine;

static char lastfilename[_MAX_PATH];
static char tape_filename[_MAX_PATH];

static START_REGS start_regs;

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
#pragma pack(push,1)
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
} SNA_HEADER;
#pragma pack(pop)

void load_sna(char *fname)
{
	FILE *f;
	SNA_HEADER header;
	unsigned char tmp[49152];
	long l;

	f = fopen(fname, "rb");
	assert(f);
	fseek(f, 0, SEEK_END);
	l = ftell(f);
	fseek(f, 0, SEEK_SET);
	assert(l==49179);//handle 128k snaps later

	fread(&header, sizeof(SNA_HEADER), 1, f);
	fread(tmp, 49152, 1, f);
	fclose(f);
	machine->reset_machine();
	machine->set_ram(0x4000, tmp, 49152);
	machine->update_screen();

	memset(&start_regs, 0, sizeof(START_REGS));
	start_regs.I = header.I;
	start_regs.HL_alt = header.HL_alt;
	start_regs.DE_alt = header.DE_alt;
	start_regs.BC_alt = header.BC_alt;
	start_regs.AF_alt = header.AF_alt;
	start_regs.HL = header.HL;
	start_regs.DE = header.DE;
	start_regs.BC = header.BC;
	start_regs.IY = header.IY;
	start_regs.IX = header.IX;
	start_regs.interrupt = header.interrupt;
	start_regs.R = header.R;
	start_regs.AF = header.AF;
	start_regs.SP = header.SP;
	start_regs.interrupt_mode = header.interrupt_mode;
	start_regs.border_colour = header.border_colour;

	//retn()
	start_regs.PC = machine->peek_fastw(start_regs.SP);
	start_regs.SP += 2;
	start_regs.interrupt = (start_regs.interrupt&0xfe)|(start_regs.interrupt>>1);

return;
}


//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
unsigned short swabw(unsigned short r)
{
//	return (r>>8)|(r<<8);
	return r;
}

unsigned short swabw2(unsigned short r)
{
	return (r>>8)|(r<<8);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
#pragma pack(push, 1)
typedef struct
{
	char sp_id[2];
	unsigned short program_len;
	unsigned short program_loc;
	unsigned short BC, DE, HL, AF;
	unsigned short IX,IY;
	unsigned short BC_alt, DE_alt, HL_alt, AF_alt;
	unsigned char R, I;
	unsigned short SP, PC;
	unsigned short reserved1;
	unsigned char border;
	unsigned char reserved2;
	unsigned short status_word;
} SP_HEADER;
#pragma pack(pop)

void load_sp(char *fname)
{
	SP_HEADER sp;
	FILE *f;
	char tmp[49152];

	f = fopen(fname, "rb");
	fread(&sp, sizeof(SP_HEADER), 1, f);
	assert(sp.program_len <= 0xC000);
	fread(tmp, 49152, 1, f);
	fclose(f);

	machine->reset_machine();
	machine->set_ram(sp.program_loc, (unsigned char *)tmp, sp.program_len);
	machine->update_screen();

	memset(&start_regs, 0, sizeof(START_REGS));
	start_regs.I = sp.I;
	start_regs.HL_alt = sp.HL_alt;
	start_regs.DE_alt = sp.DE_alt;
	start_regs.BC_alt = sp.BC_alt;
	start_regs.AF_alt = sp.AF_alt;
	start_regs.HL = sp.HL;
	start_regs.DE = sp.DE;
	start_regs.BC = sp.BC;
	start_regs.IY = sp.IY;
	start_regs.IX = sp.IX;
	start_regs.interrupt = (unsigned char)((sp.status_word&1)|((sp.status_word&4)>>1));
	start_regs.R = sp.R;
	start_regs.AF = sp.AF;
	start_regs.SP = sp.SP;
	start_regs.interrupt_mode = (sp.status_word&8)?0:(sp.status_word&2)?2:1;
	start_regs.border_colour = sp.border;
	start_regs.PC = sp.PC;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
#pragma pack(push,1)
typedef struct
{
	unsigned char A;
	unsigned char F;
	unsigned short BC;
	unsigned short HL;
	unsigned short PC;
	unsigned short SP;
	unsigned char I;
	unsigned char R;
	unsigned char flags;
	unsigned short DE;
	unsigned short BC_alt;
	unsigned short DE_alt;
	unsigned short HL_alt;
	unsigned char A_alt;
	unsigned char F_alt;
	unsigned short IY;
	unsigned short IX;
	unsigned char iff1;
	unsigned char iff2;
	unsigned char flags2;
} Z80_HEADER;

typedef struct
{
	unsigned short extra_header_size;
	unsigned short PC;
	unsigned char hardware_mode;
	unsigned char samram_7FFD;
	unsigned char if1_paged;
	unsigned char emulation;
	unsigned char reg_FFFD;
	unsigned char ay_regs[16];
} Z80_V201_HEADER;

typedef struct
{
	unsigned short t_states_low;
	unsigned char  t_states_high;
	unsigned char spectator_flag;
	unsigned char samram_7FFD;
	unsigned char mgt_paged;
	unsigned char mf_paged;
	unsigned char rom_page00_ram;
	unsigned char rom_page01_ram;
	unsigned char keyboard_map[10];
	unsigned char ascii_kb_map[10];
	unsigned char disciple_inhibit_button;
	unsigned char disciple_inhibit_flag;
} Z80_V300_HEADER;

#pragma pack(pop)

void load_z80(char *fname)
{
	FILE *f;
	Z80_HEADER v1;
	Z80_V201_HEADER v2;
	Z80_V300_HEADER v3;
	int version;

	version = 1;

	f = fopen(fname, "rb");
	assert(f);
	fread(&v1, sizeof(Z80_HEADER), 1, f);

	if (v1.flags==255) v1.flags = 1;

	memset(&start_regs, 0, sizeof(START_REGS));
	start_regs.I =		v1.I;
	start_regs.HL_alt = swabw(v1.HL_alt);
	start_regs.DE_alt = swabw(v1.DE_alt);
	start_regs.BC_alt = swabw(v1.BC_alt);
	start_regs.AF_alt = ((unsigned short)v1.A_alt<<8)|(v1.F_alt);
	start_regs.HL =		swabw(v1.HL);
	start_regs.DE =		swabw(v1.DE);
	start_regs.BC =		swabw(v1.BC);
	start_regs.IY =		swabw(v1.IY);
	start_regs.IX =		swabw(v1.IX);
	start_regs.interrupt =		(v1.iff1&1)|((v1.iff2&1)<<1);
	start_regs.R =		v1.R&0x7f;
	start_regs.R7 =		(v1.flags&1)*0x80;
	start_regs.AF = ((unsigned short)v1.A<<8)|(v1.F);
	start_regs.SP =		swabw(v1.SP);
	start_regs.interrupt_mode = v1.flags2&3;
	start_regs.border_colour =	(v1.flags>>1)&7;
	start_regs.PC = swabw(v1.PC);

#pragma message("startup regs from Z80 can contain more!")

	if (v1.PC==0)
	{
		assert((v1.flags&(1<<5))==0);//deal with compression later

		fread(&v2, sizeof(Z80_V201_HEADER), 1, f);
		version++;
		assert(v2.extra_header_size == 23 || v2.extra_header_size == 54);

		start_regs.port_7ffd = v2.samram_7FFD;

		if (v2.extra_header_size > sizeof(Z80_V201_HEADER))
		{
			version++;
			fread(&v3, sizeof(Z80_V300_HEADER), 1, f);
		}

		start_regs.PC = swabw(v2.PC);

		if (v2.hardware_mode == 0 || v2.hardware_mode == 1)
			machine->reinit_machine(SPEC_48K);
		else
			machine->reinit_machine(SPEC_128K);

		for(;;)
		{
			unsigned short len;
			unsigned char  page;
			unsigned short dest=0;
			unsigned char tmp[0x4000];
			unsigned char tmp2[0x4000];

			fread(&len, sizeof(short), 1, f);
			if (feof(f)) break;
			fread(&page, sizeof(char), 1, f);
			if (feof(f)) break;

			assert(page>=0 && page <= 11);

			//normal banks are 5,2,0 (0x4000,0x8000,0xC000)

			if (v2.hardware_mode == 0 || v2.hardware_mode == 1)
			{
				switch (page)
				{
					case 4:
						dest = 0x8000;
						break;
					case 5:
						dest = 0xC000;
						break;
					case 8:
						dest = 0x4000;
						break;
					default:
						assert(0);
				}
			}
			else
			{
				switch (page)
				{
					case 3:
					case 4:
					case 5:
					case 6:
					case 7:
					case 8:
					case 9:
					case 10:
						page -= 3;
						machine->page_ram(page);
						dest = 0xC000;
						break;
					default:
						assert(0);
				}
			}

			if (len == 0xffff)
				fread(tmp, 0x4000, 1, f);
			else
			{
				//decompress
				int i = 0;
				int c;

				fread(tmp2, len, 1, f);
				c = 0;
				do
				{
					if (tmp2[c] == 0xED && tmp2[c+1] == 0xED)
					{
						c += 2;
						while (tmp2[c]--)
							tmp[i++] = tmp2[c+1];
						c += 2;
					}
					else
					{
						tmp[i++]=tmp2[c++];
					}
				} while (i < 16384);
			}

			machine->set_ram(dest, tmp, 0x4000);
		}

		//page in the correct ram
		out(0x7FFD, v2.samram_7FFD);

		machine->update_screen();
	}
	else
	{
		unsigned char tmp[49152];

		machine->reinit_machine(SPEC_48K);

		if (v1.flags&(1<<5))
		{
			//decompress
			char tmp2[49152];
			int i = 0;
			int c;

			fread(tmp2, 49152, 1, f);
			c = 0;
			do
			{
				if (tmp2[c] == 0 && tmp2[c+1] == 0xED && tmp2[c+2] == 0xED && tmp2[c+3] == 0)
					break;
				if (tmp2[c] == 0xED && tmp2[c+1] == 0xED)
				{
					c += 2;
					while (tmp2[c]--)
						tmp[i++] = tmp2[c+1];
					c += 2;
				}
				else
				{
					tmp[i++]=tmp2[c++];
				}
			} while (i < 49152);
		}
		else
		{
			//it's just 48k of data
			fread(tmp, 49152, 1, f);
		}
		fclose(f);

		machine->reset_machine();
		machine->set_ram(0x4000, tmp, 0xC000);
		machine->update_screen();
	}
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void load_zx(char *fname)
{
	fname;
	assert(0);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void load_scr(char *fname)
{
	FILE *f;
	unsigned char tmp[6912];
	f = fopen(fname, "rb");
	fread(tmp, 6912, 1, f);
	fclose(f);

	machine->reset_machine();
	machine->set_ram(0x4000, tmp, 6912);
	machine->update_screen();
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void loadopts(char *fname)
{
	char *p;
	p = strrchr(fname, '.');

	if (p)
	{
		//safety
		memset(&start_regs, 0, sizeof(START_REGS));

		if (!_stricmp(p, ".sna"))
			load_sna(fname);
		if (!_stricmp(p, ".z80"))
			load_z80(fname);
		if (!_stricmp(p, ".tzx"))
			machine->set_tape(load_tzx(fname));
		if (!_stricmp(p, ".tap"))
			machine->set_tape(load_tap(fname));
		if (!_stricmp(p, ".scr"))
			load_scr(fname);
		if (!_stricmp(p, ".sp"))
			load_sp(fname);
		if (!_stricmp(p, ".zx"))
			load_sp(fname);
	}
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
static char *get_text()
{
return NULL;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
START_REGS *load(void)
{
	OPENFILENAME ofn;
	char filename[_MAX_PATH];
	BOOL res;

	filename[0] = '\0';
	ofn.lStructSize = sizeof(OPENFILENAME); 
	ofn.hwndOwner = dis_window; 
	ofn.hInstance = NULL;
	ofn.lpstrFilter = "Snapshot Files\0*.SNA;*.Z80;*.SP;*.SCR\0"; 
	ofn.lpstrCustomFilter = NULL; 
	ofn.nMaxCustFilter = 0; 
	ofn.nFilterIndex = 0; 
	ofn.lpstrFile = filename; 
	ofn.nMaxFile = _MAX_PATH; 
	ofn.lpstrFileTitle = NULL; 
	ofn.nMaxFileTitle = 0; 
	ofn.lpstrInitialDir = NULL; 
	ofn.lpstrTitle = "Select Binary File"; 
	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER; 
	ofn.nFileOffset=0; 
	ofn.nFileExtension=0; 
	ofn.lpstrDefExt="bin"; 
	ofn.lCustData=0; 
	ofn.lpfnHook=NULL; 
	ofn.lpTemplateName=""; 

	res = GetOpenFileName(&ofn);
	if (res)
	{

		strcpy(lastfilename, filename);
		loadopts(filename);
		return &start_regs;
	}
	else
	{
		lastfilename[0]='\0';
	}
return NULL;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
int load_tape(void)
{
	OPENFILENAME ofn;
	char filename[_MAX_PATH];
	BOOL res;

	filename[0] = '\0';
	ofn.lStructSize = sizeof(OPENFILENAME); 
	ofn.hwndOwner = dis_window; 
	ofn.hInstance = NULL;
	ofn.lpstrFilter = "Tape Files\0*.TZX;*.TAP\0"; 
	ofn.lpstrCustomFilter = NULL; 
	ofn.nMaxCustFilter = 0; 
	ofn.nFilterIndex = 0; 
	ofn.lpstrFile = filename; 
	ofn.nMaxFile = _MAX_PATH; 
	ofn.lpstrFileTitle = NULL; 
	ofn.nMaxFileTitle = 0; 
	ofn.lpstrInitialDir = NULL; 
	ofn.lpstrTitle = "Select Binary File"; 
	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER; 
	ofn.nFileOffset=0; 
	ofn.nFileExtension=0; 
	ofn.lpstrDefExt="bin"; 
	ofn.lCustData=0; 
	ofn.lpfnHook=NULL; 
	ofn.lpTemplateName=""; 

	res = GetOpenFileName(&ofn);
	if (res)
	{
		machine->eject_tape();
		strcpy(tape_filename, filename);
		strcpy(lastfilename, filename);
		loadopts(tape_filename);
		return 1;
	}
	else
	{
		lastfilename[0]='\0';
	}
return 0;
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
void save()
{
	OPENFILENAME ofn;
	char filename[_MAX_PATH];
	BOOL res;

	filename[0] = '\0';
	ofn.lStructSize = sizeof(OPENFILENAME); 
	ofn.hwndOwner = dis_window; 
	ofn.hInstance = NULL;
	ofn.lpstrFilter = "Text Files\0*.txt\0All Files\0*.*\0"; 
	ofn.lpstrCustomFilter = NULL;
	ofn.nMaxCustFilter = 0; 
	ofn.nFilterIndex = 0; 
	ofn.lpstrFile = filename; 
	ofn.nMaxFile = _MAX_PATH; 
	ofn.lpstrFileTitle = NULL; 
	ofn.nMaxFileTitle = 0; 
	ofn.lpstrInitialDir = NULL; 
	ofn.lpstrTitle = "Select Binary File"; 
	ofn.Flags = OFN_FILEMUSTEXIST|OFN_EXPLORER;
	ofn.nFileOffset=0; 
	ofn.nFileExtension=0; 
	ofn.lpstrDefExt="txt";
	ofn.lCustData=0; 
	ofn.lpfnHook=NULL; 
	ofn.lpTemplateName=""; 

	res = GetSaveFileName(&ofn);
	if (res)
	{
		char *text = get_text();
		FILE *f;

		f = fopen(filename, "w");
		fputs(text, f);
		fclose(f);
		free(text);
	}

return;
}

/*
void reset_tape_state()
{
	last_cycle = 0xffffffff;
}

void init_tape_state()
{
	tape.state = TS_PILOT;
	tape.bit = 0;

	tape.pilot = 2168;
	tape.sync1 = 667;
	tape.sync2 = 735;
	tape.zero = 855;
	tape.one = 1710;
	tape.pilot_tone = 8064;
	tape.used_bits = 8;
	tape.pause_ms = 1000;

	tape.byte = 0;
	tape.data_pos = 0;
	tape.pulses_done = 2;

	tape.countdown = tape.pilot;

	loadopts(tape_filename);

	if (!tap_file)
	{
		last_cycle = 0xffffffff;
	}
	else
	{
		tape.block_len = *(unsigned short *)tap_file;
		tap_file += 2;
	}
}

void next_tape_block()
{
	tap_file += tape.block_len;

	tape.pilot = 2168;
	tape.sync1 = 667;
	tape.sync2 = 735;
	tape.zero = 855;
	tape.one = 1710;
	tape.pilot_tone = 3220;
	tape.pilot_tone = 8064;
	tape.used_bits = 8;
	tape.pause_ms = 1000;

//	tape.block_len = 1000;
	tape.byte = 0;
//	tape.cur_block = 0;
	tape.data_pos = 0;
	tape.pulses_done = 2;

	tape.countdown = tape.pilot;

	tape.block_len = *(unsigned short *)tap_file;
	tap_file += 2;
}
*/

//unsigned char data(int offset)
//{
//return tap_file[offset];
//}

