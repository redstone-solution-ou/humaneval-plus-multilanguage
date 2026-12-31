def render(case, args, expected):
    n = args[0]
    items = L.list([L.int(x) for x in expected])
    return f"check {case} {L.int(n)} {items}"
