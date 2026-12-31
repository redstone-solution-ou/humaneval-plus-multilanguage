def render(case, args, expected):
    grades = "[" + " ".join(L.double(float(g)) for g in args[0]) + "]"
    letters = "[" + " ".join(L.str(s) for s in expected) + "]"
    return "(check " + str(case) + " " + grades + " " + letters + ")"
