def render(case, args, expected):
    grid, capacity = args
    row_type = "std::vector<std::int64_t>"
    rows = ", ".join(
        row_type + "{" + ", ".join(L.int(x) for x in row) + "}" for row in grid
    )
    grid_text = "std::vector<" + row_type + ">{" + rows + "}"
    return f"test_check({case}, {grid_text}, {L.int(capacity)}, {L.int(expected)})"
