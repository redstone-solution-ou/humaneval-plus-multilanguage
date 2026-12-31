def render(case, args, expected) -> str:
    s, n = args
    items = ", ".join(L.str(word) for word in expected)
    return f"test_check({L.int(case)}, {L.str(s)}, {L.int(n)}, [{items}])"
