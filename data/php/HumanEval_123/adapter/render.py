def render(case, args, expected) -> str:
    n = L.str(str(args[0]))
    items = ", ".join(L.str(str(x)) for x in expected)
    return f"test_check({L.int(case)}, {n}, [{items}])"
