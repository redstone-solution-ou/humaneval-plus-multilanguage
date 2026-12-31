def render(case, args, expected):
    xs = ", ".join(L.int(v) for v in args[0])
    return f"test_check({case}, std::vector<std::int64_t>{{{xs}}}, {L.double(expected)})"
