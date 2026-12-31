def render(case, args, expected):
    grid, k = args
    rows = "; ".join(" ".join(L.int(v) for v in row) for row in grid)
    matrix = "Int64[" + rows + "]"
    result = L.vector("Int64", [L.int(v) for v in expected])
    return f"check({case}, {matrix}, {L.int(k)}, {result})"
