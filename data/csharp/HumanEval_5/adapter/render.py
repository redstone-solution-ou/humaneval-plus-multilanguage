def render(case, args, expected) -> str:
    def longs(values):
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }" if values else "new List<long>()"

    numbers, delimiter = args
    return f"Test.Check({case}, {longs(numbers)}, {L.long(delimiter)}, {longs(expected)})"
