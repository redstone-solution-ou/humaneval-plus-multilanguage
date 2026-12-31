def render(case, args, expected) -> str:
    strings = ", ".join(L.str(s) for s in args[0])
    return f"test_check({case}, std::vector<std::string>{{{strings}}}, {L.str(expected)})"
