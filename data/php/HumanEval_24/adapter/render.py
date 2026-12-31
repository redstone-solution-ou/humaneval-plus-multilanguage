def render(case, args, expected):
    return "test_check(" + ", ".join([L.int(case), L.int(args[0]), L.int(expected)]) + ")"
