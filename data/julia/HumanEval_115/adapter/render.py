def render(case, args, expected) -> str:
    grid, capacity = args
    rows = [L.vector("Int64", [L.int(x) for x in row]) for row in grid]
    grid_text = L.vector("Vector{Int64}", rows)
    return f"check({case}, {grid_text}, {L.int(capacity)}, {L.int(expected)})"
