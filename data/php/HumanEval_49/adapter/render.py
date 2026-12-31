def render(case, args, expected) -> str:
    n, p = args
    return "test_check(" + ", ".join([
        L.int(case),
        L.int(n),
        L.int(p),
        L.int(expected),
    ]) + ")"
