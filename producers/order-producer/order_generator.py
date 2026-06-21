import random
from datetime import datetime, timedelta
import uuid

STATUSES = [
    "created",
    "processing",
    "shipped",
    "completed",
    "returned",
    "cancelled"
]

def generate_order():
    order_id = str(uuid.uuid4())
    customer_id = random.randint(1, 500)
    # generate between 1 and 5 products for this order
    num_products = random.randint(1, 5)
    products = []
    total_amount = 0.0
    for _ in range(num_products):
        product_id = random.randint(1, 500)
        quantity = random.randint(1, 5)
        unit_price = round(random.uniform(5.0, 200.0), 2)
        line_total = round(unit_price * quantity, 2)
        products.append({
            "product_id": product_id,
            "quantity": quantity,
            "unit_price": unit_price,
            "line_total": line_total
        })
        total_amount += line_total
    amount = round(total_amount, 2)
    status = random.choice(STATUSES)
    timestamp = datetime.utcnow().isoformat()
    order_event = {
        "order_id": order_id,
        "customer_id": customer_id,
        "products": products,
        "product_count": num_products,
        "payment_method": random.choice(["credit_card", "paypal", "bank_transfer"]),
        "currency": random.choice(["USD", "EUR", "GBP", "BRL"]),
        "amount": amount,
        "status": status,
        "order_timestamp": timestamp
    }

    return order_event
