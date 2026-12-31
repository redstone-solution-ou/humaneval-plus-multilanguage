def render(case, args, expected) -> str:
    n = args[0]
    return "test_check(" + ", ".join([L.int(case), L.int(n), L.str(str(expected))]) + ")"
