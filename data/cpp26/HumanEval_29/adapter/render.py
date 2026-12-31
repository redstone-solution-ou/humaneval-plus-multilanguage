def render(case, args, expected):
    def string_list(values):
        return "std::vector<std::string>{" + ", ".join(L.str(v) for v in values) + "}"

    strings, prefix = args
    return f"test_check({case}, {string_list(strings)}, {L.str(prefix)}, {string_list(expected)})"
