def render(case, args, expected):
    n, x, y = args
    return "Check(%s, %s, %s, %s, %s)" % (
        L.int(case),
        L.long(n),
        L.long(x),
        L.long(y),
        L.long(expected),
    )
