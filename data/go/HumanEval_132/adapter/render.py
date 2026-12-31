def render(case, args, expected):
    return "check(t, {}, {}, {})".format(
        L.int(case), L.str(args[0]), L.bool(expected)
    )
