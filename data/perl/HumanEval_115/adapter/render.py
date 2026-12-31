def render(case, args, expected) -> str:
    grid, capacity = args
    rows = ", ".join(
        "[" + ", ".join(L.int(x) for x in row) + "]" for row in grid
    )
    return f"check({L.int(case)}, [{rows}], {L.int(capacity)}, {L.int(expected)})"
