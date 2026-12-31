def render(case, args, expected):
    grades = "List.of(" + ", ".join(L.double(g) for g in args[0]) + ")"
    letters = "List.of(" + ", ".join(L.str(s) for s in expected) + ")"
    return "check(" + L.int(case) + ", " + grades + ", " + letters + ")"
