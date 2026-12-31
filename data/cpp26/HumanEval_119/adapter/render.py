def render(case, args, expected):
    items = ", ".join(L.str(s) for s in args[0])
    return f"test_check({case}, std::vector<std::string>{{{items}}}, {L.str(expected)})"
