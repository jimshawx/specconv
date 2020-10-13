//---------------------------------------------------------------------------------------
// (C) Copyright 2020 James Shaw. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <string.h>

#include "daos.h"
#include "settings.h"
#include "logger.h"

void get_settings(void)
{
	DB_RES *res = search_settings(NULL);

	ZX_SETTING *setting = (ZX_SETTING *)res->rows;

	while (res->count--)
	{
		if (setting->valuestring)
			elog("%s : %s\n", setting->name, setting->valuestring);
		else
			elog("%s : %d\n", setting->name, setting->valueint);
		setting++;
	}
	free_result(res);
}

int get_setting_int(char *name, int dflt)
{
	int rv;
	DB_RES *res = search_settings(name);
	if (res->count == 1)
	{
		ZX_SETTING *setting = (ZX_SETTING *)res->rows;
		rv = setting->valueint;
	}
	else
	{
		update_setting(name, dflt, NULL);
		rv = dflt;
	}
	free_result(res);
	return dflt;
}

char *get_setting_string(char *name, char *dflt)
{
	static char value[1000];
	value[0] = '\0';

	DB_RES *res = search_settings(name);
	if (res->count == 1)
	{
		ZX_SETTING *setting = (ZX_SETTING *)res->rows;
		if (setting->valuestring) strcpy_s(value, 1000, setting->valuestring);
	}
	else if (dflt)
	{
		update_setting(name, 0, dflt);
		strcpy_s(value, 1000, dflt);
	}
	free_result(res);
	return value;
}

int update_setting(char *name, int valueint, char *valuestring)
{
	DB_RES *res = search_settings(name);
	ZX_SETTING setting;

	if (res->count == 1)
		setting.id = ((ZX_SETTING *)res->rows)[0].id;
	else
		setting.id = 0;

	free_result(res);

	setting.name = name;
	setting.valueint = valueint;
	setting.valuestring = valuestring;

	return save_or_update_setting(&setting);
}
