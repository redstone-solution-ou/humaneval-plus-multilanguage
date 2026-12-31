def render(case, args, expected) -> str:
    grid, capacity = args
    rows = [L.array("int64_t", [L.int(x) for x in row]) for row in grid]
    cols = len(grid[0]) if grid else 0
    parts = [
        str(case),
        L.array("const int64_t *", rows),
        str(len(grid)),
        str(cols),
        L.int(capacity),
        L.int(expected),
    ]
    return "test_check(" + ", ".join(parts) + ")"
