from kafka import KafkaProducer
import json
import os
import time
from order_generator import generate_order

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP_SERVERS", "kafka:9092")
TOPIC = "orders_stream"

while True:
    try:
        producer = KafkaProducer(
            bootstrap_servers=BOOTSTRAP,
            value_serializer=lambda v: json.dumps(v).encode("utf-8")
        )
        break
    except Exception as e:
        print(f"Error connecting to Kafka: {e}")
        time.sleep(5)

while True:
    order_event = generate_order()
    print(f"*** Generated order: {order_event}")
    # ensure compatibility: if generator returns single `product_id`, normalize to `products`
    if "products" not in order_event:
        pid = order_event.pop("product_id", None)
        if pid is not None:
            order_event["products"] = [{"product_id": pid, "quantity": 1, "unit_price": order_event.get("amount", 0), "line_total": order_event.get("amount", 0)}]
            order_event["product_count"] = len(order_event["products"])
        else:
            order_event["products"] = []
            order_event["product_count"] = 0

    # use order_id as message key for partitioning
    key = str(order_event.get("order_id", "")).encode("utf-8")
    producer.send(TOPIC, value=order_event, key=key)
    producer.flush()
    print(f"Produced: order_id={order_event.get('order_id')} products={order_event.get('product_count')} amount={order_event.get('amount')}")
    time.sleep(1)