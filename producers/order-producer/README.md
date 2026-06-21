# Order Producer — Schema and Tests

This document describes the JSON schema used for orders produced by the `order_generator` and how to run the tests validating the schema and producer normalization.

Schema file
- `order_schema.json` — JSON Schema (Draft-07) that defines the `Order` object. Key fields:
  - `order_id` (string)
  - `customer_id` (integer)
  - `products` (array of objects): each item has `product_id`, `quantity`, `unit_price`, `line_total`
  - `product_count` (integer)
  - `payment_method` (enum: `credit_card`, `paypal`, `bank_transfer`)
  - `currency` (enum: `USD`, `EUR`, `GBP`, `BRL`)
  - `amount` (number) — total order amount (sum of product `line_total`)
  - `status` (enum: `created`, `processing`, `shipped`, `completed`, `returned`, `cancelled`)
  - `order_timestamp` (string, ISO format)

Example order

```json
{
  "order_id": "0e0a0294-7343-4029-800c-66aa6252f4eb",
  "customer_id": 460,
  "products": [
    {"product_id": 248, "quantity": 5, "unit_price": 157.68, "line_total": 788.4},
    {"product_id": 273, "quantity": 3, "unit_price": 171.7, "line_total": 515.1}
  ],
  "product_count": 2,
  "payment_method": "credit_card",
  "currency": "USD",
  "amount": 1303.5,
  "status": "cancelled",
  "order_timestamp": "2026-06-20T22:16:12.327678"
}
```

Running tests

Install development dependencies (in the project virtualenv):

```bash
/Users/iuridearaujo/Projects/Kafka/kafka-streaming-app/.venv/bin/python -m pip install -r requirements-dev.txt
```

Run pytest from the repository root:

```bash
/Users/iuridearaujo/Projects/Kafka/kafka-streaming-app/.venv/bin/python -m pytest producers/order-producer/tests -q
```

What the tests cover
- `test_order_generator.py`: validates generated orders against the JSON schema and checks `product_count` and `amount` invariants.
- `test_producer_normalization.py`: verifies legacy single-`product_id` events are normalized into the `products` list.

Next steps
- If you want, I can add a CI job to run these tests automatically on push or create a JSON Schema registry-compatible artifact.
