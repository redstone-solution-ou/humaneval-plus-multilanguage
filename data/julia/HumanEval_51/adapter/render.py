def render(case, args, expected) -> str:
    (text,) = args
    return f"check({case}, {L.str(text)}, {L.str(expected)})"
