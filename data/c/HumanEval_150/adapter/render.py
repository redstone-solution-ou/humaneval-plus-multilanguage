def render(case, args, expected):
    n, x, y = args
    return "test_check(%d, %s, %s, %s, %s)" % (
        case,
        L.int(n),
        L.int(x),
        L.int(y),
        L.int(expected),
    )
