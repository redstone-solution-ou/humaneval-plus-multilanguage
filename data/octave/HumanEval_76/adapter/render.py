def render(case, args, expected) -> str:
    x, n = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(x),
        L.num(n),
        L.bool(expected),
    )
