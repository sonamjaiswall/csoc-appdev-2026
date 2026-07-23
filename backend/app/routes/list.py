from fastapi import APIRouter
from app.db import lst

router=APIRouter()

@router.get("/api/restaurants")
def get_list():
    items= list(lst.find())
    for item in items:
        item["_id"]=str(item["_id"])
    return items

@router.get("/api/restaurants/search")
def search(whatever: str):
    items=[]
    n_items =list(lst.find({"name": {"$regex": whatever, "$options": "i"}}))
    c_items =list(lst.find({"category":{"$regex": whatever, "$options": "i"}}))
    items=n_items+c_items
    for item in items:
        item["_id"]=str(item["_id"])
    return items

@router.get("/api/restaurants/sortby")
def sort(sort_field: str='rating',order:int = -1):
    items=list(lst.find().sort(sort_field,order))
    for item in items:
        item["_id"]=str(item["_id"])
    return items
