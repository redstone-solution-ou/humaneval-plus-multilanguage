def render(case, args, expected):
    x, y = args
    return "(check {} {} {} {})".format(
        L.int(case), L.int(x), L.int(y), L.int(expected)
    )
