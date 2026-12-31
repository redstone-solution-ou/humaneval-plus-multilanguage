def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({case}, {L.str(args[0])}, std::vector<std::int64_t>{{{items}}})"
