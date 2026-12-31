def render(case, args, expected):
    items = ", ".join(L.int(v) for v in args[0])
    return f"test_check({case}, std::vector<std::int64_t>{{{items}}}, {L.bool(expected)})"
