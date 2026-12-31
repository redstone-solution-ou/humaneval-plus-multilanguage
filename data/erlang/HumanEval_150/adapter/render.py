def render(case, args, expected) -> str:
    n, x, y = args
    return "check(%s, %s, %s, %s, %s)" % (
        L.int(case),
        L.int(n),
        L.int(x),
        L.int(y),
        L.int(expected),
    )
