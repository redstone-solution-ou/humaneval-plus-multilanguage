def render(case, args, expected) -> str:
    grid, capacity = args
    rows = ", ".join(
        "new long[] { " + ", ".join(L.long(v) for v in row) + " }" for row in grid
    )
    grid_text = "new long[][] { " + rows + " }"
    return f"Test.Check({L.int(case)}, {grid_text}, {L.long(capacity)}, {L.long(expected)})"
