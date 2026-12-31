def render(case, args, expected) -> str:
    items = L.list([L.int64(x) for x in args[0]])
    return f"check {case} {items} {L.bool(expected)}"
