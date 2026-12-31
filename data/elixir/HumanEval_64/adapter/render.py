def render(case, args, expected) -> str:
    (word,) = args
    return f"check({L.int(case)}, {L.str(word)}, {L.int(expected)})"
