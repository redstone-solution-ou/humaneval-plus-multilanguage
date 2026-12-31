def render(case, args, expected) -> str:
    grid, k = args

    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    rows = "[" + ", ".join(ints(row) for row in grid) + "]"
    return f"check({case}, {rows}, {L.int(k)}, {ints(expected)})"
