def render(case, args, expected):
    grades = "[" + "; ".join(L.float(x) for x in args[0]) + "]"
    letters = "[" + "; ".join(L.str(s) for s in expected) + "]"
    return "check " + L.int(case) + " " + grades + " " + letters
