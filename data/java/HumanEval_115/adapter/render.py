def render(case, args, expected):
    grid, capacity = args
    rows = ", ".join("{" + ", ".join(L.long(v) for v in row) + "}" for row in grid)
    return f"check({case}, new long[][]{{{rows}}}, {L.long(capacity)}, {L.long(expected)})"
