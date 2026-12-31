def render(case, args, expected) -> str:
    a, b = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(a),
        L.num(b),
        L.row([L.num(x) for x in expected]),
    )
