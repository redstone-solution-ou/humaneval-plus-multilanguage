def render(case, args, expected) -> str:
    word = args[0]
    return f"check({L.int(case)}, {L.str(word)}, {L.str(expected)})"
