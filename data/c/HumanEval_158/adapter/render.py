def render(case, args, expected):
    words = args[0]
    array = L.array("const char *", [L.str(w) for w in words])
    return f"test_check({case}, {array}, {len(words)}, {L.str(expected)})"
