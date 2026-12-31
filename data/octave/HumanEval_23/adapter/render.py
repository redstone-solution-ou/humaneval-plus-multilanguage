def render(case, args, expected):
    return "check(" + ", ".join([L.num(case), L.str(args[0]), L.num(expected)]) + ")"
