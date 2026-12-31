def render(case, args, expected):
    x, base = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.int(x),
        L.int(base),
        L.str(expected),
    )
