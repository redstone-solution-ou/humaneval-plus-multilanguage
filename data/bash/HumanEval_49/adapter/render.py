def render(case, args, expected) -> str:
    n, p = args
    return f"check {L.int(case)} {L.int(expected)} {L.int(n)} {L.int(p)}"
