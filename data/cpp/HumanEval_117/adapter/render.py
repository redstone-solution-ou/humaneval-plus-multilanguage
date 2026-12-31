def render(case, args, expected):
    s, n = args
    items = ", ".join(L.str(w) for w in expected)
    return f"test_check({case}, {L.str(s)}, {L.int(n)}, std::vector<std::string>{{{items}}})"
