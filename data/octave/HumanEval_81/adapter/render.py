def render(case, args, expected) -> str:
    grades = L.row([L.float(g) for g in args[0]])
    letters = L.cell([L.str(s) for s in expected])
    return f"check({case}, {grades}, {letters})"
