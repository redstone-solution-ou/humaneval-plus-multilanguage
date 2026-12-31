def render(case, args, expected) -> str:
    x, n = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        L.int(x),
        L.int(n),
        L.bool(expected),
    )
