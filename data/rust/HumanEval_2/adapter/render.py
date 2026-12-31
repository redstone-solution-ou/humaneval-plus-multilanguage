def render(case, args, expected):
    return f"check({case}, {L.float(args[0])}, {L.float(expected)})"
