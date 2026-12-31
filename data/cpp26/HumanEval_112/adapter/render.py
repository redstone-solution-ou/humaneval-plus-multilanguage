def render(case, args, expected):
    s, c = args
    text, flag = expected
    return (
        f"test_check({case}, {L.str(s)}, {L.str(c)}, "
        f"std::tuple<std::string, bool>{{{L.str(text)}, {L.bool(flag)}}})"
    )
