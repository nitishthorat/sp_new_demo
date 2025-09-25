import json
import pyodbc
from fastapi import APIRouter, HTTPException
from fastapi.encoders import jsonable_encoder
from fastapi.responses import JSONResponse

from ....db import get_conn
from ....schemas import CreateOrderIn
from ....utils import rows_to_dicts, raise_http_from_pyodbc

router = APIRouter(prefix="/sp", tags=["orders"])

@router.post("/orders", response_model=dict)
def create_order(payload: CreateOrderIn):
    """
    Calls dbo.usp_create_order(@customer_id, @shipping_add_id, @order_status, @items_json)
    Expects:
      1) header row with order_total
      2) item rows with line_total
    """
    items_payload = [{"product_id": i.product_id, "quantity": i.qty} for i in payload.items]
    items_json = json.dumps(items_payload)

    try:
        with get_conn() as conn:
            conn.autocommit = True
            conn.timeout = 15  # statement timeout in seconds

            cur = conn.cursor()
            cur.execute("SET LOCK_TIMEOUT 5000;")  # 5s lock wait max

            cur.execute(
                "EXEC dbo.usp_create_order ?, ?, ?, ?",
                payload.customer_id,
                payload.shipping_add_id,
                payload.order_status,
                items_json,
            )

            header = rows_to_dicts(cur)
            items = rows_to_dicts(cur) if cur.nextset() else []

            data = {"header": header[0] if header else None, "items": items}
            return JSONResponse(content=jsonable_encoder(data))

    except pyodbc.Error as e:
        raise_http_from_pyodbc(e)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
