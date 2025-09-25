from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from . import config
from .api.routes.sp import health, orders
from .api.routes.sa import orders as orders_sa, get_order, order_items,order_status

app = FastAPI(title="ShopDB API", version="1.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=config.CORS_ALLOW_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Routers
app.include_router(health.router)
app.include_router(orders.router)
app.include_router(orders_sa.router)
app.include_router(get_order.router)
app.include_router(order_items.router)
app.include_router(order_status.router)
