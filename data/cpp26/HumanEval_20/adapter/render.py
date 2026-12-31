def render(case, args, expected):
    numbers = ", ".join(L.double(x) for x in args[0])
    first, second = expected
    return (
        f"test_check({case}, std::vector<double>{{{numbers}}}, "
        f"std::pair<double, double>{{{L.double(first)}, {L.double(second)}}})"
    )
