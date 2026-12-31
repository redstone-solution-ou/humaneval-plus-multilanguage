def render(case, args, expected):
    items = " ".join(L.int(v) for v in expected)
    return "(check " + str(case) + " " + L.int(args[0]) + " [" + items + "])"
