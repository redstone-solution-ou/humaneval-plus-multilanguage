def render(case, args, expected):
    grid, capacity = args
    if grid:
        rows = [L.row([L.num(x) for x in row]) for row in grid]
        matrix = "[" + "; ".join(rows) + "]"
    else:
        matrix = L.empty()
    return "check(%s, %s, %s, %s)" % (
        L.num(case), matrix, L.num(capacity), L.num(expected))
