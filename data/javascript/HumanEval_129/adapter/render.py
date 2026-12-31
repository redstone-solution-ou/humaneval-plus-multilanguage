def render(case, args, expected) -> str:
    grid, k = args

    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    grid_text = "[" + ", ".join(int_list(row) for row in grid) + "]"
    return f"check({L.int(case)}, {grid_text}, {L.int(k)}, {int_list(expected)})"
