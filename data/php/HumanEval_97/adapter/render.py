def render(case, args, expected) -> str:
    a, b = args
    return "test_check(" + ", ".join([
        L.int(case),
        L.int(a),
        L.int(b),
        L.int(expected),
    ]) + ")"
