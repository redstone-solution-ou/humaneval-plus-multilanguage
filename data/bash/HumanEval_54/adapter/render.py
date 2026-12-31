def render(case, args, expected) -> str:
    s0, s1 = args
    want = "true" if expected else "false"
    return f"check {L.int(case)} {want} {L.str(s0)} {L.str(s1)}"
