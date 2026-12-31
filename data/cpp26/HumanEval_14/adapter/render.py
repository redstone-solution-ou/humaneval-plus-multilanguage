def render(case, args, expected) -> str:
    text = L.str(args[0])
    items = ", ".join(L.str(item) for item in expected)
    return f"test_check({case}, {text}, std::vector<std::string>{{{items}}})"
