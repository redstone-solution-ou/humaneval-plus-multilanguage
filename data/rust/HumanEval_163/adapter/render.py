def render(case, args, expected) -> str:
    a, b = args
    items = ", ".join(L.int(x) for x in expected)
    return f"check({case}, {L.int(a)}, {L.int(b)}, vec![{items}])"
