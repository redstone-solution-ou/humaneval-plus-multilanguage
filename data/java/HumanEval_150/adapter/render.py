def render(case, args, expected) -> str:
    n, x, y = args
    return "check(%s, %s, %s, %s, %s)" % (
        L.int(case),
        L.long(n),
        L.long(x),
        L.long(y),
        L.long(expected),
    )
