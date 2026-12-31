def render(case, args, expected) -> str:
    a, b, c = args
    parts = [
        L.int(case),
        L.double(float(a)),
        L.double(float(b)),
        L.double(float(c)),
        L.bool(expected),
    ]
    return "check(" + ", ".join(parts) + ")"
