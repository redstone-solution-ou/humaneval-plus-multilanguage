def render(case, args, expected) -> str:
    x, shift = args
    return "check(" + ", ".join([
        L.int(case),
        L.bigint(x),
        L.bigint(shift),
        L.str(expected),
    ]) + ")"
