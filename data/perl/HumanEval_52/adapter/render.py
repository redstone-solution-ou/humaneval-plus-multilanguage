def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    numbers, threshold = args
    items = ", ".join(number(value) for value in numbers)
    return f"check({case}, [{items}], {number(threshold)}, {L.bool(expected)})"
