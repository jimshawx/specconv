//--------------------------------------------------------------------------------------
// (C) Copyright Jim Shaw 2004
//--------------------------------------------------------------------------------------
#include <windows.h>

#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <assert.h>

#include "files.h"
#include "tapes.h"
#include "zxgfx.h"
#include "machine.h"

extern MACHINE *machine;
extern HWND dis_window;

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE::TAPE()
{
	curr_tape = NULL;
	curr_entry = NULL;
	tap_file = NULL;
};

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE::~TAPE()
{
	TAPE_ENTRY *h, *p;

	h = curr_tape;
	while (h)
	{
		p = h;
		h = h->next;
		if (p->flags)
			free(p->data_ptr);
		free(p);
	}
	curr_tape = NULL;

	if (tap_file)
	{
		free(tap_file);
		tap_file = NULL;
	}

return;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::load_tzx(const char *fname)
{
	FILE *f;
	unsigned char block_id;
	unsigned char *curr_ptr;
	long length;
	TAPE_ENTRY *block;
	int block_len;
	int curr_block_no = 0;

	f = fopen(fname, "rb");
	assert(f);
	fseek(f, 0, SEEK_END);
	length = ftell(f);
	fseek(f, 0, SEEK_SET);
	
	tap_file = (unsigned char *)malloc(length);
	
	fread(tap_file, length, 1, f);
	fclose(f);

	curr_ptr = tap_file;
	curr_entry = NULL;

	do
	{
		block_id = *curr_ptr++;

		block = new_block();
		if (curr_entry == NULL) curr_entry = block;
		block->type = block_id;
		block->block_number = curr_block_no++;

		block_len = tzx_block_size(curr_ptr, block_id);

		block->data_len = (unsigned int)block_len;

		if (block_id == 0x5A)
		{
			block->data_ptr = curr_ptr-1;
			block_len--;
		}
		else
			block->data_ptr = curr_ptr;

		add_tape_block(block);

		curr_ptr += block_len;
	} while (curr_ptr - tap_file < length);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE *load_tzx(const char *fname)
{
	TAPE *tape = new TAPE;
	tape->load_tzx(fname);
	return tape;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::load_tap(const char *fname)
{
	FILE *f;
	long length;
	TAPE_ENTRY *block;
	unsigned short data_len, block_len;
	unsigned char *curr_ptr;
	STANDARD_DATA *sd;
	int curr_block_no = 0;
	
	f = fopen(fname, "rb");
	assert(f);

	fseek(f, 0, SEEK_END);
	length = ftell(f);
	fseek(f, 0, SEEK_SET);

	tap_file = (unsigned char *)malloc(length);
	fread(tap_file, length,1,f);
	fclose(f);
	
	curr_ptr = (unsigned char *)tap_file;
	curr_entry = NULL;

	//convert a TAP data block into a TZX standard speed data block
	do
	{
		data_len = *(unsigned short *)curr_ptr;
		curr_ptr += 2;
		block = new_block();
		if (curr_entry == NULL) curr_entry = block;
		block->type = 0x10;
		block->block_number = curr_block_no++;
		block_len = sizeof(STANDARD_DATA)+data_len-sizeof(unsigned char);
		block->data_len = block_len;
		block->data_ptr = malloc(block_len);
		block->flags = 1;
		sd = (STANDARD_DATA *)block->data_ptr;
		memcpy(sd->data, curr_ptr-2, data_len+2);
//		sd->data_len = data_len;
		sd->pause_ms = 1000;

		add_tape_block(block);
		curr_ptr += data_len;

	} while (curr_ptr - tap_file < length);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE *load_tap(const char *fname)
{
	TAPE *tape = new TAPE;
	tape->load_tap(fname);
	return tape;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
long TAPE::calc_length(unsigned char *d)
{
return (long)d[0]+256*(long)d[1]+65536*(long)d[2];
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
TAPE_ENTRY *TAPE::new_block()
{
	return (TAPE_ENTRY *)calloc(sizeof(TAPE_ENTRY), 1);
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::add_tape_block(TAPE_ENTRY *t)
{
	TAPE_ENTRY *h;

	h = curr_tape;
	if (!h)
	{
		curr_tape = t;
		return;
	}

	while (h->next) h = h->next;

	h->next = t;
	t->prev = h;

return;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
int TAPE::tzx_block_size(void *data, int block_id)
{
	unsigned char  *c;
	unsigned short *s;
	unsigned int   *i;
	
	switch (block_id)
	{
		case 0x10:  //Standard Speed Data Block
			s = (unsigned short *)data;
			s++;
			return (int)*s+4;

		case 0x11:  //Turbo Loading Data Block 
			{
			TURBO_DATA *t = (TURBO_DATA *)data;
			return calc_length(t->data_len)+sizeof(TURBO_DATA);
			}

		case 0x12:  //Pure Tone 
			return 4;

		case 0x13:  //Sequence of Pulses of Different Lengths 
			c = (unsigned char *)data;
			return (int)*c*sizeof(short)+1;

		case 0x14:  //Pure Data Block 
			{
			PURE_DATA *t = (PURE_DATA *)data;
			return calc_length(t->data_len)+sizeof(PURE_DATA);
			}

		case 0x15:  //Direct Recording 
			{
			DIRECT_DATA *t = (DIRECT_DATA *)data;
			return calc_length(t->data_len)+sizeof(DIRECT_DATA);
			}

		case 0x16:  //C64 ROM Type Data Block 
			i = (unsigned int *)data;
			return *i+4;

		case 0x17:  //C64 Turbo Tape Data Block 
			i = (unsigned int *)data;
			return *i+4;

		case 0x20:  //Pause (Silence) or `Stop the Tape' Command 
			return 2;

		case 0x21:  //Group Start 
			c = (unsigned char *)data;
			return (int)*c+1;

		case 0x22:  //Group End 
			return 0;

		case 0x23:  //Jump To Block 
			return 2;

		case 0x24:  //Loop Start 
			return 2;

		case 0x25:  //Loop End 
			return 0;

		case 0x26:  //Call Sequence 
			s = (unsigned short *)data;
			return (int)*s*sizeof(short)+2;

		case 0x27:  //Return From Sequence 
			return 0;

		case 0x28:  //Select Block 
			i = (unsigned int *)data;
			return *i+4;

		case 0x2A:  //Stop Tape if in 48K Mode 
			i = (unsigned int *)data;
			return *i+4;

		case 0x30:  //Text Description 
			c = (unsigned char *)data;
			return (int)*c+1;

		case 0x31:  //Message Block 
			c = (unsigned char *)data;
			c++;
			return 2*sizeof(unsigned char)+(int)*c;

		case 0x32:  //Archive Info 
			s = (unsigned short *)data;
			return *s+2;

		case 0x33:  //Hardware Type 
			c = (unsigned char *)data;
			return (int)*c*3 + 1;

		case 0x34:  //Emulation Info 
			return sizeof(EMULATION_DATA);

		case 0x35:  //Custom Info Block 
			c = (unsigned char *)data;
			c += 10;
			i = (unsigned int *)c;
			return *i + 10;

		case 0x40:  //Snapshot Block 
			c = (unsigned char *)data;
			c++;
			return calc_length(c)+4;

		case 0x5A:  //(90 dec, ASCII Letter `Z') 
			return sizeof(TZX_HEADER);

		default:
			i = (unsigned int *)data;
			return *i+4;
	}
}


//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::show_tape_info()
{
	char tinfo[128000];
	char *tptr=tinfo;

	TAPE_ENTRY *view_entry;

	if (!curr_tape)
		return;

	view_entry = curr_tape;

	while (view_entry)
	{
		if (!view_entry)
			return;

		switch (view_entry->type)
		{
			case 0x10:
				tptr += sprintf(tptr, "%3d %02X Standard Speed Data Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x11:
				tptr += sprintf(tptr, "%3d %02X Turbo Loading Data Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x12:
				tptr += sprintf(tptr, "%3d %02X Pure Tone Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x13:
				tptr += sprintf(tptr, "%3d %02X Sequence of Pulses\n", view_entry->block_number, view_entry->type);
				break;

			case 0x14:
				tptr += sprintf(tptr, "%3d %02X Pure Data Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x15:
				tptr += sprintf(tptr, "%3d %02X Direct Recording Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x16:
				tptr += sprintf(tptr, "%3d %02X C64 Data Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x17:
				tptr += sprintf(tptr, "%3d %02X C64 Turbo Data Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x20:
				tptr += sprintf(tptr, "%3d %02X Pause\n", view_entry->block_number, view_entry->type);
				break;

			case 0x21:
				{
				unsigned char *g = (unsigned char *)view_entry->data_ptr;
				tptr += sprintf(tptr, "%3d %02X Group Start \"%.*s\"\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
				}
				break;

			case 0x22:
				tptr += sprintf(tptr, "%3d %02X Group End\n", view_entry->block_number, view_entry->type);
				break;

			case 0x23:
				tptr += sprintf(tptr, "%3d %02X Jump-To Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x24:
				tptr += sprintf(tptr, "%3d %02X Loop Start Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x25:
				tptr += sprintf(tptr, "%3d %02X Loop End Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x26:
				tptr += sprintf(tptr, "%3d %02X Call Sequence Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x27:
				tptr += sprintf(tptr, "%3d %02X Call-Return Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x28:
				tptr += sprintf(tptr, "%3d %02X Select Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x2A:
				tptr += sprintf(tptr, "%3d %02X Stop-if-48K Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x30:
				{
				unsigned char *g = (unsigned char *)view_entry->data_ptr;
				tptr += sprintf(tptr, "%3d %02X Descripton %.*s\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
				}
				break;

			case 0x31:
				{
				unsigned char *g = (unsigned char *)view_entry->data_ptr;
				g++;
				tptr += sprintf(tptr, "%3d %02X Message %.*s\n", view_entry->block_number, view_entry->type, (int)*g, g+1);
				}
				break;

			case 0x32:
				{
				unsigned char *g = (unsigned char *)view_entry->data_ptr;
				unsigned char n;
				g += 2;
				n = *g++;
				tptr += sprintf(tptr, "%3d %02X Archive Info\n", view_entry->block_number, view_entry->type);
				while (n--)
				{
					unsigned char id;
					unsigned char len;
					const char * const ids[10]=
					{
						"Full Title: ",
						"Software House/Publisher:",
						"Author(s):",
						"Year of Publication:",
						"Language:",
						"Game/Utility Type:",
						"Price:",
						"Protection Scheme/Loader:",
						"Origin:",
						"Comments:",
					};
					id = *g++;
					len = *g++;
					if (id > 9) id = 9;
					tptr += sprintf(tptr, "\t%s %.*s\n", ids[id], (int)len, g);
					g += len;
				}
				}
				break;


			case 0x33:
				{
				unsigned char *g = (unsigned char *)view_entry->data_ptr;
				unsigned char n;
				tptr += sprintf(tptr, "%3d %02X Hardware Type\n", view_entry->block_number, view_entry->type);
				n = *g++;
				while (n--)
				{
					unsigned char type;
					unsigned char id;
					unsigned char value;

					static const char * const types[17]=
					{
						"Computers",
						"External Storage",
						"ROM/RAM Add-ons",
						"Sound Devices",
						"Joysticks",
						"Mice",
						"Controllers",
						"Serial IO",
						"Parallel IO",
						"Printers",
						"Modems",
						"Digitisers",
						"Network Adaptors",
						"Keyboards",
						"AD/DA Convertors",
						"EPROM Programmers",
						"Unknown",
					};

					static const char * const sub_types[17][30]=
					{
						{
						"ZX Spectrum 16k",                  
						"ZX Spectrum 48k, Plus",            
						"ZX Spectrum 48k ISSUE 1",          
						"ZX Spectrum 128k (Sinclair)",      
						"ZX Spectrum 128k +2 (Grey case)",  
						"ZX Spectrum 128k +2A, +3",         
						"Timex Sinclair TC-2048",           
						"Timex Sinclair TS-2068",           
						"Pentagon 128",                     
						"Sam Coupe",                        
						"Didaktik M",                       
						"Didaktik Gama",                    
						"ZX-81 with  1k RAM",               
						"ZX-81 with 16k RAM or more",       
						"ZX Spectrum 128k, Spanish version",
						"ZX Spectrum, Arabic version",      
						"TK 90-X",                          
						"TK 95",                            
						"Byte",                             
						"Elwro",                            
						"ZS Scorpion",                      
						"Amstrad CPC 464",                  
						"Amstrad CPC 664",                  
						"Amstrad CPC 6128",                 
						"Amstrad CPC 464+",                 
						"Amstrad CPC 6128+",                
						"Jupiter ACE",                      
						"Enterprise",                       
						"Commodore 64",                     
						"Commodore 128",                    
						},
						{
						"Microdrive",                 
						"Opus Discovery",             
						"Disciple",                   
						"Plus-D",                     
						"Rotronics Wafadrive",        
						"TR-DOS (BetaDisk)",          
						"Byte Drive",                 
						"Watsford",                   
						"FIZ",                        
						"Radofin",                    
						"Didaktik disk drives",       
						"BS-DOS (MB-02)",             
						"ZX Spectrum +3 disk drive",  
						"JLO (Oliger) disk interface",
						"FDD3000",                    
						"Zebra disk drive",           
						"Ramex Millenia",             
						"Larken",
						},
						{
						"Sam Ram",                
						"Multiface",              
						"Multiface 128k",         
						"Multiface +3",           
						"MultiPrint",             
						"MB-02 ROM/RAM expansion",
						},
						{
						"Classic AY hardware (compatible with 128k ZXs)",
						"Fuller Box AY sound hardware",                  
						"Currah microSpeech",                            
						"SpecDrum",                                      
						"AY ACB stereo (A+C=left, B+C=right); Melodik",  
						"AY ABC stereo (A+B=left, B+C=right)",           
						},
						{
						"Kempston",                
						"Cursor, Protek, AGF",     
						"Sinclair 2 Left  (12345)",
						"Sinclair 1 Right (67890)",
						"Fuller",                  
						},
						{
						"AMX mouse",     
						"Kempston mouse",
						},
						{
						"Trickstick",           
						"ZX Light Gun",         
						"Zebra Graphics Tablet",
						},
						{
						"ZX Interface 1",  
						"ZX Spectrum 128k",
						},
						{
						"Kempston S",                            
						"Kempston E",                            
						"ZX Spectrum +3",                        
						"Tasman",                                
						"DK'Tronics",                            
						"Hilderbay",                             
						"INES Printerface",                      
						"ZX LPrint Interface 3",                 
						"MultiPrint",                            
						"Opus Discovery",                        
						"Standard 8255 chip with ports 31,63,95",
						},
						{
						"ZX Printer, Alphacom 32 & compatibles",
						"Generic Printer",                      
						"EPSON Compatible",                     
						},
						{
						"VTX 5000",                             
						"T/S 2050 or Westridge 2050",           
						},
						{
						"RD Digital Tracer",                    
						"DK'Tronics Light Pen",                 
						"British MicroGraph Pad",               
						},
						{
						"ZX Interface 1",                       
						},
						{
						"Keypad for ZX Spectrum 128k",          
						},
						{
						"Harley Systems ADC 8.2",               
						"Blackboard Electronics",               
						},
						{
						"Orme Electronics",                     
						}
					};

					static const char * const values[4]=
					{
						"The tape RUNS on this machine or with this hardware, but may or may not use the hardware or special features of the machine.",
						"The tape USES the hardware or special features of the machine, such as extra memory or a sound chip.",
						"The tape RUNS but it DOESN'T use the hardware or special features of the machine.",
						"The tape DOESN'T RUN on this machine or with this hardware.",
					};

					type = *g++;  if (type>16) type=16;
					id = *g++;    if (id>29) id = 29;
					value = *g++; if (value>3) value = 3;

					tptr += sprintf(tptr, "\t%s %s %s\n", types[type], sub_types[type][id], values[value]);
				}
				}
				break;

			case 0x34:  //Emulation Info 
				tptr += sprintf(tptr, "%3d %02X Emulation Info Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x35:  //Custom Info Block 
				tptr += sprintf(tptr, "%3d %02X Custom Info Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x40:  //Snapshot Block 
				tptr += sprintf(tptr, "%3d %02X Snapshot Block\n", view_entry->block_number, view_entry->type);
				break;

			case 0x5A:  //(90 dec, ASCII Letter `Z') 
				{
				TZX_HEADER *tzh = (TZX_HEADER *)view_entry->data_ptr;
				tptr += sprintf(tptr, "%3d %02X TZX Header\n", view_entry->block_number, view_entry->type);
				tptr += sprintf(tptr, "\t%.7s\n", tzh->zxtape);
				tptr += sprintf(tptr, "\tVersion %d.%d\n", tzh->major, tzh->minor);
				}
				break;

			default:
				tptr += sprintf(tptr, "%3d %02X Unknown Block\n", view_entry->block_number, view_entry->type);
				break;

		}
		view_entry = view_entry->next;
	}

	MessageBox(dis_window, tinfo, "Tape Info", MB_OK);

}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::next_tape_block(void)
{
	unsigned char  *c;
	unsigned short *s;
//	unsigned int   *i;

	if (!curr_entry)
	{
		tape.state = TS_STOPPED;
		machine->machine_play_tape(0);
	}

	while (curr_entry)
	{
		if (!curr_entry)
		{
			tape.state = TS_STOPPED;
			machine->machine_play_tape(0);
			return;
		}

		switch (curr_entry->type)
		{
			case 0x10:  //Standard Speed Data Block
				{
				STANDARD_DATA *data = (STANDARD_DATA *)curr_entry->data_ptr;
				unsigned short *tap_data = (unsigned short *)&data->data;

				tape.state = TS_PILOT;
				tape.bit = 0;

				tape.pilot = 2168;
				tape.sync1 = 667;
				tape.sync2 = 735;
				tape.zero = 855;
				tape.one = 1710;
				tape.pilot_tone = 8064;
				tape.used_bits = 8;
				tape.pause_ms = data->pause_ms;

				tape.no_pilots = 0;
				tape.data_pos = 0;
				tape.pulses_done = 2;

				tape.countdown = tape.pilot;

				tape.block_len = *tap_data++;
				tape.byte_ptr = tape.byte_start = (unsigned char *)tap_data;
				}
				
				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x11:  //Turbo Loading Data Block 
				{
				TURBO_DATA *data = (TURBO_DATA *)curr_entry->data_ptr;
				unsigned char *tap_data = (unsigned char *)(data+1);

				tape.state = TS_PILOT;
				tape.bit = 0;

				tape.pilot		= data->pilot;
				tape.sync1		= data->sync1;
				tape.sync2		= data->sync2;
				tape.zero		= data->zero;
				tape.one		= data->one;
				tape.pilot_tone	= data->pilot_tone;
				tape.used_bits	= data->used_bits;
				tape.pause_ms	= data->pause_ms;

				tape.no_pilots = 0;
				tape.data_pos = 0;
				tape.pulses_done = 2;

				tape.countdown = tape.pilot;

				tape.block_len = curr_entry->data_len - sizeof(TURBO_DATA);
				tape.byte_ptr = tape.byte_start = (unsigned char *)tap_data;
				}

				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x12:  //Pure Tone 
				{
				s = (unsigned short *)curr_entry->data_ptr;
				tape.state = TS_TONE;
				tape.no_pilots = 1;
				tape.pilot = s[0];
				tape.pilot_tone  = s[1];
				tape.countdown = tape.pilot;
				}
				
				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x13:  //Sequence of Pulses of Different Lengths 
				{
				c = (unsigned char *)curr_entry->data_ptr;
				tape.pulse_count = *c++;
				s = (unsigned short *)c;
				tape.state = TS_MULTITONE;
				tape.no_pilots = 1;
				tape.pilot = *s++;
				tape.countdown = tape.pilot;
				tape.pulses_done = 1;
				tape.pulse_ptr = s;
				}

				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x14:  //Pure Data Block 
				{
				PURE_DATA *data = (PURE_DATA *)curr_entry->data_ptr;
				unsigned char *tap_data = (unsigned char *)(data+1);

				tape.state		= TS_DATA;
				tape.zero		= data->zero;
				tape.one		= data->one;
				tape.used_bits	= data->used_bits;
				tape.pause_ms	= data->pause_ms;

				tape.no_pilots = 0;
				tape.data_pos = 0;
				tape.pulses_done = 2;
				tape.bit_counter = 0x80;
				tape.bit_limit = 1;

				tape.block_len = curr_entry->data_len - sizeof(PURE_DATA);
				tape.byte_ptr   = tape.byte_start = (unsigned char *)tap_data;
				}
				
				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x15:  //Direct Recording 
				{
				assert(0);
				//DIRECT_DATA data;
				//long data_len;
				//fread(&data, sizeof(DIRECT_DATA), 1, f);
				//data_len = calc_length(data.data_len);
				//fseek(f, data_len, SEEK_CUR);
				}

				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x16:  //C64 ROM Type Data Block 
				assert(0);
				//fread(&length, sizeof(long), 1, f);
				//fseek(f, length, SEEK_CUR);
				break;

			case 0x17:  //C64 Turbo Tape Data Block 
				assert(0);
				//fread(&length, sizeof(long), 1, f);
				//fseek(f, length, SEEK_CUR);
				break;

			case 0x20:  //Pause (Silence) or `Stop the Tape' Command 
				tape.state = TS_END;
				tape.pause_ms = *(unsigned short *)curr_entry->data_ptr;

				//go do it!
				curr_entry = curr_entry->next;
				return;

			case 0x21:  //Group Start
				break;

			case 0x22:  //Group End 
				break;

			case 0x23:  //Jump To Block 
				{
				short rel_jump;
				rel_jump = *(unsigned short *)curr_entry->data_ptr;
				assert(rel_jump);
				if (rel_jump < 0)
				{
					while (rel_jump++)
						curr_entry = curr_entry->prev;
				}
				else
				{
					while (rel_jump--)
						curr_entry = curr_entry->next;
				}
				}
				break;

			case 0x24:  //Loop Start 
				tzx_loop_start = curr_entry->block_number;
				tzx_loop_count = *(unsigned short *)curr_entry->data_ptr;
				assert(tzx_loop_count);
				break;

			case 0x25:  //Loop End 
				tzx_loop_count--;
				if (tzx_loop_count)
				{
					while (curr_entry->block_number != tzx_loop_start)
						curr_entry = curr_entry->prev;
					//rely on curr_entry = curr_entry->next to skip over loop start
				}
				break;

			case 0x26:  //Call Sequence 
				assert(0);
				{
				short no_calls;
				short *calls;
				short call;

				calls = (short *)curr_entry->data_ptr;
				tzx_call_start = curr_entry->block_number;
				no_calls = *calls++;

				while (no_calls--)
				{
					call = *calls++;
					if (call < curr_entry->block_number)
					{
						while (call++)
							curr_entry = curr_entry->prev;
					}
					else
					{
						while (call--)
							curr_entry = curr_entry->prev;
					}
				}
				}
				break;

			case 0x27:  //Return From Sequence 
				assert(0);
				break;

			case 0x28:  //Select Block 
				{
				assert(0);
				//unsigned short block_size;
				//fread(&block_size, sizeof(short), 1, f);
				//fseek(f, (long)block_size, SEEK_CUR);
				}
				break;

			case 0x2A:  //Stop Tape if in 48K Mode 
				//assert(0);
				//fread(&length, sizeof(long), 1, f);
				//fseek(f, length, SEEK_CUR);
				break;

			case 0x30:  //Text Description 
				{
				//assert(0);
				//unsigned char name_len;
				//char name[256];
				//fread(&name_len, 1,1, f);
				//fread(name, name_len, 1, f);
				}
				break;

			case 0x31:  //Message Block 
				{
				//assert(0);
				//unsigned char mess_s;
				//unsigned char mess_len;
				//char mess[256];
				//fread(&mess_s, 1,1, f);
				//fread(&mess_len, 1,1, f);
				//fread(mess, mess_len, 1, f);
				}
				break;

			case 0x32:  //Archive Info 
				{
				//assert(0);
				//unsigned short block_size;
				//unsigned char n_strings;
				//
				//unsigned char text_id;
				//unsigned char text_len;
				//unsigned char text[256];
				//
				//fread(&block_size, sizeof(short), 1, f);
				//fread(&n_strings, 1, 1, f);
				//while (n_strings--)
				//{
				//	fread(&text_id, 1,1,f);
				//	fread(&text_len, 1,1,f);
				//	fread(text, text_len,1,f);
				//}
				}
				break;

			case 0x33:  //Hardware Type 
				{
				//assert(0);
				//unsigned char n_machines;
				//
				//unsigned char hw_type;
				//unsigned char hw_id;
				//unsigned char hw_value;
				//
				//fread(&n_machines, 1,1, f);
				//while (n_machines--)
				//{
				//	fread(&hw_type, 1,1, f);
				//	fread(&hw_id, 1,1, f);
				//	fread(&hw_value, 1,1, f);
				//
				//}
				}
				break;

			case 0x34:  //Emulation Info 
				{
				//assert(0);
				//EMULATION_DATA data;
				//fread(&data, sizeof(EMULATION_DATA), 1, f);
				}
				break;

			case 0x35:  //Custom Info Block 
				{
				//assert(0);
				//char id_string[10];
				//fread(id_string, 10, 1, f);
				//fread(&length, sizeof(long), 1, f);
				//fseek(f, length, SEEK_CUR);
				}
				break;

			case 0x40:  //Snapshot Block 
				{
				//assert(0);
				//unsigned char snapshot_type;
				//unsigned char snapshot_length[3];
				//long data_len;
				//
				//fread(&snapshot_type, 1,1, f);
				//fread(snapshot_length, 3,1, f);
				//data_len = calc_length(snapshot_length);
				//fseek(f, data_len, SEEK_CUR);
				}
				break;

			case 0x5A:  //(90 dec, ASCII Letter `Z') 
				//fread(&header, sizeof(TZX_HEADER)-1, 1, f);
				break;

			default:
				//fread(&length, sizeof(long), 1, f);
				//fseek(f, length, SEEK_CUR);
				break;

		}
		curr_entry = curr_entry->next;
	}
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
unsigned char TAPE::get_next_bit(unsigned int elapsed)
{
	while (elapsed > 0)
	{
		if (elapsed < (unsigned int)tape.countdown)
		{
			tape.countdown -= elapsed;
			break;
		}
		else
		{
			elapsed -= tape.countdown;
			switch (tape.state)
			{
				case TS_STOPPED:
					tape.countdown = 0;
					elapsed = 0;
					break;

				case TS_PILOT:// playing pilot tone.
					tape.bit ^= 1;
					if (tape.no_pilots < tape.pilot_tone) // byte holds number of pilots
					{
						tape.countdown = tape.pilot;
						tape.no_pilots++;
					}
					else
					{
						tape.no_pilots = 0;
						tape.state = TS_SYNC1; // set to sync1 pilot output
						tape.countdown = tape.sync1;
					}
					break;
		        
				case TS_SYNC1:// sync 1
					tape.bit ^= 1;
					tape.state = TS_SYNC2; // set to sync2 pilot output
					tape.countdown = tape.sync2;
					break;
		        
				case TS_SYNC2:// sync 2
					tape.bit ^= 1;
					tape.state = TS_DATA; // set to data byte(s) output
					if (*tape.byte_ptr & 0x80) // set next pilot length
						tape.countdown = tape.one;
					else
						tape.countdown = tape.zero;
		        
					tape.pulses_done = 2; // *2* edges per data bit, one on, one off
					tape.bit_counter = 0x80; // start with the full byte
					tape.bit_limit = 1;
					break;
		        
				case TS_DATA:// // data bytes out
					tape.bit ^= 1;
					tape.pulses_done--;
					if (!tape.pulses_done) // done both pulses for this bit?
					{
						if (tape.bit_counter > tape.bit_limit) // done all the bits for this byte?
						{
							tape.bit_counter>>=1;
							tape.pulses_done = 2;
							if (*tape.byte_ptr & tape.bit_counter)
								tape.countdown = tape.one;
							else
								tape.countdown = tape.zero;
						}
						else // all bits done, setup for next byte
						{
							tape.byte_ptr++;
							if (tape.byte_ptr < tape.byte_start+tape.block_len) // last byte?
							{
								if (tape.byte_ptr == tape.byte_start+tape.block_len - 1)
									tape.bit_limit = 1<<(8 - tape.used_bits); // if so, set up the last bits used
								else
									tape.bit_limit = 1; // else use full 8 bits
		                    
								tape.bit_counter = 0x80;
								tape.pulses_done = 2;
								if (*tape.byte_ptr & 0x80)
									tape.countdown = tape.one;
								else
									tape.countdown = tape.zero;
							}
							else
							{
								if (tape.pause_ms > 0)
								{
									tape.countdown = tape.pause_ms * 3500;
									tape.state = TS_END; // set to pause_ms output
								}
								else
								{
									next_tape_block();
								}
							}
						}
					}
					else // not done both pilots, flip the ear bit next time
					{
						if (*tape.byte_ptr & tape.bit_counter)
							tape.countdown = tape.one;
						else
							tape.countdown = tape.zero;
					}
        			break;

				case TS_TONE:
					tape.bit ^= 1;
					if (tape.no_pilots < tape.pilot_tone)
					{
						tape.countdown = tape.pilot;
						tape.no_pilots++;
					}
					else
					{
						next_tape_block();
					}
					break;

				case TS_MULTITONE:
					tape.bit ^= 1;
					if (tape.pulses_done < tape.pulse_count)
					{
						tape.countdown = *tape.pulse_ptr++;
						tape.pulses_done++;
					}
					else
					{
						next_tape_block();
					}
					break;

				case TS_END:// end pause_ms output
					next_tape_block();
					break;

				default:
					next_tape_block();
			}
		}
	}

	return tape.bit;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::start_tape(void)
{
	next_tape_block();
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::stop_tape(void)
{
	tape.state = TS_STOPPED;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::init_tape(void)
{
	tape.state = TS_STOPPED;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::ff_tape(void)
{
	if (curr_entry->next)
		curr_entry = curr_entry->next;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::rew_tape(void)
{
	if (curr_entry->prev)
		curr_entry = curr_entry->prev;
}

//--------------------------------------------------------------------------------------
//
//--------------------------------------------------------------------------------------
void TAPE::reset_tape(void)
{
	tape.state = TS_STOPPED;
	curr_entry = curr_tape;
}
