def render(case, args, expected) -> str:
    number, = args
    return f"check {L.int(case)} {L.int64(number)} {L.str(expected)}"
