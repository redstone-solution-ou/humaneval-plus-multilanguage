def render(case, args, expected):
    a, b = args
    return f"check({L.int(case)}, {L.long(a)}, {L.long(b)}, {L.long(expected)})"
