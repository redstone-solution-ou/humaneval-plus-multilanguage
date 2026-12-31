def render(case, args, expected):
    a, b = args
    return "check(t, %s, %s, %s, %s)" % (
        L.int(case),
        L.str(a),
        L.str(b),
        L.bool(expected),
    )
