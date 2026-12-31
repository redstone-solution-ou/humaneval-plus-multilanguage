def render(case, args, expected) -> str:
    a, b = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.str(a), L.str(b), L.bool(expected)
    )
