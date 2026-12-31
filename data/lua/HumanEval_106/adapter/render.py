def render(case, args, expected) -> str:
    n = args[0]
    items = ", ".join(L.int(value) for value in expected)
    return f"check({case}, {L.int(n)}, {{{items}}})"
