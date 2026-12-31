def render(case, args, expected):
    n, x, y = args
    return f"check({case}, {L.int(n)}, {L.int(x)}, {L.int(y)}, {L.int(expected)})"
