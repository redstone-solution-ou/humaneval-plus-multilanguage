def render(case, args, expected):
    arr = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    exp = "std::vector<std::string>{" + ", ".join(L.str(s) for s in expected) + "}"
    return f"test_check({case}, {arr}, {exp})"
