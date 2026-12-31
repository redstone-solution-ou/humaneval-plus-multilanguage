def render(case, args, expected) -> str:
    grid, capacity = args
    rows = ["[" + "; ".join(L.int64(x) for x in row) + "]" for row in grid]
    grid_text = "[" + "; ".join(rows) + "]"
    return f"check {case} {grid_text} {L.int64(capacity)} {L.int64(expected)}"
