def render(case, args, expected) -> str:
    arr = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    exp = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"test_check({L.int(case)}, {arr}, {exp})"
