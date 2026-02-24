import psycopg2
from faker import Faker
import json

conn = psycopg2.connect(
    dbname='statistics',
    user='postgres',
    password='postgres',
    host='localhost',
    port='5432'
)

cursor = conn.cursor()
fake = Faker()

for _ in range(1000000):
    user_info = {
        'full_name': fake.name(),
        'phone_number': fake.phone_number(),
        'address': fake.address()
    }
    cursor.execute(
        "INSERT INTO Users (user_info) VALUES (%s)",
        (json.dumps(user_info),)
    )

conn.commit()
cursor.close()
conn.close()
