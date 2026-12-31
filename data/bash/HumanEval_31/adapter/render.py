def render(case, args, expected) -> str:
    want = "true" if expected else "false"
    return f"check {L.int(case)} {want} {L.int(args[0])}"
