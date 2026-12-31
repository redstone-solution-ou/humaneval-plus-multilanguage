def render(case, args, expected) -> str:
    x, n = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.num(x), L.num(n), L.bool(expected)
    )
