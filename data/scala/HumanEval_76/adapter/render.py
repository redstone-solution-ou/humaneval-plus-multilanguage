def render(case, args, expected):
    x, n = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.bigint(x),
        L.bigint(n),
        L.bool(expected),
    )
