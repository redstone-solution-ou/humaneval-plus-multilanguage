def render(case, args, expected):
    words = L.array("const char *const", [L.str(w) for w in expected])
    return f"test_check({case}, {L.str(args[0])}, {words}, {len(expected)})"
