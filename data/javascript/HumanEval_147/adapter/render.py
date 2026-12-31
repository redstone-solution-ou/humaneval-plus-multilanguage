def render(case, args, expected) -> str:
    return f"check({case}, {L.int(int(args[0]))}, {L.int(int(expected))})"
