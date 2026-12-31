def render(case, args, expected):
    a, b = args
    return "(check %s %s %s %s)" % (
        L.int(case),
        L.int(a),
        L.int(b),
        L.int(expected),
    )
