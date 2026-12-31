def render(case, args, expected) -> str:
    n, p = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.num(n),
        L.num(p),
        L.num(expected),
    )
