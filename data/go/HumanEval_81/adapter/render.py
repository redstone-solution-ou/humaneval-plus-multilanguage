def render(case, args, expected):
    grades = "[]float64{" + ", ".join(L.float(x) for x in args[0]) + "}"
    letters = "[]string{" + ", ".join(L.str(x) for x in expected) + "}"
    return "check(t, " + L.int(case) + ", " + grades + ", " + letters + ")"
