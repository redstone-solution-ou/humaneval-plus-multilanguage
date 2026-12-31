def render(case, args, expected) -> str:
    a, b = args
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {L.int(a)}, {L.int(b)}, std::vector<std::int64_t>{{{items}}})"
