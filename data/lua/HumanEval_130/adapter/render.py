def render(case, args, expected) -> str:
    items = ", ".join(L.float(value) for value in expected)
    return f"check({case}, {L.int(args[0])}, {{{items}}})"
