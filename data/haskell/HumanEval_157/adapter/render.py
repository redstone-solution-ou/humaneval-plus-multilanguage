def render(case, args, expected):
    a, b, c = args
    return "check " + " ".join([
        L.int(case),
        L.double(a),
        L.double(b),
        L.double(c),
        L.bool(expected),
    ])
