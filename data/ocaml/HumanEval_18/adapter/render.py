def render(case, args, expected):
    s, sub = args
    return f"check {L.int(case)} {L.str(s)} {L.str(sub)} {L.int(expected)}"
