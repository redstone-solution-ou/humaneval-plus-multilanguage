def render(case, args, expected) -> str:
    return f"check {L.int(case)} {L.str(expected)} {L.int(args[0])}"
