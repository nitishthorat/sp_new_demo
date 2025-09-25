import pyodbc
from . import config

def get_conn() -> pyodbc.Connection:
    cnxn_str = (
        "Driver={ODBC Driver 18 for SQL Server};"
        f"Server={config.SQLSERVER_HOST},{config.SQLSERVER_PORT};"
        f"Database={config.SQLSERVER_DB};"
        f"Uid={config.SQLSERVER_USER};Pwd={config.SQLSERVER_PWD};"
        f"Encrypt={config.SQL_ENCRYPT};TrustServerCertificate={config.SQL_TSC};"
        "Connection Timeout=5;"
    )
    return pyodbc.connect(cnxn_str)
