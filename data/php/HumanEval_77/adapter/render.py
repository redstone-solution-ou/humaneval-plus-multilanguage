def render(case, args, expected) -> str:
    return "test_check(" + ", ".join([L.int(case), L.int(args[0]), L.bool(expected)]) + ")"
