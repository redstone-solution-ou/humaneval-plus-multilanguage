def render(case, args, expected) -> str:
    a, b = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.str(a),
        L.str(b),
        L.str(expected),
    )
