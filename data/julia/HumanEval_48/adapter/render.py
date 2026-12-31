def render(case, args, expected):
    return f"check({case}, {L.str(args[0])}, {L.bool(expected)})"
