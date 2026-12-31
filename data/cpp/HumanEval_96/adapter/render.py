def render(case, args, expected):
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {L.int(args[0])}, std::vector<std::int64_t>{{{items}}})"
