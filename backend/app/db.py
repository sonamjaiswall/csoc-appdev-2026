from pymongo import MongoClient

conn = MongoClient("mongodb://mongo:27017")

db=conn["restaurant"]
usr=db["users"]
lst=db["list"]
mnu=db["menu"]
ordr=db["orders"]
fav=db["fav"]