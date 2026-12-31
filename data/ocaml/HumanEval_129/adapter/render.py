def render(case, args, expected):
    grid, k = args
    grid_text = L.array([L.array([L.int(v) for v in row]) for row in grid])
    expected_text = L.list([L.int(v) for v in expected])
    return f"check {case} {grid_text} {L.int(k)} {expected_text}"
