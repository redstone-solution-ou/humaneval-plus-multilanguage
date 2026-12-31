def render(case, args, expected) -> str:
    items = ", ".join(L.int(value) for value in expected)
    return f"test_check({case}, {L.int(args[0])}, std::vector<std::int64_t>{{{items}}})"
