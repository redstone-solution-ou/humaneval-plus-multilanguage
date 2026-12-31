def render(case, args, expected):
    numbers = "std::vector<double>{" + ", ".join(L.double(x) for x in args[0]) + "}"
    return f"test_check({case}, {numbers}, {L.int(expected)})"
