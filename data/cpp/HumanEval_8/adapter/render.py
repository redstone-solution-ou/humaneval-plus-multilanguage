def render(case, args, expected) -> str:
    numbers = ", ".join(L.int(int(v)) for v in args[0])
    result = ", ".join(L.int(int(v)) for v in expected)
    return (
        f"test_check({case}, std::vector<std::int64_t>{{{numbers}}}, "
        f"std::tuple<std::int64_t, std::int64_t>{{{result}}})"
    )
