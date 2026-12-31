def render(case, args, expected) -> str:
    a, b = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.str(a),
        L.str(b),
        L.bool(expected),
    )
