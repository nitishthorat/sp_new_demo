# app/api/routes/sa/order_status.py
from __future__ import annotations
from fastapi import APIRouter, Depends, HTTPException, status
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

# 👇 Adjust these two imports to your project layout
from ....database import get_session               # e.g., app/db.py exposes get_session
from ....models import Order                 # e.g., app/models.py defines Order ORM

router = APIRouter(prefix="/orders", tags=["orders"])

# -----------------------------
# Local request/response schemas
# -----------------------------
class UpdateOrderStatusIn(BaseModel):
    order_id: int
    new_status: str = Field(min_length=1, max_length=30)

class UpdateOrderStatusOut(BaseModel):
    order_id: int
    order_status: str


# -----------------------------
# CRUD logic (in the same file)
# -----------------------------
FINAL_STATES = {"Delivered", "Cancelled"}  # business rule: final -> cannot change to non-final

def _update_order_status(db: Session, *, order_id: int, new_status: str) -> Order:
    # 1) Load order
    order = db.query(Order).filter(Order.order_id == order_id).first()
    if not order:
        raise HTTPException(status_code=404, detail="Invalid order_id.")

    old_status = order.order_status

    # 2) Guard: if currently final, only allow switching among finals
    if old_status in FINAL_STATES and new_status not in FINAL_STATES:
        raise HTTPException(
            status_code=400,
            detail="Cannot change status from final state."
        )

    # 3) Update & persist
    order.order_status = new_status
    db.commit()
    db.refresh(order)
    return order


# -----------------------------
# Router endpoint
# -----------------------------
@router.put("/status", response_model=UpdateOrderStatusOut, status_code=status.HTTP_200_OK)
def update_order_status(payload: UpdateOrderStatusIn, db: Session = Depends(get_session)):
    order = _update_order_status(db, order_id=payload.order_id, new_status=payload.new_status)
    return UpdateOrderStatusOut(order_id=order.order_id, order_status=order.order_status)
