def render(case, args, expected):
    string = L.str(args[0])
    items = L.array("const char *", [L.str(item) for item in expected])
    return f"test_check({case}, {string}, {items}, {len(expected)})"
