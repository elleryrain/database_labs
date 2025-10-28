import psycopg
from datetime import date, timedelta
import random

conn = psycopg.connect(
    dbname="benchmark", user="postgres", password="postgres", host="localhost", port="5432"
)
PRODUCT_MOCK_DATA = ['Рис', 'Чечевица', 'Картофель', 'Оливковое масло', 'Консервированный тунец', 'Яблоки', 'Пшеничная мука', 'Мёд', 'Морковь', 'Грецкие орехи']
NUM_ORDERS = 7_000_000
BATCH_SIZE = 100_000

def random_product():
    return random.choice(PRODUCT_MOCK_DATA)

def random_amount():
    return round(random.uniform(10, 10000), 2)

def random_date():
    days = random.randint(0, 365)
    return date.today() - timedelta(days=days)

with conn.cursor() as cur:
    for batch_start in range(0, NUM_ORDERS, BATCH_SIZE):
        batch_orders = [
            (random.randint(1, 1_000), random_product(), random_amount(), random_date())
            for _ in range(BATCH_SIZE)
        ]
        
        cur.executemany(
            "INSERT INTO orders (user_id, product_name, amount, order_date) VALUES (%s, %s, %s, %s)",
            batch_orders
        )
        conn.commit()
        print(f"Вставлено заказов: {batch_start + BATCH_SIZE}")

conn.close()
print("Готово!")

