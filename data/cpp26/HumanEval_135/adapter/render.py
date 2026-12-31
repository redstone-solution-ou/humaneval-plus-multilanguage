def render(case, args, expected):
    arr = "std::vector<double>{" + ", ".join(L.double(x) for x in args[0]) + "}"
    return f"test_check({case}, {arr}, {L.int(expected)})"
