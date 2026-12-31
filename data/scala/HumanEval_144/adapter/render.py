def render(case, args, expected) -> str:
    x, n = args
    return "check(" + ", ".join([
        L.int(case),
        L.str(x),
        L.str(n),
        L.bool(expected),
    ]) + ")"
