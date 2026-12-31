def render(case, args, expected) -> str:
    return "check(" + ", ".join([str(case), L.i128(args[0]), L.bool(expected)]) + ")"
