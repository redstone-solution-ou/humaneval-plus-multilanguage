def render(case, args, expected) -> str:
    grades = "[" + ", ".join(L.float(g) for g in args[0]) + "]"
    letters = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return "test_check(" + L.int(case) + ", " + grades + ", " + letters + ")"
