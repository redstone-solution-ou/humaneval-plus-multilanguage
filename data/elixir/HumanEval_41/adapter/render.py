def render(case, args, expected):
    n, = args
    return f"check({L.int(case)}, {L.int(n)}, {L.int(expected)})"
