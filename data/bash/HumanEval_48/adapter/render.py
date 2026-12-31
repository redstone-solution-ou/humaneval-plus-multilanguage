def render(case, args, expected) -> str:
    text = L.str(args[0])
    want = L.str("true" if expected else "false")
    return f"check {L.int(case)} {text} {want}"
