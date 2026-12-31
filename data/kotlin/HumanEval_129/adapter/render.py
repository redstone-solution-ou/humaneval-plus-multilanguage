def render(case, args, expected):
    def longs(values):
        return "listOf(" + ", ".join(L.long(v) for v in values) + ")"

    grid, k = args
    rows = "listOf(" + ", ".join(longs(row) for row in grid) + ")"
    return f"check({L.int(case)}, {rows}, {L.long(k)}, {longs(expected)})"
