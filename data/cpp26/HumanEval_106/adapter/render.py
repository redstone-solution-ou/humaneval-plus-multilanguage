def render(case, args, expected):
    n = args[0]
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {L.int(n)}, std::vector<std::int64_t>{{{items}}})"
