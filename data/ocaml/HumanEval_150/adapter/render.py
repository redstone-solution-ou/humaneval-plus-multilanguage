def render(case, args, expected):
    n, x, y = args
    return "check %d (%s) (%s) (%s) (%s)" % (
        case,
        L.int(n),
        L.int(x),
        L.int(y),
        L.int(expected),
    )
