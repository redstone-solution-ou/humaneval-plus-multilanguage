def render(case, args, expected):
    items = " ".join(L.int(x) for x in args[0])
    return "(check " + L.int(case) + " [" + items + "] " + L.int(expected) + ")"
