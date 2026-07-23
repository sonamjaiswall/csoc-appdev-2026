from fastapi import APIRouter
from app.db import mnu

router=APIRouter()

@router.get("/api/restaurants/{restaurant_id}/menu")
def get_menu(restaurant_id: str):
    items = list(mnu.find({"restaurant_id": restaurant_id}))
    for item in items:
        item["_id"] = str(item["_id"])
    return items