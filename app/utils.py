from datetime import date, datetime
from decimal import Decimal
from typing import List, Dict, Any
import pyodbc
from fastapi import HTTPException

def rows_to_dicts(cursor: pyodbc.Cursor) -> List[Dict[str, Any]]:
    """Fetch all rows from current result set into a list[dict], JSON-safe."""
    if cursor.description is None:
        return []
    cols = [d[0] for d in cursor.description]
    out = []
    for row in cursor.fetchall():
        rec = {}
        for c, v in zip(cols, row):
            if isinstance(v, Decimal):
                v = float(v)
            elif isinstance(v, (date, datetime)):
                v = v.isoformat()
            rec[c] = v
        out.append(rec)
    return out

def raise_http_from_pyodbc(err: pyodbc.Error):
    try:
        sqlstate = err.args[0]
        msg = err.args[1] if len(err.args) > 1 else str(err)
        detail = f"{sqlstate}: {msg}"
    except Exception:
        detail = str(err)
    raise HTTPException(status_code=400, detail=detail)
