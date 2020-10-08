//---------------------------------------------------------------------------------------
// (C) Copyright James Shaw 2020. All Rights Reserved.
//---------------------------------------------------------------------------------------
#include <stdio.h>
#include <string.h>

#include "sqlite/sqlite3.h"

#include "daos.h"
#include "database.h"
#include "logger.h"

static sqlite3 *database = NULL;
static int databaseid = -1;

void daos_init(void)
{
	database = db_init();
}

void daos_shutdown()
{
	db_shutdown();
	database = NULL;
}

DB_RES *search_databases(void)
{
	return search_ZXDB(database);
}

DB_RES *search_labels(void)
{
	return search_ZXLABEL_by_dbid(database, databaseid);
}

DB_RES *search_types(void)
{
	return search_ZXTYPE_by_dbid(database, databaseid);
}

void free_result(DB_RES *res)
{
	db_free(res);
}

int open_db(char *name)
{
	databaseid = get_ZXDB_id_by_name(database, name);
	return databaseid;
}

int create_db(char *name)
{
	if (strlen(name) + 1 >= MAX_DB_NAME_LEN)
		return -1;

	int existingid = get_ZXDB_id_by_name(database, name);
	if (existingid == -1)
	{
		ZX_DB db;
		db.name = name;
		databaseid = save_ZXDB(database, &db);
		return databaseid;
	}
	return -1;
}

int delete_db(char *name)
{
	int deletedbid = get_ZXDB_id_by_name(database, name);
	if (deletedbid == -1)
		return -1;
	return delete_ZXDB(database, deletedbid);
}

void merge_db(char *name)
{
	int mergedbid = get_ZXDB_id_by_name(database, name);
	DB_RES *labels = search_ZXLABEL_by_dbid(database, mergedbid);
	DB_RES *types = search_ZXTYPE_by_dbid(database, mergedbid);
	save_ZXLABEL_batch(database, (ZX_LABEL *)labels->rows, labels->count);
	save_ZXTYPE_batch(database, (ZX_TYPE *)types->rows, types->count);
	free_result(labels);
	free_result(types);
}

void close_db(void)
{
	databaseid = -1;
}

char *get_db_name()
{
	static char dbname[MAX_DB_NAME_LEN];

	DB_RES *res = get_ZXDB_by_dbid(database, databaseid);
	if (res->count == 1)
	{
		strcpy_s(dbname, MAX_DB_NAME_LEN, ((ZX_DB *)res->rows)[0].name);
		return dbname;
	}
	return NULL;
}

// https://github.com/DaveGamble/cJSON
#include "cjson/cjson.h"

int export_db(char *filename)
{
	DB_RES *db = get_ZXDB_by_dbid(database, databaseid);
	if (db->count == 0)
		return -1;

	DB_RES *labels = search_labels();
	DB_RES *types = search_types();

	ZX_DB *zxdb = (ZX_DB *)db->rows;

	cJSON *json = cJSON_CreateObject();
	cJSON_AddStringToObject(json, "name", zxdb->name);

	cJSON *jsonlabels = cJSON_AddArrayToObject(json, "labels");
	ZX_LABEL *l = (ZX_LABEL *)labels->rows;
	for (int i = 0; i < labels->count; i++, l++)
	{
		cJSON *label = cJSON_CreateObject();
		cJSON_AddNumberToObject(label, "address", l->address);
		cJSON_AddStringToObject(label, "name", l->name);
		cJSON_AddItemToArray(jsonlabels, label);
	}

	cJSON *jsontypes = cJSON_AddArrayToObject(json, "types");
	ZX_TYPE *t = (ZX_TYPE *)types->rows;
	for (int i = 0; i < types->count; i++, t++)
	{
		cJSON *type = cJSON_CreateObject();
		cJSON_AddNumberToObject(type, "address", t->address);
		cJSON_AddNumberToObject(type, "size", t->size);
		cJSON_AddNumberToObject(type, "type", t->type);
		cJSON_AddItemToArray(jsontypes, type);
	}

	free_result(types);
	free_result(labels);
	free_result(db);

	char *string = cJSON_Print(json);
	//elograw(string);

	FILE *f;
	fopen_s(&f, filename, "w");
	if (f != NULL)
	{
		fputs(string, f);
		fclose(f);
	}

	cJSON_Delete(json);

	if (f == NULL)
		return -1;

	return 0;
}

int import_db(char *filename)
{
	FILE *f;
	int rv;

	fopen_s(&f, filename, "rb");
	if (f == NULL)
		return -1;

	char *source;
	long len;

	fseek(f, 0, SEEK_END);
	len = ftell(f);
	source = malloc(len);
	if (!source)
	{
		fclose(f);
		return -1;
	}

	fseek(f, 0, SEEK_SET);
	fread(source, len, 1, f);
	fclose(f);
	
	cJSON *json = cJSON_ParseWithLength(source, len);


	cJSON *jdbname = cJSON_GetObjectItemCaseSensitive(json, "name");
	if (!cJSON_IsString(jdbname) || jdbname->valuestring == NULL)
		return -1;

	begin(database);

	if (create_db(jdbname->valuestring) == -1)
	{
		rollback(database);
		return -1;
	}

	cJSON *labels = cJSON_GetObjectItemCaseSensitive(json, "labels");
	if (cJSON_IsArray(labels))
	{
		cJSON *label;
		cJSON_ArrayForEach(label, labels)
		{
			cJSON *jaddress = cJSON_GetObjectItemCaseSensitive(label, "address");
			cJSON *jname = cJSON_GetObjectItemCaseSensitive(label, "name");
			if (!cJSON_IsNumber(jaddress) ||
				!cJSON_IsString(jname) ||
				jname->valuestring == NULL)
				goto fail;

			ZX_LABEL zx;
			zx.address = (unsigned short)jaddress->valueint;
			zx.name = jname->valuestring;
			zx.dbid = databaseid;

			if (save_ZXLABEL(database, &zx) == -1)
				goto fail;
		}
	}
	cJSON *types = cJSON_GetObjectItemCaseSensitive(json, "types");
	if (cJSON_IsArray(types))
	{
		cJSON *type;
		cJSON_ArrayForEach(type, types)
		{
			cJSON *jaddress = cJSON_GetObjectItemCaseSensitive(type, "address");
			cJSON *jsize = cJSON_GetObjectItemCaseSensitive(type, "size");
			cJSON *jtype = cJSON_GetObjectItemCaseSensitive(type, "type");

			if (!cJSON_IsNumber(jaddress) ||
				!cJSON_IsNumber(jsize) ||
				!cJSON_IsNumber(jtype))
				goto fail;

			ZX_TYPE zx;
			zx.address = (unsigned short)jaddress->valueint;
			zx.size = (unsigned short)jsize->valueint;
			zx.type = (MK_TYPE)jtype->valueint;
			zx.dbid = databaseid;

			if (save_ZXTYPE(database, &zx) == 01)
				goto fail;
		}
	}
	commit(database);
	rv = 0;
	goto success;

fail:
	rollback(database);
	databaseid = -1;
	rv = -1;

success:

	cJSON_Delete(json);
	free(source);
	
	return rv;
}

