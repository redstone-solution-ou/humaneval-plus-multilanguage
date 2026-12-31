def render(case, args, expected):
    items = ", ".join(L.int(x) for x in args[0])
    lst = "std::vector<std::int64_t>{" + items + "}"
    return f"test_check({case}, {lst}, {L.str(str(expected))})"
