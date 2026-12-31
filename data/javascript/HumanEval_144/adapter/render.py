def render(case, args, expected):
    x, n = args
    return f"check({L.int(case)}, {L.str(x)}, {L.str(n)}, {L.bool(expected)})"
