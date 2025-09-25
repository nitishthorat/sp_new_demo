import json
from decimal import Decimal
from datetime import date, datetime
from typing import Any, Dict, List

from fastapi import APIRouter, HTTPException, Path
from fastapi.encoders import jsonable_encoder
from fastapi.responses import JSONResponse
from sqlalchemy import exc

from ....database import engine
from ....schemas import GetOrderResponse

router = APIRouter(prefix="/sa", tags=["orders-sqlalchemy"])

def _json_safe(v):
    if isinstance(v, Decimal):
        return float(v)
    if isinstance(v, (date, datetime)):
        return v.isoformat()
    return v

def _rows_to_dicts_dbapi(cursor) -> List[Dict[str, Any]]:
    if cursor.description is None:
        return []
    cols = [d[0] for d in cursor.description]
    out: List[Dict[str, Any]] = []
    for row in cursor.fetchall():
        out.append({c: _json_safe(v) for c, v in zip(cols, row)})
    return out

@router.get("/orders/{order_id}", response_model=GetOrderResponse)
def get_order(order_id: int = Path(..., gt=0)):
    """
    Executes: EXEC dbo.usp_get_order @order_id
    Returns two result sets: header (1 row) and items (N rows).
    """
    try:
        # Use SQLAlchemy Connection as context manager
        with engine.begin() as sa_conn:
            # Get underlying DBAPI (pyodbc) connection for multi-result-set support
            raw = sa_conn.connection.driver_connection
            cursor = raw.cursor()
            try:
                cursor.execute("SET LOCK_TIMEOUT 5000;")
                cursor.execute("EXEC dbo.usp_get_order ?", order_id)

                # 1) header
                header_rows = _rows_to_dicts_dbapi(cursor)
                header = header_rows[0] if header_rows else None

                # 2) items
                items: List[Dict[str, Any]] = []
                if cursor.nextset():
                    items = _rows_to_dicts_dbapi(cursor)

            finally:
                cursor.close()

            return JSONResponse(content=jsonable_encoder({"header": header, "items": items}))

    except exc.SQLAlchemyError as e:
        # driver/connection issues
        raise HTTPException(status_code=500, detail=str(e))
    except Exception as e:
        # Surface SQL errors (e.g., THROW 50031 'Invalid order_id.')
        msg = str(e)
        # You can refine this condition to check specific pyodbc error codes
        if "SQL Server" in msg or "pyodbc" in msg or "Invalid order_id" in msg:
            raise HTTPException(status_code=400, detail=msg)
        raise HTTPException(status_code=500, detail=msg)
