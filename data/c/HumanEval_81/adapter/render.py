def render(case, args, expected):
    grades = args[0]
    grades_c = L.array("double", [L.double(g) for g in grades])
    expected_c = L.array("const char *", [L.str(s) for s in expected])
    return f"test_check({case}, {grades_c}, {len(grades)}, {expected_c}, {len(expected)})"
