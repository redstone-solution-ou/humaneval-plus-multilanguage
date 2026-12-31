def render(case, args, expected):
    a, b = args
    return f"check({case}, {L.long(a)}, {L.long(b)}, {L.long(expected)})"
