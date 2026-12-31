def render(case, args, expected):
    items = ", ".join(L.int(x) for x in args[0])
    return f"test_check({case}, std::vector<std::int64_t>{{{items}}}, {L.int(expected)})"
