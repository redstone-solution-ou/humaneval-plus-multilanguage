def render(case, args, expected) -> str:
    x, y = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.num(x), L.num(y), L.num(expected)
    )
