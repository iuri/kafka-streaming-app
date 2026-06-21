# Order Producer — order-generator

This README documents only the `order-producer` example and its tests.

Files
- `order_schema.json` — JSON Schema (Draft-07) for an `Order` object.
- `order_generator.py` — script that emits sample orders (used for local testing).
- `producer.py` — helper producer wrapper used by the example.
- `tests/` — pytest tests for schema validation and normalization.

Running the generator (development)

From the repository root, in a virtualenv (optional):

```bash
python producers/order-producer/order_generator.py
```

Running tests

```bash
python -m pytest producers/order-producer/tests -q
```

Schema summary (key fields)
- `products`: list of product line items (`product_id`, `quantity`, `unit_price`, `line_total`)
- `product_count`: integer, should equal the number of items in `products`
- `amount`: numeric total, should equal sum of `line_total` values

Test coverage
- `test_order_generator.py`: validates generated orders against `order_schema.json` and checks `product_count` and `amount` invariants.
- `test_producer_normalization.py`: verifies legacy single-`product_id` events are normalized into the `products` list.

Example order (from generator)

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

