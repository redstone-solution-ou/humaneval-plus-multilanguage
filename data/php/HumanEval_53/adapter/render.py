def render(case, args, expected) -> str:
    def big(value):
        # int() writes a bool as 0 or 1
        return L.str(str(int(value)))

    x, y = args
    return "test_check(" + ", ".join([L.int(case), big(x), big(y), big(expected)]) + ")"
