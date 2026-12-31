def render(case, args, expected):
    a, b, c = args
    return "test_check(" + ", ".join([
        str(case),
        L.double(a),
        L.double(b),
        L.double(c),
        L.bool(expected),
    ]) + ")"
