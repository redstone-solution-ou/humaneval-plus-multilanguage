def render(case, args, expected):
    x, n = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), L.str(x), L.str(n), L.bool(expected)
    )
