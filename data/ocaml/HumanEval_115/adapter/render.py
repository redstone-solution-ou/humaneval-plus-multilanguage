def render(case, args, expected):
    grid, capacity = args
    rows = "[" + "; ".join(
        "[" + "; ".join(L.int(x) for x in row) + "]" for row in grid
    ) + "]"
    return f"check {case} {rows} {L.int(capacity)} {L.int(expected)}"
