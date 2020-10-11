//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdlib.h>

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
	//public
	void *rows;
	int count;

	//don't mess with these
	int n_strings;
	char **strings;
	size_t rowsize;

} DB_RES;

typedef enum
{
	LIBRARY=0,
	AUTO=1,
	MANUAL=2,
	BUILTIN=3,
	ANALYSIS=4,
} ZX_SOURCE;

typedef struct
{
	int id;
	ZXTIME time;
	unsigned short address;
	char *name;
	int dbid;
	ZX_SOURCE source;
} ZX_LABEL;

typedef enum
{
	UNKNOWN=0,//treated as code
	CODE=1,//code
	DEFB=2,//byte
	DEFW=3,//word
	DEFA=4,//address (word, but might be a label)
	DEFM=5,//message (unterminated, 0 terminated or +80h terminated)
	DEFS=6,//space
	STRUCT=7,//pre-defined structure
	DEFC=8,//calculator byte
} ZX_DATA_TYPE;

typedef struct
{
	int id;
	ZXTIME time;
	ZX_DATA_TYPE type;
	unsigned short address;
	unsigned int size;
	int dbid;
	ZX_SOURCE source;
	int structid;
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
int get_label_by_name(char *name, ZX_LABEL *zx);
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

void bulk_insert_begin(void);
void bulk_insert_end(void);
