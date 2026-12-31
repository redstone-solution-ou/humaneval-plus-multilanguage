def render(case, args, expected):
    lst = args[0]
    items = ", ".join(L.int(x) for x in lst)
    return f"test_check({case}, std::vector<std::int64_t>{{{items}}}, {L.bool(expected)})"
