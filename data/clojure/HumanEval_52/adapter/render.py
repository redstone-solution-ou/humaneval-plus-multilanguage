def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    numbers, threshold = args
    items = "[" + " ".join(number(v) for v in numbers) + "]"
    return "(check {} {} {} {})".format(
        L.int(case), items, number(threshold), L.bool(expected)
    )
