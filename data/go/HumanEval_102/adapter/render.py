def render(case, args, expected):
    x, y = args
    return f"check(t, {L.int(case)}, {L.int(x)}, {L.int(y)}, {L.int(expected)})"
