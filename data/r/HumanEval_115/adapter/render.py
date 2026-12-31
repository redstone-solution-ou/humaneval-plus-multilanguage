def render(case, args, expected) -> str:
    grid, capacity = args
    rows = ", ".join(
        "c(" + ", ".join(L.int(x) for x in row) + ")" for row in grid
    )
    return (
        f"check({L.int(case)}, rbind({rows}), "
        f"{L.int(capacity)}, {L.num(expected)})"
    )
