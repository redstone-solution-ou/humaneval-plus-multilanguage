def render(case, args, expected) -> str:
    q, w = args
    items = L.list([L.int64(x) for x in q])
    return f"check {case} {items} ({L.int64(w)}) {L.bool(expected)}"
