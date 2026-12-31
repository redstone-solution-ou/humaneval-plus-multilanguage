def render(case, args, expected) -> str:
    a, b, c = args
    parts = [
        L.int(case),
        L.float(a),
        L.float(b),
        L.float(c),
        L.bool(expected),
    ]
    return "test_check(" + ", ".join(parts) + ")"
