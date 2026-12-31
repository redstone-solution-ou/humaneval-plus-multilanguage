def render(case, args, expected):
    s, n = args
    words = L.array("const char *", [L.str(w) for w in expected])
    return f"test_check({case}, {L.str(s)}, {L.int(n)}, {words}, {len(expected)})"
