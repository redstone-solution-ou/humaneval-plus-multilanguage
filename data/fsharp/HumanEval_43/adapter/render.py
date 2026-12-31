def render(case, args, expected) -> str:
    numbers = L.list([L.int64(v) for v in args[0]])
    return f"check {case} {numbers} {L.bool(expected)}"
