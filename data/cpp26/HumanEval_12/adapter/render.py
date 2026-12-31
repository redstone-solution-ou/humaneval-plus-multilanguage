def render(case, args, expected) -> str:
    strings = "std::vector<std::string>{" + ", ".join(L.str(s) for s in args[0]) + "}"
    want = L.nullopt() if expected is None else L.str(expected)
    return f"test_check({case}, {strings}, {want})"
