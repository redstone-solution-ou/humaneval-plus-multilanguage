def render(case, args, expected):
    return f"check({case}, {L.i128(args[0])}, {L.str(expected)})"
