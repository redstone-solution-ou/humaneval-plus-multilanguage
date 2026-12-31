def render(case, args, expected) -> str:
    x, base = args
    return "check(t, %s, %s, %s, %s)" % (
        L.int(case),
        L.int(x),
        L.int(base),
        L.str(expected),
    )
