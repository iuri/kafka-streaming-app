import random
from datetime import datetime, timedelta
import uuid

STATUSES = [
    "created",
    "processing",
    "completed",
    "cancelled"
]

def generate_order():
    order_id = str(uuid.uuid4())
    customer_id = random.randint(1, 500)
    amount = round(random.uniform(10.0, 500.0), 2)
    status = random.choice(STATUSES)
    timestamp = datetime.utcnow().isoformat()

    # generate product_id to the order
    product_id = random.randint(1, 500)

    order_event = {
        "order_id": order_id,
        "customer_id": customer_id,
        "product_id": product_id,
        "payment_method": random.choice(["credit_card", "paypal", "bank_transfer"]),
        "currency": random.choice(["USD", "EUR", "GBP", "BRL"]),
        "amount": amount,
        "status": status,
        "order_timestamp": timestamp
    }

    return order_event