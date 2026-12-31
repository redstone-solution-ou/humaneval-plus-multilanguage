def render(case, args, expected) -> str:
    return f"check {case} {L.int(expected)} {L.str(args[0])}"
