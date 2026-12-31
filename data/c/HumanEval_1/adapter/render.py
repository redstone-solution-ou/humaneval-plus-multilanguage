def render(case, args, expected):
    items = L.array("const char *", [L.str(s) for s in expected])
    return f"test_check({case}, {L.str(args[0])}, {items}, {len(expected)})"
