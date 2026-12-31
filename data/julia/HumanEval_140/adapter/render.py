def render(case, args, expected) -> str:
    text = args[0]
    return f"check({case}, {L.str(text)}, {L.str(expected)})"
