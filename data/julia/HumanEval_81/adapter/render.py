def render(case, args, expected) -> str:
    grades = L.vector("Float64", [L.float(x) for x in args[0]])
    letters = L.vector("String", [L.str(s) for s in expected])
    return f"check({case}, {grades}, {letters})"
