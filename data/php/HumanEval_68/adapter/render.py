def render(case, args, expected):
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return "test_check(" + L.int(case) + ", " + ints(args[0]) + ", " + ints(expected) + ")"
