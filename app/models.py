from sqlalchemy import Boolean, Column, ForeignKey, Integer, Numeric, String, DateTime, func
from .database import Base  # your Base class from database.py/db.py

class Customer(Base):
    __tablename__ = "customers"

    customerId = Column(Integer, primary_key=True, autoincrement=True)
    first_name = Column(String(100), nullable=False)
    last_name = Column(String(100), nullable=False)
    email = Column(String(255), unique=True, nullable=False, index=True)
    phone = Column(String(50), nullable=True)
    created_at = Column(DateTime, nullable=False)

    def __repr__(self):
        return f"<Customer(id={self.customerId}, name='{self.first_name} {self.last_name}', email='{self.email}')>"

class Address(Base):
    __tablename__ = "addresses"

    address_id = Column(Integer, primary_key=True, autoincrement=True)
    customer_id = Column(Integer, ForeignKey("customers.customerId"), nullable=False, index=True)

    line1 = Column(String(255), nullable=False)
    line2 = Column(String(255), nullable=True)
    city = Column(String(100), nullable=False)
    state = Column(String(100), nullable=False)
    postal_code = Column(String(20), nullable=False)
    country = Column(String(100), nullable=False)
    is_default = Column(Boolean, nullable=False, default=False)

    def __repr__(self):
        return f"<Address(id={self.address_id}, customer_id={self.customer_id}, city='{self.city}', country='{self.country}')>"
    
class Product(Base):
    __tablename__ = "products"

    product_id = Column(Integer, primary_key=True, autoincrement=True)
    name = Column(String(150), nullable=False)
    sku = Column(String(64), unique=True, nullable=False, index=True)
    price = Column(Numeric(10, 2), nullable=False)   # money values -> Decimal
    active = Column(Boolean, nullable=False, default=True)
    created_at = Column(DateTime, nullable=False)

    def __repr__(self):
        return f"<Product(id={self.product_id}, name='{self.name}', sku='{self.sku}', price={self.price})>"
    
class OrderItem(Base):
    __tablename__ = "order_items"

    order_item_id = Column(Integer, primary_key=True, autoincrement=True)
    order_id = Column(Integer, ForeignKey("orders.order_id"), nullable=False, index=True)
    product_id = Column(Integer, ForeignKey("products.product_id"), nullable=False, index=True)
    quantity = Column(Integer, nullable=False)
    unit_price = Column(Numeric(10, 2), nullable=False)   # exact currency storage

    def __repr__(self):
        return (
            f"<OrderItem(id={self.order_item_id}, order_id={self.order_id}, "
            f"product_id={self.product_id}, qty={self.quantity}, unit_price={self.unit_price})>"
        )

class Order(Base):
    __tablename__ = "orders"

    order_id = Column(Integer, primary_key=True, autoincrement=True)
    customer_id = Column(Integer, ForeignKey("customers.customerId"), nullable=False, index=True)
    shipping_add_id = Column(Integer, ForeignKey("addresses.address_id"), nullable=False, index=True)
    order_status = Column(String(30), nullable=False)
    ordered_at = Column(DateTime, nullable=False, server_default=func.sysdatetime())  

    def __repr__(self):
        return (
            f"<Order(id={self.order_id}, customer_id={self.customer_id}, "
            f"shipping_add_id={self.shipping_add_id}, status='{self.order_status}', "
            f"ordered_at={self.ordered_at})>"
        )
