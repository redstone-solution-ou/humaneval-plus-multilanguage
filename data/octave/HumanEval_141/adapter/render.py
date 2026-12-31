def render(case, args, expected):
    return "check({}, {}, {})".format(
        L.num(case), L.str(args[0]), L.str(expected)
    )
