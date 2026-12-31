def render(case, args, expected):
    n, m = args
    if isinstance(expected, str):
        kind, value = "std::string", L.str(expected)
    else:
        kind, value = "std::int64_t", L.int(expected)
    want = f"std::variant<std::int64_t, std::string>(std::in_place_type<{kind}>, {value})"
    return f"test_check({case}, {L.int(n)}, {L.int(m)}, {want})"
