def render(case, args, expected) -> str:
    word = "true" if expected else "false"
    return f"check {L.int(case)} {L.str(args[0])} {word}"
