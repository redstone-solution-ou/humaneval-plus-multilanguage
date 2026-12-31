def render(case, args, expected) -> str:
    s = args[0]
    items = ", ".join(L.str(word) for word in expected)
    return f"check({case}, {L.str(s)}, {{{items}}})"
