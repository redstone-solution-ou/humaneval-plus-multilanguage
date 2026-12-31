def render(case, args, expected) -> str:
    def vec(items):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in items) + "}"

    grid, k = args
    grid_text = "std::vector<std::vector<std::int64_t>>{" + ", ".join(vec(row) for row in grid) + "}"
    return f"test_check({case}, {grid_text}, {L.int(k)}, {vec(expected)})"
