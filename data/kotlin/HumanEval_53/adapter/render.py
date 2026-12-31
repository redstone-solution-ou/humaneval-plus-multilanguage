def render(case, args, expected) -> str:
    x, y = args
    return "check(" + ", ".join([
        L.int(case),
        L.bigint(int(x)),
        L.bigint(int(y)),
        L.bigint(int(expected)),
    ]) + ")"
