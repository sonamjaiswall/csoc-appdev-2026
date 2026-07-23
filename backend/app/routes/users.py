from fastapi import APIRouter,HTTPException,Depends,Header
from app.db import usr
from jose import jwt
from app.models import User,new
from bson import ObjectId
import hashlib

secret='mysecret'
Algorithm="HS256"
router=APIRouter()

@router.post("/api/auth/register")
def register(user: new):
    if usr.find_one({"email": user.email}):   
        return {"error": "Email already exists"}
    usr.insert_one({
        "name": user.name,
        "email": user.email,
        "password": hashlib.md5(user.password.encode()).hexdigest()
    })
    return {"message": "Registered!"}

@router.post("/api/auth/login")
def login(user: User):
    hashed = hashlib.md5(user.password.encode()).hexdigest() 
    found = usr.find_one({"email": user.email, "password": hashed})
    if not found:
        return {"error": "Wrong email or password"}
    token = jwt.encode({"_id": str(found["_id"])}, secret, algorithm=Algorithm) 
    return {"token": token}

@router.get("/api/me")
def get_me(token: str):
    data = jwt.decode(token, secret, algorithms=Algorithm)
    found = usr.find_one({"_id": ObjectId(data["_id"])})
    return {"name": found["name"], "email": found["email"]}

@router.put("/api/me/edit/{oldemail}")
def editme(oldemail:str,item:dict):
    usr.update_one(
        {"email":oldemail},
        {"$set":item}
    )
    return {"message": "updated"}