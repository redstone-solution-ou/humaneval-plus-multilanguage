def render(case, args, expected) -> str:
    return "check(" + ", ".join([str(case), L.str(args[0]), L.str(expected)]) + ")"
