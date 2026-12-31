def render(case, args, expected):
    lst = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"test_check({case}, {lst}, {L.bool(expected)})"
