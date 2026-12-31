def render(case, args, expected) -> str:
    grades = ", ".join(L.double(float(x)) for x in args[0])
    letters = ", ".join(L.str(s) for s in expected)
    return (
        f"test_check({case}, std::vector<double>{{{grades}}}, "
        f"std::vector<std::string>{{{letters}}})"
    )
