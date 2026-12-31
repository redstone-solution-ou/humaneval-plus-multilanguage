def render(case, args, expected) -> str:
    word, pattern = args
    return f"check({case}, {L.str(word)}, {L.str(pattern)}, {L.bool(expected)})"
