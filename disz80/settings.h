//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------

void get_settings(void);
int update_setting(char *name, int valueint, char *valuestring);
int get_setting_int(char *name, int dflt);
char *get_setting_string(char *name, char *dflt);
