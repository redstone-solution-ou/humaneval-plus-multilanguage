def render(case, args, expected) -> str:
    a, b, c = args
    parts = [
        str(case),
        L.float(a),
        L.float(b),
        L.float(c),
        L.bool(expected),
    ]
    return "check(" + ", ".join(parts) + ")"
