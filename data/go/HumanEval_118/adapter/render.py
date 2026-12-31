def render(case, args, expected) -> str:
    word = args[0]
    return f"check(t, {case}, {L.str(word)}, {L.str(expected)})"
