def render(case, args, expected) -> str:
    a, b = args
    want = "true" if expected else "false"
    return f"check {L.int(case)} {want} {L.str(a)} {L.str(b)}"
