def render(case, args, expected):
    a, b, c = args
    parts = [
        L.int(case),
        L.float(float(a)),
        L.float(float(b)),
        L.float(float(c)),
        L.float(float(expected)),
    ]
    return "test_check(" + ", ".join(parts) + ")"
