def render(case, args, expected) -> str:
    def longs(values):
        return "[" + ", ".join(L.long(v) for v in values) + "]"

    return f"Test.Check({case}, {longs(args[0])}, {longs(expected)})"
