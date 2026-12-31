def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(
        L.num(case), L.str(args[0]), L.bool(expected)
    )
