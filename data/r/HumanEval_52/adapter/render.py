def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(int(value))
        return L.float(value)

    numbers, threshold = args
    if len(numbers) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(number(v) for v in numbers) + ")"
    return f"check({case}, {vector}, {number(threshold)}, {L.bool(expected)})"
