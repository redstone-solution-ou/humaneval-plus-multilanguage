def render(case, args, expected) -> str:
    def vector(items):
        return "c(" + ", ".join(L.num(x) for x in items) + ")"

    grid, k = args
    matrix = "rbind(" + ", ".join(vector(row) for row in grid) + ")"
    return f"check({L.int(case)}, {matrix}, {L.num(k)}, {vector(expected)})"
