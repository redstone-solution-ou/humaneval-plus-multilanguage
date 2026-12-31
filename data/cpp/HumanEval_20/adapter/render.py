def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(x) for x in args[0])
    result = ", ".join(L.double(x) for x in expected)
    return (
        f"test_check({case}, std::vector<double>{{{numbers}}}, "
        f"std::pair<double, double>{{{result}}})"
    )
