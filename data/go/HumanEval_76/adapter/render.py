def render(case, args, expected) -> str:
    x, n = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case),
        L.str(str(int(x))),
        L.str(str(int(n))),
        L.bool(expected),
    )
