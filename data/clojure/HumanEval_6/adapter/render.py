def render(case, args, expected):
    items = " ".join(L.int(x) for x in expected)
    return "(check " + str(case) + " " + L.str(args[0]) + " [" + items + "])"
