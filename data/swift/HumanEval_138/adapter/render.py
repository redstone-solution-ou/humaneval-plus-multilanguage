def render(case, args, expected):
    return "check(" + ", ".join([L.int(case), L.int(args[0]), L.bool(expected)]) + ")"
