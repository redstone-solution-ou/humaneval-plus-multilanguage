def render(case, args, expected):
    def vec(items):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in items) + "}"

    return f"test_check({case}, {vec(args[0])}, {vec(expected)})"
