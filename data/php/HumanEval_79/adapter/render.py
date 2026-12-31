def render(case, args, expected) -> str:
    decimal = "new \\BcMath\\Number(" + L.str(str(int(args[0]))) + ")"
    return "test_check(" + ", ".join([L.int(case), decimal, L.str(expected)]) + ")"
