def render(case, args, expected) -> str:
    items = ", ".join(L.str(s) for s in expected)
    return f"test_check({L.int(case)}, {L.str(args[0])}, [{items}])"
