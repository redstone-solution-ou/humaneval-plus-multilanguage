def render(case, args, expected):
    grid, capacity = args
    rows = ", ".join(
        "listOf<Long>(" + ", ".join(L.long(x) for x in row) + ")" for row in grid
    )
    return (
        f"check({L.int(case)}, listOf<List<Long>>({rows}), "
        f"{L.long(capacity)}, {L.long(expected)})"
    )
