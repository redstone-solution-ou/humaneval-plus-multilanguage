def render(case, args, expected) -> str:
    x, y = args
    return "check({}, {}, {}, {})".format(
        L.int(case), L.int(int(x)), L.int(int(y)), L.int(int(expected))
    )
