def render(case, args, expected):
    n = args[0]
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({L.int(case)}, {L.int(n)}, [{items}])"
