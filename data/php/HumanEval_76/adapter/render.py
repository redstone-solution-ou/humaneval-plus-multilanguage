def render(case, args, expected) -> str:
    def big(value):
        return "new \\BcMath\\Number(" + L.str(str(int(value))) + ")"

    x, n = args
    return "test_check(" + ", ".join([
        L.int(case),
        big(x),
        big(n),
        L.bool(expected),
    ]) + ")"
