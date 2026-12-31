def render(case, args, expected):
    x, base = args
    return f"check {L.int(case)} {L.int(x)} {L.int(base)} {L.str(expected)}"
