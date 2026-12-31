def render(case, args, expected):
    return "check(" + ", ".join([L.int(case), L.long(args[0]), L.long(expected)]) + ")"
