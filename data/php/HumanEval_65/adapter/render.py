def render(case, args, expected) -> str:
    def number(value):
        return "new \\BcMath\\Number(" + L.str(str(int(value))) + ")"

    x, shift = args
    return "test_check(" + ", ".join([
        L.int(case),
        number(x),
        number(shift),
        L.str(expected),
    ]) + ")"
