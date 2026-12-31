def render(case, args, expected) -> str:
    numbers = ", ".join(L.int(int(v)) for v in args[0])
    return f"test_check({case}, std::vector<std::int64_t>{{{numbers}}}, {L.bool(expected)})"
