def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(case, L.str(args[0]), L.int(expected))
