def render(case, args, expected):
    items = ", ".join(L.double(x) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{items}}}, {L.int(expected)})"
