def render(case, args, expected) -> str:
    words = ", ".join(L.str(w) for w in args[0])
    return f"test_check({case}, std::vector<std::string>{{{words}}}, {L.str(expected)})"
