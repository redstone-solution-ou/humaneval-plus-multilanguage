def render(case, args, expected):
    arr = ", ".join(L.int(x) for x in args[0])
    return f"test_check({case}, std::vector<std::int64_t>{{{arr}}}, {L.int(expected)})"
