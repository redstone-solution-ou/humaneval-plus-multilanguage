def render(case, args, expected) -> str:
    a, b, c = args
    return " ".join([
        "check",
        L.int(case),
        L.float(a),
        L.float(b),
        L.float(c),
        L.bool(expected),
    ])
