def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(
        L.num(case), L.num(args[0]), L.str(expected)
    )
