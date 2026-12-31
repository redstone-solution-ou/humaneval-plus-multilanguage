def render(case, args, expected):
    s, n = args
    return f"check({case}, {L.str(s)}, {L.int(n)}, {L.int(expected)})"
