def normalize_event(event):
    if "products" not in event:
        pid = event.pop("product_id", None)
        if pid is not None:
            event["products"] = [{
                "product_id": pid,
                "quantity": 1,
                "unit_price": event.get("amount", 0),
                "line_total": event.get("amount", 0)
            }]
            event["product_count"] = len(event["products"])
        else:
            event["products"] = []
            event["product_count"] = 0
    return event


def test_normalize_legacy_single_product():
    evt = {"order_id": "1", "customer_id": 10, "product_id": 42, "amount": 99.99}
    out = normalize_event(evt.copy())
    assert "products" in out
    assert out["product_count"] == 1
    assert out["products"][0]["product_id"] == 42
    assert out["products"][0]["line_total"] == 99.99
