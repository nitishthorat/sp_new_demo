import os
from dotenv import load_dotenv

load_dotenv()

SQLSERVER_HOST = os.getenv("SQLSERVER_HOST", "127.0.0.1")
SQLSERVER_PORT = int(os.getenv("SQLSERVER_PORT", "11433"))
SQLSERVER_DB   = os.getenv("SQLSERVER_DB", "shop_db")
SQLSERVER_USER = os.getenv("SQLSERVER_USER", "sa")
SQLSERVER_PWD  = os.getenv("SQLSERVER_PASSWORD", "Str0ng!Passw0rd")
SQL_ENCRYPT    = os.getenv("SQL_ENCRYPT", "yes")  # yes/no
SQL_TSC        = os.getenv("SQL_TRUST_CERT", "yes")  # yes/no

CORS_ALLOW_ORIGINS = os.getenv("CORS_ALLOW_ORIGINS", "*").split(",")
