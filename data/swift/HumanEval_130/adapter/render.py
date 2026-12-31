def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.double(v) for v in expected)
    return f"check({L.int(case)}, {L.int(n)}, [{items}])"
