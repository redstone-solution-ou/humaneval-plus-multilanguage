def render(case, args, expected):
    grades = "std::vector<double>{" + ", ".join(L.double(x) for x in args[0]) + "}"
    letters = "std::vector<std::string>{" + ", ".join(L.str(s) for s in expected) + "}"
    return f"test_check({case}, {grades}, {letters})"
