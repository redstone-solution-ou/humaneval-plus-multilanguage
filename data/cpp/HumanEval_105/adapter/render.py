def render(case, args, expected) -> str:
    arr = ", ".join(L.int(v) for v in args[0])
    exp = ", ".join(L.str(s) for s in expected)
    return (
        f"test_check({case}, std::vector<std::int64_t>{{{arr}}}, "
        f"std::vector<std::string>{{{exp}}})"
    )
