def render(case, args, expected) -> str:
    s = args[0]
    return f"check({case}, {L.str(s)}, {L.str(expected)})"
