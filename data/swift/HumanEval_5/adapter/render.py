def render(case, args, expected) -> str:
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    numbers, delimiter = args
    return f"check({L.int(case)}, {ints(numbers)}, {L.int(delimiter)}, {ints(expected)})"
