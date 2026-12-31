def render(case, args, expected) -> str:
    a, b = args
    items = ", ".join(L.int(v) for v in expected)
    return f"check({case}, {L.int(a)}, {L.int(b)}, [{items}])"
