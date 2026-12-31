def render(case, args, expected) -> str:
    sentence = args[0]
    return f"check({L.int(case)}, {L.str(sentence)}, {L.str(expected)})"
