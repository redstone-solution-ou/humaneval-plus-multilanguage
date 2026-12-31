def render(case, args, expected):
    grid, capacity = args
    rows = " ".join("[" + " ".join(L.int(v) for v in row) + "]" for row in grid)
    return "(check {} [{}] {} {})".format(case, rows, L.int(capacity), L.int(expected))
