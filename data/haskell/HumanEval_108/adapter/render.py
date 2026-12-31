def render(case, args, expected):
    items = ", ".join(L.int(x) for x in args[0])
    return "check " + str(case) + " [" + items + "] " + L.int(expected)
