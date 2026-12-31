def render(case, args, expected) -> str:
    words = L.cell([L.str(word) for word in args[0]])
    return f"check({L.num(case)}, {words}, {L.str(expected)})"
