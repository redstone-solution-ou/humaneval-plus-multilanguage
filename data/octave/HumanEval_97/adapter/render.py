def render(case, args, expected):
    a, b = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(a),
        L.num(b),
        L.num(expected),
    )
