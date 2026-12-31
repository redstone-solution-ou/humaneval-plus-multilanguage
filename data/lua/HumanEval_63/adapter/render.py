def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(
        L.int(case), L.int(int(args[0])), L.int(int(expected))
    )
