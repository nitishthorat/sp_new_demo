# app/routers/orders.py
from __future__ import annotations
from decimal import Decimal
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from sqlalchemy.exc import IntegrityError, SQLAlchemyError
from sqlalchemy import select
from ....database import get_session
from .... import models, schemas

DEV_VERBOSE_ERRORS = True

router = APIRouter(prefix="/orders", tags=["orders"])

# --- CRUD helper inside same file ---
def _prices_for_products(db: Session, product_ids: list[int]) -> dict[int, tuple[Decimal, bool]]:
    rows = db.execute(
        select(models.Product.product_id, models.Product.price, models.Product.active)
        .where(models.Product.product_id.in_(set(product_ids)))
    ).all()
    return {pid: (price, active) for pid, price, active in rows}

def create_order_logic(db: Session, payload: schemas.OrderCreate):
    if not payload.items:
        raise ValueError("No items supplied.")

    product_ids = [it.product_id for it in payload.items]
    price_map = _prices_for_products(db, product_ids)

    active_items = []
    for it in payload.items:
        price_active = price_map.get(it.product_id)
        if price_active and price_active[1]:
            active_items.append(it)

    if not active_items:
        raise LookupError("No valid products were found for the supplied items.")

    try:
        with db.begin_nested():
            order = models.Order(
                customer_id=payload.customer_id,
                shipping_add_id=payload.shipping_add_id,
                order_status=payload.order_status,
            )
            db.add(order)
            db.flush()

            lines = []
            order_total = Decimal("0.00")
            for it in active_items:
                unit_price = price_map[it.product_id][0]
                line_total = (Decimal(it.quantity) * unit_price).quantize(Decimal("0.01"))
                db.add(models.OrderItem(
                    order_id=order.order_id,
                    product_id=it.product_id,
                    quantity=it.quantity,
                    unit_price=unit_price,
                ))
                lines.append(schemas.OrderLineOut(
                    product_id=it.product_id,
                    qty=it.quantity,
                    unit_price=unit_price,
                    line_total=line_total
                ))
                order_total += line_total

        db.commit()
        return order, lines, order_total
    except:
        db.rollback()
        raise

# --- API endpoint ---
@router.post("", response_model=schemas.OrderCreateResponse, status_code=status.HTTP_201_CREATED)
def create_order(payload: schemas.OrderCreate, db: Session = Depends(get_session)):
    try:
        order, lines, order_total = create_order_logic(db, payload)
    except ValueError:
        raise HTTPException(400, "No items supplied.")
    except LookupError:
        raise HTTPException(400, "No valid products were found.")
    except IntegrityError as e:
        db.rollback()
        if DEV_VERBOSE_ERRORS:
            args = getattr(e.orig, "args", None)
            msg = args[1] if isinstance(args, tuple) and len(args) > 1 else str(e.orig)
            raise HTTPException(409, f"Integrity error: {msg}")
        raise HTTPException(409, "Integrity error while creating order.")
    except SQLAlchemyError as e:
        db.rollback()
        # Surface the underlying pyodbc / SQL Server error so we can fix it
        msg = str(e.orig) if hasattr(e, "orig") else str(e)
        raise HTTPException(500, f"Database error: {msg}")
    except Exception as e:
        db.rollback()
        raise HTTPException(500, f"Unexpected error: {e}")

    summary = schemas.OrderSummaryOut(
        order_id=order.order_id,
        customer_id=order.customer_id,
        shipping_add_id=order.shipping_add_id,
        order_status=order.order_status,
        ordered_at=order.ordered_at.isoformat(),
        order_total=order_total,  # Decimal is OK in Pydantic v2; otherwise cast to str
    )
    return schemas.OrderCreateResponse(summary=summary, lines=lines)

