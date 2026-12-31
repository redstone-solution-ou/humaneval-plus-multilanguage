def render(case, args, expected) -> str:
    return "check(" + ", ".join([L.int(case), L.bigint(args[0]), L.str(expected)]) + ")"
