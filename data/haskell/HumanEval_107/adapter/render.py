def render(case, args, expected):
    n = args[0]
    pair = "(" + ", ".join(L.int(v) for v in expected) + ")"
    return "check " + str(case) + " (" + L.int(n) + ") " + pair
