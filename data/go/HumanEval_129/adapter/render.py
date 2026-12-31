def render(case, args, expected):
    def ints(values):
        return "{" + ", ".join(L.int(v) for v in values) + "}"

    grid, k = args
    grid_text = "[][]int{" + ", ".join(ints(row) for row in grid) + "}"
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), grid_text, L.int(k), "[]int" + ints(expected)
    )
