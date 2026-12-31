def render(case, args, expected):
    def opt(value):
        if value is None:
            return L.nullopt()
        return "std::optional<std::int64_t>(" + L.int(value) + ")"

    lst = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    result = "test_result_t{" + ", ".join(opt(x) for x in expected) + "}"
    return "test_check(" + str(case) + ", " + lst + ", " + result + ")"
