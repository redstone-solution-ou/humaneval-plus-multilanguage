def render(case, args, expected) -> str:
    lst, x = args
    rows = L.list([L.list([L.int(v) for v in row]) for row in lst])
    coords = L.list(["(" + L.int(r) + ", " + L.int(c) + ")" for r, c in expected])
    return "check " + str(case) + " " + rows + " (" + L.int(x) + ") " + coords
