#define _WIN32_DCOM
#include <windows.h>

#include <stdlib.h>
#include <stdio.h>

#include "libpq-fe.h"
#include "daos.h"

static PGconn *conn;

#define CONN_STRING "host=localhost port=5432 dbname=superipdev user=postgres password=superip01 client_encoding=UNICODE"

int db_init(void)
{
	WSADATA wsaData;
	WSAStartup(MAKEWORD(2, 2), &wsaData);

	conn = PQconnectdb(CONN_STRING);

	if (PQstatus(conn) != CONNECTION_OK)
	{
		fprintf(stderr, "Connection to database failed: %s",
			PQerrorMessage(conn));
		//exit_nicely(conn);
	}
	test();

	return 0;
}

void db_shutdown(void)
{
	PQfinish(conn);

	WSACleanup();
}

void test(void)
{
	PGresult *res;

	res = PQexec(conn, "BEGIN");
	PQclear(res);

	const char *paramValues[1];
	paramValues[0] = "927e7ee6-9027-47e9-b148-0be036c0c498";

	res = PQexecParams(conn,
		"SELECT * FROM scope WHERE id = $1",
		1,       /* one param */
		NULL,    /* let the backend deduce param type */
		paramValues,
		NULL,    /* don't need param lengths since text */
		NULL,    /* default to all text params */
		0);      /* ask for 0=text, 1=binary results */

	int i = PQntuples(res);
	for (int j = 0; j < i; j++)
	{
		int k=	PQnfields(res);
		for (int m = 0; m < k; m++)
		{
			char tmp[10000];
			sprintf(tmp, "%s %s, ", PQfname(res, m), PQgetvalue(res,j,m));
			OutputDebugString(tmp);
		}
		OutputDebugString("\n");
	}

	PQclear(res);

	res = PQexec(conn, "END");
	PQclear(res);
}
