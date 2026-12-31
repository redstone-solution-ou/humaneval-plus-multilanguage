def render(case, args, expected) -> str:
    def int_slice(values):
        return "&[" + ", ".join(L.int(v) for v in values) + "]"

    numbers, delimiter = args
    return f"check({case}, {int_slice(numbers)}, {L.int(delimiter)}, {int_slice(expected)})"
