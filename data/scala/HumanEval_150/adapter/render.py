def render(case, args, expected) -> str:
    n, x, y = args
    return "check({}, {}, {}, {}, {})".format(
        L.int(case), L.long(n), L.long(x), L.long(y), L.long(expected)
    )
