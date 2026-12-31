def render(case, args, expected) -> str:
    s, n = args
    items = ", ".join(L.str(word) for word in expected)
    return f"check({case}, {L.str(s)}, {L.int(n)}, &[{items}])"
