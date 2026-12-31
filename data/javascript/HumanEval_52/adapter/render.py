def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, int):
            return L.int(int(value))
        return L.float(value)

    numbers, threshold = args
    items = ", ".join(num(x) for x in numbers)
    return f"check({L.int(case)}, [{items}], {num(threshold)}, {L.bool(expected)})"
