//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "sqlite/sqlite3.h"

#include "daos.h"
#include "logger.h"

static int init_and_upgrade_schema(sqlite3 *db);
static void test(void);

int db_init(void)
{
	sqlite3 *db;
	int err;

	err = sqlite3_open("databases/quazatron.db", &db);
	assert(err == SQLITE_OK);

	elog("%s\n", sqlite3_libversion());

	err = init_and_upgrade_schema(db);

	sqlite3_close(db);

	return err;
}

/*
int db_callback(void *args, int num_columns, char **column_text_ptr, char **column_name_ptr)
{
	args;
	//if (args) elog("%s\n", args);
	while (num_columns--)
	{
		elog("%s %s\n", *column_name_ptr++, *column_text_ptr++);
	}
	//success
	return 0;
}

*/

void db_shutdown(void)
{

}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#include "stats.h"

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
#define MAX_ROW_COUNT 1000000

typedef double ZXTIME;

typedef struct
{
	int version;
	ZXTIME time;
	char *description;
} ZX_SCHEMA;

const char SCHEMA_create[] = "create table zxschema (version int primary key not null, time real not null, description text); insert into zxschema values (0,strftime('%Y-%m-%d %H:%M:%f','now'),'initial schema');";
void SCHEMA_map_in(ZX_SCHEMA *zx, sqlite3_stmt *stmt)
{
	zx->version = sqlite3_column_int(stmt, 0);
	zx->time = sqlite3_column_double(stmt, 1);
	zx->description = _strdup((const char *)sqlite3_column_text(stmt, 2));
}
void SCHEMA_map_out(ZX_SCHEMA *zx, sqlite3_stmt *stmt)
{
	sqlite3_bind_int(stmt, 1, zx->version);
	sqlite3_bind_double(stmt, 2, zx->time);
	sqlite3_bind_text(stmt, 3, zx->description, -1, NULL);
}

typedef struct
{
	int id;
	ZXTIME time;
	unsigned short address;
	char *name;
} ZX_LABEL;

const char LABEL_create[] = "create table zxlabel (id int primary key not null autoincrement, time real not null, address int not null, name text not null);";
void LABEL_map_in(ZX_LABEL *zx, sqlite3_stmt *stmt)
{
	zx->id = sqlite3_column_int(stmt, 0);
	zx->time = sqlite3_column_double(stmt, 1);
	zx->address = (unsigned short)sqlite3_column_int(stmt, 2);
	zx->name = _strdup((const char *)sqlite3_column_text(stmt, 3));
}
void LABEL_map_out(ZX_LABEL *zx, sqlite3_stmt *stmt)
{
	sqlite3_bind_int(stmt, 1, zx->id);
	sqlite3_bind_double(stmt, 2, zx->time);
	sqlite3_bind_int(stmt, 3, zx->address);
	sqlite3_bind_text(stmt, 4, zx->name, -1, NULL);
}

typedef struct
{
	int id;
	ZXTIME time;
	MK_TYPE type;
	unsigned short address;
	unsigned short size;
} ZX_TYPE;

const char TYPE_create[] = "create table zxtype (id int primary key not null autoincrement, time real not null, type int not null, address int not null, size int not null);";

void TYPE_map_in(ZX_TYPE *zx, sqlite3_stmt *stmt)
{
	zx->id = sqlite3_column_int(stmt, 0);
	zx->time = sqlite3_column_double(stmt, 1);
	zx->type = sqlite3_column_int(stmt, 2);
	zx->address = (unsigned short)sqlite3_column_int(stmt, 3);
	zx->size = (unsigned short)sqlite3_column_int(stmt, 4);
}
void TYPE_map_out(ZX_TYPE *zx, sqlite3_stmt *stmt)
{
	//sqlite3_bind_int(stmt, 1, zx->id);
	//sqlite3_bind_double(stmt, 2, zx->time);
	sqlite3_bind_int(stmt, 3, zx->type);
	sqlite3_bind_int(stmt, 4, zx->address);
	sqlite3_bind_int(stmt, 5, zx->size);
}

void save_ZXTYPE(sqlite3 *db, ZX_TYPE *zx)
{
	int err;
	sqlite3_stmt *stmt;
	err = sqlite3_prepare_v2(db, "insert into zxtype (time, type, address, size) values (strftime('%Y-%m-%d %H:%M:%f','now'),?,?,?);", -1, &stmt, NULL);
	TYPE_map_out(zx, stmt);
	sqlite3_step(stmt);
	sqlite3_finalize(stmt);
}

ZX_TYPE *search_ZXTYPE(sqlite3 *db)
{
	ZX_TYPE *rv = malloc(MAX_ROW_COUNT * sizeof * rv), *rvptr = rv;
	
	int err;
	sqlite3_stmt *stmt;

	err = sqlite3_prepare_v2(db, "select * from zxtype;", -1, &stmt, NULL);

	while (sqlite3_step(stmt) == SQLITE_ROW)
		TYPE_map_in(rvptr++, stmt);
	
	sqlite3_finalize(stmt);
	
	return realloc(rv, (char *)rvptr - (char *)rv);
}

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
typedef struct
{
	int version;
	const char *const description;
	const char *const updatesql;
} SCHEMA_UPGRADE;

