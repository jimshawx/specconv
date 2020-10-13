//---------------------------------------------------------------------------------------
// (C) Copyright 2004 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

enum
{
	EMU_STOP,
	EMU_RUN,
	EMU_STEP,
	EMU_STEPINTO,
};

void set_emu_state(int state);
void set_rom_menu(int machine_no);
char *get_working_folder(void);

#define UI_FONT_NAME "Consolas"
