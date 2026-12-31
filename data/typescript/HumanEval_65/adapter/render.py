def render(case, args, expected) -> str:
    x, shift = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.bigint(x),
        L.bigint(shift),
        L.str(expected),
    )
