from pydantic import BaseModel

class User(BaseModel):
    email:str
    password:str

class new(BaseModel):
    name:str
    email:str
    password:str

class Edit(BaseModel):
    name:str
    email:str

class list(BaseModel):
    img:str
    name:str
    cuisine: str
    rating: str
    time: str
    category: list[str]

class menu(BaseModel):
    restaurant_id:str
    name:str
    desc:str
    price:str
    restname: str

class orders(BaseModel):
    name:str
    det: dict

class fav(BaseModel):
    name:str
    id: str