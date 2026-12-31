def render(case, args, expected):
    q, w = args
    items = "[" + "; ".join(L.int(x) for x in q) + "]"
    return "check " + str(case) + " " + items + " (" + L.int(w) + ") " + L.bool(expected)
