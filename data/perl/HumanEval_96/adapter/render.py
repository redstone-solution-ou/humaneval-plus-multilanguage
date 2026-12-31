def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.int(x) for x in expected)
    return f"check({case}, {L.int(n)}, [{items}])"
