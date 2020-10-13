//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

void gen_rom_labels(void);
const char *get_calculator_label(unsigned char b);
void dedupe(void);

typedef enum
{
	LBL_SUB,
	LBL_JUMP
} LABEL_TYPE;

void format_label(char *dst, size_t len, unsigned short address, LABEL_TYPE type);