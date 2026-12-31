def render(case, args, expected):
    s, n = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(s),
        L.long(n),
        L.long(expected),
    )
