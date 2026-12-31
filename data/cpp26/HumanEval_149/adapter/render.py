def render(case, args, expected):
    def strings(values):
        return "std::vector<std::string>{" + ", ".join(L.str(v) for v in values) + "}"

    return f"test_check({case}, {strings(args[0])}, {strings(expected)})"
