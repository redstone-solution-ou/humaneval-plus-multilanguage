def render(case, args, expected) -> str:
    return "check(" + ", ".join([L.num(case), L.str(args[0]), L.bool(expected)]) + ")"
