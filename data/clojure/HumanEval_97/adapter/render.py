def render(case, args, expected):
    a, b = args
    return "(check {} {} {} {})".format(
        L.int(case), L.int(a), L.int(b), L.int(expected)
    )
