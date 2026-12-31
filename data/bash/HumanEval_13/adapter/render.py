def render(case, args, expected) -> str:
    a, b = args
    return f"check {case} {L.int(expected)} {L.int(a)} {L.int(b)}"
