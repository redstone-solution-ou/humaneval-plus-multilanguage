def render(case, args, expected) -> str:
    x, shift = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.int(x),
        L.int(shift),
        L.str(expected),
    )
