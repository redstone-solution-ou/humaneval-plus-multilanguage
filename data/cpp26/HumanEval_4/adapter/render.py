def render(case, args, expected):
    numbers = ", ".join(L.double(x) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{numbers}}}, {L.double(expected)})"
