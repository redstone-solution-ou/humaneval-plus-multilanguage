def render(case, args, expected) -> str:
    arr = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    exp = L.null() if expected is None else L.int(expected)
    return f"test_check({L.int(case)}, {arr}, {exp})"
