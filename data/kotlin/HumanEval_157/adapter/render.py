def render(case, args, expected):
    a, b, c = args
    return "check(%s, %s, %s, %s, %s)" % (
        L.int(case),
        L.double(float(a)),
        L.double(float(b)),
        L.double(float(c)),
        L.bool(expected),
    )
