def render(case, args, expected) -> str:
    return f"check {case} {L.int(expected)} {L.int(args[0])}"
