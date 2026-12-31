def render(case, args, expected):
    strings = args[0]
    array = L.array("const char *", [L.str(s) for s in strings])
    result = L.null() if expected is None else L.str(expected)
    return f"test_check({case}, {array}, {len(strings)}, {result})"
