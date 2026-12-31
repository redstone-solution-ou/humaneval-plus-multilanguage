def render(case, args, expected) -> str:
    number, need, remaining = args
    items = ", ".join(L.int(v) for v in expected)
    return (
        f"test_check({case}, {L.int(number)}, {L.int(need)}, {L.int(remaining)}, "
        f"std::vector<std::int64_t>{{{items}}})"
    )
