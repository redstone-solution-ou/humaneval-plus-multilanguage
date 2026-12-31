def render(case, args, expected) -> str:
    s, n = args
    words = ", ".join(L.str(w) for w in expected)
    return f"check({case}, {L.str(s)}, {L.int(n)}, [{words}])"
