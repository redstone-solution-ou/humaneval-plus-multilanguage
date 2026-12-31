def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {n}, std::vector<std::int64_t>{{{items}}})"
