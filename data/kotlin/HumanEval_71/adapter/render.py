def render(case, args, expected) -> str:
    a, b, c = args
    return "check({}, {}, {}, {}, {})".format(
        L.int(case),
        L.double(a),
        L.double(b),
        L.double(c),
        L.double(expected),
    )
