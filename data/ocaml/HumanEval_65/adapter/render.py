def render(case, args, expected):
    x, shift = args
    return f"check {L.int(case)} {L.int(x)} {L.int(shift)} {L.str(expected)}"
