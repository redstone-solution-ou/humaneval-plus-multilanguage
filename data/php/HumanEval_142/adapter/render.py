def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "test_check(" + L.int(case) + ", " + numbers + ", " + L.str(str(int(expected))) + ")"
