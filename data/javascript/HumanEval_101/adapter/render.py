def render(case, args, expected) -> str:
    items = ", ".join(L.str(word) for word in expected)
    return f"check({case}, {L.str(args[0])}, [{items}])"
