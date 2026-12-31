def render(case, args, expected):
    grades = "listOf<Double>(" + ", ".join(L.double(float(g)) for g in args[0]) + ")"
    result = "listOf<String>(" + ", ".join(L.str(s) for s in expected) + ")"
    return f"check({case}, {grades}, {result})"
