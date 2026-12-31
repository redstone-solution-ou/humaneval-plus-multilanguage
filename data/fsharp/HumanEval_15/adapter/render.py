def render(case, args, expected) -> str:
    n = args[0]
    return f"check {L.int(case)} {L.int64(n)} {L.str(expected)}"
