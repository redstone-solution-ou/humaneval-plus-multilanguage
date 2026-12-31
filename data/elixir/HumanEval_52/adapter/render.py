def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        # A bool is the integer 0 or 1 for an integer type.
        return L.int(int(value))

    numbers, threshold = args
    items = ", ".join(number(value) for value in numbers)
    return f"check({L.int(case)}, [{items}], {number(threshold)}, {L.bool(expected)})"
