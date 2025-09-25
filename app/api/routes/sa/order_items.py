# app/api/routes/sa/order_items.py
from __future__ import annotations
from decimal import Decimal
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy import select, func, cast, Numeric, update, delete, insert
from sqlalchemy.orm import Session
from sqlalchemy.exc import IntegrityError, SQLAlchemyError

from ....database import get_session
from .... import models, schemas

router = APIRouter(prefix="/orders", tags=["orders"])

def _order_exists(db: Session, order_id: int) -> bool:
    return db.execute(
        select(models.Order.order_id).where(models.Order.order_id == order_id)
    ).scalar_one_or_none() is not None

def _product_price_if_active(db: Session, product_id: int) -> Decimal | None:
    row = db.execute(
        select(models.Product.price)
        .where(models.Product.product_id == product_id, models.Product.active == True)  # noqa: E712
    ).scalar_one_or_none()
    return row

def _fetch_items_and_total(db: Session, order_id: int) -> tuple[list[schemas.OrderItemRow], Decimal]:
    rows = db.execute(
        select(
            models.OrderItem.order_id,
            models.OrderItem.product_id,
            models.OrderItem.quantity,          # <-- fixed here
            models.OrderItem.unit_price,
        ).where(models.OrderItem.order_id == order_id)
        .order_by(models.OrderItem.product_id)
    ).all()

    items = [
        schemas.OrderItemRow(
            order_id=r.order_id,
            product_id=r.product_id,
            quantity=r.quantity,               # <-- fixed here
            unit_price=Decimal(r.unit_price),
        )
        for r in rows
    ]

    total_row = db.execute(
        select(
            cast(
                func.coalesce(func.sum(models.OrderItem.quantity * models.OrderItem.unit_price), 0),
                Numeric(18, 2)
            )
        ).where(models.OrderItem.order_id == order_id)
    ).scalar_one()

    return items, Decimal(total_row)

@router.post("/items", response_model=schemas.OrderItemsWithTotal, status_code=status.HTTP_200_OK)
def add_or_update_order_item(payload: schemas.OrderItemDeltaIn, db: Session = Depends(get_session)):
    # Guards mirroring THROWs in the proc
    if payload.qty_delta == 0:
        raise HTTPException(status_code=400, detail="qty_delta cannot be zero.")

    if not _order_exists(db, payload.order_id):
        raise HTTPException(status_code=400, detail="Invalid order_id.")

    price = _product_price_if_active(db, payload.product_id)
    if price is None:
        raise HTTPException(status_code=400, detail="Invalid or inactive product_id.")

    try:
        with db.begin_nested():
            existing = db.execute(
                select(models.OrderItem.quantity, models.OrderItem.unit_price)   # <-- fixed here
                .where(
                    models.OrderItem.order_id == payload.order_id,
                    models.OrderItem.product_id == payload.product_id,
                )
            ).one_or_none()

            if existing:
                new_qty = int(existing.quantity) + int(payload.qty_delta)        # <-- fixed here

                if new_qty <= 0:
                    db.execute(
                        delete(models.OrderItem).where(
                            models.OrderItem.order_id == payload.order_id,
                            models.OrderItem.product_id == payload.product_id,
                        )
                    )
                else:
                    db.execute(
                        update(models.OrderItem)
                        .where(
                            models.OrderItem.order_id == payload.order_id,
                            models.OrderItem.product_id == payload.product_id,
                        )
                        .values(quantity=new_qty, unit_price=price)             # <-- fixed here
                    )
            else:
                if payload.qty_delta < 1:
                    raise HTTPException(status_code=400, detail="Cannot add a new line with non-positive qty.")
                db.execute(
                    insert(models.OrderItem).values(
                        order_id=payload.order_id,
                        product_id=payload.product_id,
                        quantity=payload.qty_delta,                             # <-- fixed here
                        unit_price=price,
                    )
                )

        db.commit()

    except HTTPException:
        raise
    except IntegrityError:
        db.rollback()
        raise HTTPException(status_code=409, detail="Integrity error while updating order item.")
    except SQLAlchemyError:
        db.rollback()
        raise HTTPException(status_code=500, detail="Database error while updating order item.")

    items, order_total = _fetch_items_and_total(db, payload.order_id)
    return schemas.OrderItemsWithTotal(items=items, order_total=order_total)
