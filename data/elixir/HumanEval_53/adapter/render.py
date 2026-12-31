def render(case, args, expected) -> str:
    x, y = args
    # A bool is the integer 0 or 1 for an integer type.
    return "check({}, {}, {}, {})".format(
        L.int(case), L.int(int(x)), L.int(int(y)), L.int(int(expected))
    )
