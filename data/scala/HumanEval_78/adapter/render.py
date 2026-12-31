def render(case, args, expected) -> str:
    return "check(" + ", ".join([L.int(case), L.str(args[0]), L.long(expected)]) + ")"
