from pymongo import MongoClient
import json

conn = MongoClient("mongodb://mongo:27017")
db = conn["restaurant"]

with open("list.json") as f:
    restaurants = json.load(f)
with open("menu.json") as f:
    menus = json.load(f)

db["list"].delete_many({})
db["menu"].delete_many({})

db["list"].insert_many(restaurants)
db["menu"].insert_many(menus)

print("Seeded restaurants and menu successfully!")