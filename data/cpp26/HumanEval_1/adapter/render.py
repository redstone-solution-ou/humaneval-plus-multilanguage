def render(case, args, expected):
    items = ", ".join(L.str(item) for item in expected)
    return f"test_check({case}, {L.str(args[0])}, std::vector<std::string>{{{items}}})"
