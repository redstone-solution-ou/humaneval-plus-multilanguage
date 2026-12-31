def render(case, args, expected):
    items = ", ".join(L.int(x) for x in args[0])
    lst = "std::vector<std::int64_t>{" + items + "}"
    if expected is None:
        exp = L.nullopt()
    else:
        exp = "std::optional<std::int64_t>{" + L.int(expected) + "}"
    return f"test_check({case}, {lst}, {exp})"
