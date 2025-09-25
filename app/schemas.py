from decimal import Decimal
from typing import List, Optional
from pydantic import BaseModel, Field, conint, ConfigDict

class ItemIn(BaseModel):
    product_id: int
    qty: conint(strict=True, gt=0)

class CreateOrderIn(BaseModel):
    customer_id: int
    shipping_add_id: Optional[int] = None
    order_status: str = Field(default="Pending", max_length=30)
    items: List[ItemIn]

class OrderHeaderOut(BaseModel):
    order_id: int
    customer_id: int
    shipping_add_id: Optional[int]
    order_status: str
    ordered_at: str
    order_total: float

class OrderItemOut(BaseModel):
    order_id: int
    product_id: int
    qty: int
    unit_price: float
    line_total: float

class OrderResponse(BaseModel):
    header: Optional[OrderHeaderOut] = None
    items: List[OrderItemOut] = []

class GetOrderHeaderOut(BaseModel):
    order_id: int
    customer_id: int
    shipping_add_id: Optional[int]
    order_status: str
    ordered_at: str
    order_total: float

class GetOrderItemOut(BaseModel):
    order_id: int
    product_id: int
    product_name: str
    qty: int
    unit_price: float
    line_total: float

class GetOrderResponse(BaseModel):
    header: Optional[GetOrderHeaderOut] = None
    items: List[GetOrderItemOut] = []

class OrderItemIn(BaseModel):
    product_id: int
    quantity: int = Field(gt=0)

class OrderCreate(BaseModel):
    customer_id: int
    shipping_add_id: int | None = None
    order_status: str = Field(min_length=1, max_length=30)
    items: list[OrderItemIn] = Field(min_length=1)

class OrderLineOut(BaseModel):
    product_id: int
    qty: int
    unit_price: Decimal
    line_total: Decimal

class OrderSummaryOut(BaseModel):
    model_config = ConfigDict(from_attributes=True)
    order_id: int
    customer_id: int
    shipping_add_id: int | None
    order_status: str
    ordered_at: str
    order_total: Decimal

class OrderCreateResponse(BaseModel):
    summary: OrderSummaryOut
    lines: list[OrderLineOut]

class OrderItemDeltaIn(BaseModel):
    order_id: int
    product_id: int
    qty_delta: int = Field(ne=0)  # cannot be zero

class OrderItemRow(BaseModel):
    order_id: int
    product_id: int
    quantity: int
    unit_price: Decimal

class OrderItemsWithTotal(BaseModel):
    items: list[OrderItemRow]
    order_total: Decimal

class UpdateOrderStatusIn(BaseModel):
    order_id: int
    new_status: str = Field(min_length=1, max_length=30)

class UpdateOrderStatusOut(BaseModel):
    order_id: int
    order_status: str



