def render(case, args, expected) -> str:
    a, b, c = args
    return "check(%s, %s, %s, %s, %s)" % (
        L.int(case),
        L.double(a),
        L.double(b),
        L.double(c),
        L.bool(expected),
    )
