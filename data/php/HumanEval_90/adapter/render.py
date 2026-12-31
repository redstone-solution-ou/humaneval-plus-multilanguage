def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = L.null() if expected is None else L.int(expected)
    return f"test_check({L.int(case)}, {numbers}, {result})"
