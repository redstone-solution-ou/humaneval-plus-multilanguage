def render(case, args, expected):
    x, n = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.str(x),
        L.str(n),
        L.bool(expected),
    )
