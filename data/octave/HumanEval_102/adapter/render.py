def render(case, args, expected) -> str:
    x, y = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(x),
        L.num(y),
        L.num(expected),
    )
