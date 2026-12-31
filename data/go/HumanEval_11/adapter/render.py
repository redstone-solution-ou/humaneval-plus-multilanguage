def render(case, args, expected):
    a, b = args
    return f"check(t, {L.int(case)}, {L.str(a)}, {L.str(b)}, {L.str(expected)})"
