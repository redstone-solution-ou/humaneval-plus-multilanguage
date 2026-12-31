def render(case, args, expected) -> str:
    strings = "std::vector<std::string>{" + ", ".join(L.str(s) for s in args[0]) + "}"
    if expected is None:
        want = L.nullopt()
    else:
        want = "std::optional<std::string>(" + L.str(expected) + ")"
    return f"test_check({case}, {strings}, {want})"
