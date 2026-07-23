from fastapi import APIRouter
from app.db import fav,lst

router = APIRouter()

@router.post("/api/favorites")
def post_fav(item: dict):
    found=fav.find_one({"rest_id":item["rest_id"],"name":item["name"]})
    if found:
        return {"message":"Already added to favorites"}
    fav.insert_one(
        item)
    return {"message": "Added favorites!"}

@router.get("/api/{name}/favorites")
def get_fav(name: str):
    items = fav.find({"name": name})
    restaurants = []
    for item in items:
        found = lst.find_one({"rest_id": item["rest_id"]})
        if found:
            found["_id"] = str(found["_id"])
            restaurants.append(found)
    return restaurants

@router.delete("/api/favorites")
def delete_fav(item: dict):
    found=fav.find_one({"rest_id":item["rest_id"],"name":item["name"]})
    if not found:
        return {"message":"This Restaurant is not added to favorites!"}
    fav.delete_one({
    "rest_id": item["rest_id"],
    "name": item["name"]
    })
    return {"message": "Deleted from favorites!"}