const SCHEMA_UPGRADE schema_upgrades[] =
{
	{1,"add indexes", "create table indexes (id int);"}
};

//---------------------------------------------------------------------------------------
//
//---------------------------------------------------------------------------------------
typedef struct
{
	const char *const name;
	const char *const createsql;
} ZX_TABLE;

const ZX_TABLE schema_creators[] =
{
	{"zxschema", SCHEMA_create},
	{"zxlabel", LABEL_create},
	{"zxtype", TYPE_create}
};

static int begin(sqlite3 *db)
{
	return sqlite3_exec(db, "begin transaction;", NULL, NULL, NULL);
}

static int rollback(sqlite3 *db)
{
	return sqlite3_exec(db, "rollback;", NULL, NULL, NULL);
}

static int commit(sqlite3 *db)
{
	return sqlite3_exec(db, "commit;", NULL, NULL, NULL);
}

static int exec(sqlite3 *db, char *sql)
{
	return sqlite3_exec(db, sql, NULL, NULL, NULL);
}

static int immediate(sqlite3 *db, const char *const sql)
{
	int err;
	sqlite3_stmt *res;

	err = sqlite3_prepare_v2(db, sql, -1, &res, NULL);
	if (err != SQLITE_OK)
		return -1;

	int value = -1;
	err = sqlite3_step(res);

	if (err == SQLITE_ROW)
		value = sqlite3_column_int(res, 0);

	sqlite3_finalize(res);

	return value;
}

static int immediatestatement(sqlite3_stmt *res)
{
	int err;

	int value = -1;
	err = sqlite3_step(res);

	if (err == SQLITE_ROW)
		value = sqlite3_column_int(res, 0);

	sqlite3_finalize(res);

	return value;
}

static int init_schema(sqlite3 *db)
{
	int err;

	//initial state is all or nothing

	sqlite3_stmt *res;
	err = sqlite3_prepare_v2(db, "select count(*) from sqlite_master where type = 'table' and name = ?;", -1, &res, NULL);
	sqlite3_bind_text(res, 1, schema_creators[0].name, -1, NULL);
	int table_exists = immediatestatement(res) > 0;
	if (table_exists)
		return 0;

	err = begin(db);
	if (err != SQLITE_OK)
		return -1;

	for (int i = 0; i < sizeof schema_creators / sizeof * schema_creators; i++)
	{
		err = sqlite3_exec(db, schema_creators[i].createsql, NULL, NULL, NULL);
		if (err != SQLITE_OK)
		{
			rollback(db);
			return -1;
		}
	}

	err = commit(db);
	return err != SQLITE_OK;
}

static int upgrade_schema(sqlite3 *db)
{
	int err;

	int version = immediate(db, "select version from zxschema;");
	if (version == -1)
		return -1;

	for (int i = 0; i < sizeof schema_upgrades / sizeof * schema_upgrades; i++)
	{
		if (schema_upgrades->version <= version)
			continue;

		//each upgrade is all or nothing

		err = begin(db);
		if (err != SQLITE_OK)
			return -1;

		err = sqlite3_exec(db, schema_upgrades[i].updatesql, NULL, NULL, NULL);
		if (err != SQLITE_OK)
		{
			rollback(db);
			return -1;
		}

		sqlite3_stmt *stmt;
		err = sqlite3_prepare_v2(db, "insert into zxschema values (?,strftime('%Y-%m-%d %H:%M:%f','now'),?);", -1, &stmt, NULL);
		sqlite3_bind_int(stmt, 1, schema_upgrades[i].version);
		sqlite3_bind_text(stmt, 2, schema_upgrades[i].description, -1, NULL);
		err = sqlite3_step(stmt);
		sqlite3_finalize(stmt);
		if (err != SQLITE_OK)
		{
			rollback(db);
			return -1;
		}

		err = commit(db);
		if (err != SQLITE_OK)
			return -1;
	}
	return 0;
}

static int init_and_upgrade_schema(sqlite3 *db)
{
	if (init_schema(db) == -1)
		return -1;

	if (upgrade_schema(db) == -1)
		return -1;

	return 0;
}




void test(void)
{
	sqlite3 *db;
	int err;

	err = sqlite3_open("databases/quazatron.db", &db);
	assert(err == SQLITE_OK);

	ZX_TYPE p;
	p.size = 1;
	p.address = 16384;
	p.type = MK_DATA_WR | MK_DATA_RD;
	save_ZXTYPE(db, &p);

	p.size = 768;
	p.address = 22528;
	p.type = MK_DATA_WR | MK_DATA_RD;
	save_ZXTYPE(db, &p);

	ZX_TYPE *tt = search_ZXTYPE(db);
	tt;

	sqlite3_close(db);
}
