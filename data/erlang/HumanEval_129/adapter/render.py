def render(case, args, expected):
    grid, k = args

    def int_list(items):
        return "[" + ", ".join(L.int(x) for x in items) + "]"

    grid_text = "[" + ", ".join(int_list(row) for row in grid) + "]"
    return f"check({L.int(case)}, {grid_text}, {L.int(k)}, {int_list(expected)})"
