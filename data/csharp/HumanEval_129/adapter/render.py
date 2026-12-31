def render(case, args, expected) -> str:
    def row(values):
        return "new long[] { " + ", ".join(L.long(v) for v in values) + " }"

    grid, k = args
    grid_text = "new long[][] { " + ", ".join(row(r) for r in grid) + " }"
    return f"Test.Check({L.int(case)}, {grid_text}, {L.long(k)}, {row(expected)})"
