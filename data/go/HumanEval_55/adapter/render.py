def render(case, args, expected) -> str:
    return "check(t, {}, {}, {})".format(
        L.int(case), L.int(args[0]), L.int(expected)
    )
