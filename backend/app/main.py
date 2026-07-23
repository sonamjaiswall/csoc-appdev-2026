from fastapi import FastAPI
from app.routes.menu import router as menu_router
from app.routes.users import router as users_router 
from app.routes.list import router as list_router
from app.routes.orders import router as orders_router
from app.routes.fav import router as fav_router
from fastapi.middleware.cors import CORSMiddleware

app=FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
app.include_router(menu_router)
app.include_router(list_router)
app.include_router(users_router)
app.include_router(orders_router)
app.include_router(fav_router)