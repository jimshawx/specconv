//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

void gen_rom_labels(void);
const char *get_calculator_label(unsigned char b);
void dedupe(void);
void fill_type_gaps(void);

typedef enum
{
	LBL_SUB,
	LBL_JUMP
} LABEL_TYPE;

void format_label(char *dst, size_t len, unsigned short address, LABEL_TYPE type);

void make_label(const char *labelname, ZX_SOURCE source, unsigned short address);
void make_code(ZX_SOURCE source, unsigned short address);
void make_code_with_size(ZX_SOURCE source, unsigned short address, unsigned int size);
void make_data(ZX_SOURCE source, unsigned short address, unsigned int size);
void make_dataw(ZX_SOURCE source, unsigned short address, unsigned int size);
void make_datac(ZX_SOURCE source, unsigned short address, unsigned int size);
void make_number(ZX_SOURCE source, unsigned short address, unsigned int size);
void make_fpstknumber(ZX_SOURCE source, unsigned short address, unsigned int size);