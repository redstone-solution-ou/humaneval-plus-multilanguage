def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    numbers, threshold = args
    items = "[" + ", ".join(number(v) for v in numbers) + "]"
    return "test_check(" + ", ".join([
        L.int(case),
        items,
        L.int(int(threshold)),
        L.bool(expected),
    ]) + ")"
