def render(case, args, expected):
    grid, k = args

    def vector(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    grid_text = "[" + " ".join(vector(row) for row in grid) + "]"
    return "(check " + " ".join(
        [L.int(case), grid_text, L.int(k), vector(expected)]
    ) + ")"
