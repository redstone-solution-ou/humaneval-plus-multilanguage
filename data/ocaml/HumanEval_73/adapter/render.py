def render(case, args, expected):
    arr = L.array([L.int(x) for x in args[0]])
    return f"check {L.int(case)} {arr} {L.int(expected)}"
