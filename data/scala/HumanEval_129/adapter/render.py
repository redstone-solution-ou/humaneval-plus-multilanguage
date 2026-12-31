def render(case, args, expected):
    def longs(values):
        return "Seq[Long](" + ", ".join(L.long(v) for v in values) + ")"

    grid, k = args
    rows = "Seq[Seq[Long]](" + ", ".join(longs(row) for row in grid) + ")"
    return f"check({L.int(case)}, {rows}, {L.long(k)}, {longs(expected)})"
