def render(case, args, expected) -> str:
    a, b, c = args
    return "check({}, {}, {}, {}, {})".format(
        L.int(case), L.float(a), L.float(b), L.float(c), L.float(expected)
    )
