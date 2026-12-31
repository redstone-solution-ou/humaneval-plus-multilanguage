def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = ", ".join(L.float(x) for x in expected)
    return f"test_check({L.int(case)}, {n}, [{items}])"
