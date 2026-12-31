def render(case, args, expected) -> str:
    x, shift = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(x),
        L.num(shift),
        L.str(expected),
    )
