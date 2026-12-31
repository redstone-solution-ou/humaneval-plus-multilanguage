def render(case, args, expected):
    parts = "listOf(" + ", ".join(L.str(s) for s in args[0]) + ")"
    return "check(" + str(case) + ", " + parts + ", " + L.str(expected) + ")"
