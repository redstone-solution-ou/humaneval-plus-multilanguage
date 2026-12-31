def render(case, args, expected):
    a, b = args
    return f"check({case}, {L.str(a)}, {L.str(b)}, {L.bool(expected)})"
