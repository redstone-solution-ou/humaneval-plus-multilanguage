def render(case, args, expected) -> str:
    arr, k = args

    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return "check(" + ", ".join([L.int(case), ints(arr), L.int(k), ints(expected)]) + ")"
