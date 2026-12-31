def render(case, args, expected):
    lst, x = args
    rows = ", ".join("{" + ", ".join(L.int(v) for v in row) + "}" for row in lst)
    coords = ", ".join("{" + ", ".join(L.int(v) for v in coord) + "}" for coord in expected)
    return "check(t, %d, [][]int{%s}, %s, []Coord{%s})" % (case, rows, L.int(x), coords)
