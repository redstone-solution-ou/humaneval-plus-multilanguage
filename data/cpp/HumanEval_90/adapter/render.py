def render(case, args, expected) -> str:
    numbers = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    if expected is None:
        want = L.nullopt()
    else:
        want = "std::optional<std::int64_t>(" + L.int(expected) + ")"
    return f"test_check({case}, {numbers}, {want})"
