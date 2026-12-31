def render(case, args, expected):
    items = " ".join(L.str(item) for item in expected)
    return "(check " + L.int(case) + " " + L.str(args[0]) + " [" + items + "])"
