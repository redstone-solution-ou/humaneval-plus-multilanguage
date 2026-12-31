def render(case, args, expected):
    return f"check({case}, {L.long(args[0])}, {L.str(expected)})"
