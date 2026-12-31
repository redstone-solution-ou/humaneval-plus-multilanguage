def render(case, args, expected) -> str:
    def vec(values):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(v) for v in values) + "}"

    grid, k = args
    rows = ", ".join(vec(row) for row in grid)
    grid_text = "std::vector<std::vector<std::int64_t>>{" + rows + "}"
    return f"test_check({case}, {grid_text}, {L.int(k)}, {vec(expected)})"
