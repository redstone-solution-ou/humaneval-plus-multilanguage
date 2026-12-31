def render(case, args, expected) -> str:
    want = "true" if expected else "false"
    return f"check {L.int(case)} {L.str(args[0])} {want}"
