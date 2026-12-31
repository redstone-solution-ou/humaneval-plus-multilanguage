def render(case, args, expected) -> str:
    a, b = args
    items = L.list([L.int64(x) for x in expected])
    return f"check {L.int(case)} {L.int64(a)} {L.int64(b)} {items}"
