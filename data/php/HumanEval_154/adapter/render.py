def render(case, args, expected) -> str:
    a, b = args
    return "test_check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(a),
        L.str(b),
        L.bool(expected),
    )
