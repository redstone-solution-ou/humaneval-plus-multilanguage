def render(case, args, expected) -> str:
    grid, k = args
    grid_text = L.list([L.list([L.int64(v) for v in row]) for row in grid])
    expected_text = L.list([L.int64(v) for v in expected])
    return f"check {L.int(case)} {grid_text} {L.int64(k)} {expected_text}"
