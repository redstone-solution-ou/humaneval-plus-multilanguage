def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(
        L.int(case), L.str(args[0]), L.bigint(expected)
    )
