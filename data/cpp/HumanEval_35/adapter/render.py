def render(case, args, expected) -> str:
    numbers = ", ".join(L.double(float(x)) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{numbers}}}, {L.double(float(expected))})"
