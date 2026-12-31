def render(case, args, expected):
    def longs(values):
        return "List(" + ", ".join(L.long(v) for v in values) + ")"

    numbers, delimiter = args
    return f"check({L.int(case)}, {longs(numbers)}, {L.long(delimiter)}, {longs(expected)})"
