def render(case, args, expected) -> str:
    x, base = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(x),
        L.num(base),
        L.str(expected),
    )
