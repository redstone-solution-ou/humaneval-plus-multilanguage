def render(case, args, expected) -> str:
    word = "true" if expected else "false"
    return f"check {case} {L.str(args[0])} {word}"
