def render(case, args, expected) -> str:
    arr = L.array([L.int64(x) for x in args[0]])
    return f"check {L.int(case)} {arr} {L.int64(expected)}"
