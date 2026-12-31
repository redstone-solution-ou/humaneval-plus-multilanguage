def render(case, args, expected):
    n = L.int(args[0])
    pair = ", ".join(L.int(v) for v in expected)
    return f"test_check({case}, {n}, {{{pair}}})"
