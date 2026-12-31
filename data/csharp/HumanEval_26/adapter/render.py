def render(case, args, expected):
    def longs(values):
        return "new List<long> { " + ", ".join(L.long(v) for v in values) + " }" if values else "new List<long>()"

    return f"Test.Check({case}, {longs(args[0])}, {longs(expected)})"
