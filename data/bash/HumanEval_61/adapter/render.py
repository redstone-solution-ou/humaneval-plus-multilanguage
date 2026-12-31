def render(case, args, expected) -> str:
    word = "true" if expected else "false"
    return f"check {L.int(case)} {word} {L.str(args[0])}"
