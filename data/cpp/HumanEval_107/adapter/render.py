def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.int(v) for v in expected)
    return f"test_check({case}, {L.int(n)}, {{{items}}})"
