def render(case, args, expected):
    text = L.str(args[0])
    result = L.null() if expected is None else L.str(expected)
    return f"test_check({L.int(case)}, {text}, {result})"
