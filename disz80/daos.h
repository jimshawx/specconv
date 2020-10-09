//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>

#include "stats.h"

#define MAX_DB_NAME_LEN 100

typedef double ZXTIME;

typedef struct
{
	int id;
	ZXTIME time;
	char *name;
} ZX_DB;

typedef struct
{
	void *rows;
	int count;

	int n_strings;
	char **strings;
	size_t rowsize;

} DB_RES;

typedef struct
{
	int id;
	ZXTIME time;
	unsigned short address;
	char *name;
	int dbid;
} ZX_LABEL;

typedef struct
{
	int id;
	ZXTIME time;
	MK_TYPE type;
	unsigned short address;
	unsigned short size;
	int dbid;
} ZX_TYPE;

typedef struct
{
	int id;
	char *name;
	int valueint;
	char *valuestring;
} ZX_SETTING;

void daos_init(void);
void daos_shutdown(void);

DB_RES *search_databases(void);
DB_RES *search_labels(void);
DB_RES *search_types(void);
DB_RES *search_settings(char *name);
int save_or_update_setting(ZX_SETTING *setting);

int save_label(ZX_LABEL *zx);
int save_type(ZX_TYPE *zx);

void free_result(DB_RES *res);

int open_db(char *name);
void merge_db(char *name);
int create_db(char *name);
int delete_db(char *name);
void close_db(void);
int export_db(char *filename);
int import_db(char *filename);

char *get_db_name(void);
