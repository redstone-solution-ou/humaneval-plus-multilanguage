def render(case, args, expected):
    text = L.str(args[0])
    want = L.null() if expected is None else L.str(expected)
    return f"test_check({case}, {text}, {want})"
