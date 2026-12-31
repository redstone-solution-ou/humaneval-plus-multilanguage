def render(case, args, expected):
    a, b, c = args
    return "check %d %s %s %s %s" % (
        case,
        L.float(a),
        L.float(b),
        L.float(c),
        L.bool(expected),
    )
