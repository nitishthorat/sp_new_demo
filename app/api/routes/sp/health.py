from fastapi import APIRouter
from ....db import get_conn

router = APIRouter(tags=["health"])

@router.get("/db-ping")
def db_ping():
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute("SELECT 1")
        return {"ok": True, "one": cur.fetchone()[0]}
