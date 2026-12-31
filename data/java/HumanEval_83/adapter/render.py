def render(case, args, expected) -> str:
    return "check(" + ", ".join([L.int(case), L.long(args[0]), L.bigint(expected)]) + ")"
