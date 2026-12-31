def render(case, args, expected):
    n = args[0]
    items = " ".join(L.int(x) for x in expected)
    return "(check " + str(case) + " " + L.int(n) + " [" + items + "])"
