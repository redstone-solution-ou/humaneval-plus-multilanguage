def render(case, args, expected):
    strings = args[0]
    items = L.array("const char *", [L.str(s) for s in strings])
    return f"test_check({case}, {items}, {len(strings)}, {L.str(expected)})"
