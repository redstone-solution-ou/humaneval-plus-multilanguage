def render(case, args, expected):
    a, b = args
    # Parentheses keep each argument a single expression, whatever its sign.
    return "check %s (%s) (%s) (%s)" % (
        L.int(case),
        L.int(a),
        L.int(b),
        L.int(expected),
    )
