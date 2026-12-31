def render(case, args, expected):
    word = "true" if expected else "false"
    return f"check {L.int(case)} {word} {L.int(args[0])}"
