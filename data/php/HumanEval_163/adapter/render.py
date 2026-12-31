def render(case, args, expected) -> str:
    a, b = args
    items = ", ".join(L.int(x) for x in expected)
    return f"test_check({L.int(case)}, {L.int(a)}, {L.int(b)}, [{items}])"
