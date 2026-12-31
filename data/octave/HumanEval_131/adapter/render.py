def render(case, args, expected) -> str:
    return f"check({case}, {L.num(args[0])}, {L.num(expected)})"
