def render(case, args, expected) -> str:
    return "check({}, {}, {})".format(L.int(case), L.long(args[0]), L.long(expected))
