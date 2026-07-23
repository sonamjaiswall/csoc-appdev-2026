from fastapi import APIRouter
from app.db import ordr

router = APIRouter()

@router.post("/api/orders")
def post_orders(item: dict):
    ordr.insert_one(
        item)
    return {"message": "Order placed!"}

@router.get("/api/{name}/orders")
def get_orders(name: str):
    items = list(ordr.find({"name": name}))
    for item in items:
        item["_id"] = str(item["_id"])
    return items