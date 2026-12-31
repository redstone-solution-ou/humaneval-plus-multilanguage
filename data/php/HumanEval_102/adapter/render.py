def render(case, args, expected) -> str:
    x, y = args
    return "test_check(" + ", ".join([
        L.int(case),
        L.int(x),
        L.int(y),
        L.int(expected),
    ]) + ")"
