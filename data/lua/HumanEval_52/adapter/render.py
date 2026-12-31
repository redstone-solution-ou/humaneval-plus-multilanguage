def render(case, args, expected) -> str:
    numbers, threshold = args

    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    items = ", ".join(number(value) for value in numbers)
    return f"check({L.int(case)}, {{{items}}}, {number(threshold)}, {L.bool(expected)})"
