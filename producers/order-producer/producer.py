from kafka import KafkaProducer
import json
import os
import time
from order_generator import generate_order

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP_SERVERS", "kafka:9092")
TOPIC = "orders-stream"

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
    producer.send(TOPIC, order_event)
    producer.flush()
    print("Produced:", order_event)
    time.sleep(1)