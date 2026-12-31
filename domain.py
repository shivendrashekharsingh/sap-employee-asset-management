def evaluate(status):
    if status not in {"issued", "returned"}:
        raise ValueError("Unknown assignment status")
    return "returned"
