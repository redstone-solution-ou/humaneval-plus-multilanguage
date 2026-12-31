def render(case, args, expected) -> str:
    grid, k = args
    matrix = "[" + "; ".join(", ".join(L.num(v) for v in row) for row in grid) + "]"
    result = L.row([L.num(v) for v in expected])
    return f"check({L.num(case)}, {matrix}, {L.num(k)}, {result})"
