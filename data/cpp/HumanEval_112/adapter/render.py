def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    return (
        f"test_check({case}, {L.str(s)}, {L.str(c)}, "
        f"std::pair<std::string, bool>{{{L.str(text)}, {L.bool(flag)}}})"
    )
