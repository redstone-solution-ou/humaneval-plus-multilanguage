def render(case, args, expected) -> str:
    def opt(value):
        return L.nullopt() if value is None else L.int(value)

    lst = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    exp = "test_result_t{" + ", ".join(opt(x) for x in expected) + "}"
    return f"test_check({case}, {lst}, {exp})"
