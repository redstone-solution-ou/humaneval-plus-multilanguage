def render(case, args, expected):
    n = args[0]
    items = ", ".join(L.double(v) for v in expected)
    return f"test_check({case}, {L.int(n)}, std::vector<double>{{{items}}})"
