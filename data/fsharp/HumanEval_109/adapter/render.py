def render(case, args, expected) -> str:
    arr = L.array([L.int64(x) for x in args[0]])
    return f"check {case} {arr} {L.bool(expected)}"
