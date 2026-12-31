def render(case, args, expected):
    strings = args[0]
    items = ", ".join(L.str(s) for s in strings)
    return f"test_check({case}, std::vector<std::string>{{{items}}}, {L.str(expected)})"
