def render(case, args, expected):
    grid, capacity = args
    rows = ", ".join(
        "List(" + ", ".join(L.long(x) for x in row) + ")" for row in grid
    )
    return f"check({L.int(case)}, List({rows}), {L.long(capacity)}, {L.long(expected)})"
