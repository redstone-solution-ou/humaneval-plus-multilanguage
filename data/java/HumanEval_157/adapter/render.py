def render(case, args, expected) -> str:
    a, b, c = args
    return "check(%d, %s, %s, %s, %s)" % (
        case,
        L.double(a),
        L.double(b),
        L.double(c),
        L.bool(expected),
    )
