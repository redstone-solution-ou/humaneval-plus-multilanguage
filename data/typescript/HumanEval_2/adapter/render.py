def render(case, args, expected) -> str:
    return "check(" + ", ".join([L.int(case), L.float(args[0]), L.float(expected)]) + ")"
