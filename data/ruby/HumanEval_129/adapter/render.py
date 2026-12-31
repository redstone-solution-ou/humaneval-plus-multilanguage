def render(case, args, expected) -> str:
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    grid, k = args
    grid_text = "[" + ", ".join(ints(row) for row in grid) + "]"
    return f"check({L.int(case)}, {grid_text}, {L.int(k)}, {ints(expected)})"
