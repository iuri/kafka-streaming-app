import runpy
import json
from jsonschema import validate


SCHEMA_PATH = "producers/order-producer/order_schema.json"


def load_schema():
    with open(SCHEMA_PATH, "r") as fh:
        return json.load(fh)


def test_generate_order_matches_schema():
    mod = runpy.run_path("producers/order-producer/order_generator.py")
    generate_order = mod["generate_order"]
    schema = load_schema()

    order = generate_order()
    validate(order, schema)

    # product_count should match the number of products
    assert order["product_count"] == len(order["products"])

    # amount should equal sum of line totals
    total = sum(p["line_total"] for p in order["products"]) if order["products"] else 0
    assert abs(order["amount"] - total) < 1e-6
