def render(case, args, expected) -> str:
    s, n = args
    return "check(%s, %s, %s, %s)" % (
        L.num(case),
        L.str(s),
        L.num(n),
        L.num(expected),
    )
