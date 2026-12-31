def render(case, args, expected) -> str:
    def big(value):
        return "new \\BcMath\\Number(" + L.str(str(int(value))) + ")"

    return "test_check(" + ", ".join([L.int(case), big(args[0]), big(expected)]) + ")"
