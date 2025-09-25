from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from . import config
from sqlalchemy.orm import sessionmaker, declarative_base

# Build a URL with the ODBC Driver 18 and security flags
connection_url = URL.create(
    "mssql+pyodbc",
    username=config.SQLSERVER_USER,
    password=config.SQLSERVER_PWD,
    host=f"{config.SQLSERVER_HOST},{config.SQLSERVER_PORT}",
    database=config.SQLSERVER_DB,
    query={
        "driver": "ODBC Driver 18 for SQL Server",
        "Encrypt": config.SQL_ENCRYPT,                # "yes" or "no"
        "TrustServerCertificate": config.SQL_TSC,     # "yes" or "no"
    },
)

# Engine (you can tune pool params as needed)
engine = create_engine(
    connection_url,
    pool_pre_ping=True,
    # Optional timeouts:
    connect_args={"timeout": 5},   # seconds (pyodbc)
    future=True,
)

Base = declarative_base()

# Session factory (sync SQLAlchemy)
SessionLocal = sessionmaker(
    bind=engine,
    autoflush=False,
    autocommit=False,
    future=True,
)

# FastAPI dependency to get a DB session per request
def get_session():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

