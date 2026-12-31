def render(case, args, expected):
    n, x, y = args
    return "check(t, %s, %s, %s, %s, %s)" % (
        L.int(case),
        L.int(n),
        L.int(x),
        L.int(y),
        L.int(expected),
    )
