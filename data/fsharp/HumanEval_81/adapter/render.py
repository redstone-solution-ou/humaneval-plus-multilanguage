def render(case, args, expected):
    grades = L.list([L.float(float(g)) for g in args[0]])
    letters = L.list([L.str(s) for s in expected])
    return f"check {case} {grades} {letters}"
