def render(case, args, expected) -> str:
    def longs(items):
        return "listOf<Long>(" + ", ".join(L.long(x) for x in items) + ")"

    numbers, delimiter = args
    return f"check({L.int(case)}, {longs(numbers)}, {L.long(delimiter)}, {longs(expected)})"
