def render(case, args, expected):
    a, b = args
    items = L.list([L.int(x) for x in expected])
    return f"check {L.int(case)} {L.int(a)} {L.int(b)} {items}"
