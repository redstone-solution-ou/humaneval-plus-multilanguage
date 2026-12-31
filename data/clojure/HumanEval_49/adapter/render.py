def render(case, args, expected) -> str:
    n, p = args
    return "(check %s %s %s %s)" % (
        L.int(case),
        L.int(n),
        L.int(p),
        L.int(expected),
    )
