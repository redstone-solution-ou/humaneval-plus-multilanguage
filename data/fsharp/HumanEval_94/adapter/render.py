def render(case, args, expected) -> str:
    numbers = L.list([L.int64(x) for x in args[0]])
    return f"check {L.int(case)} {numbers} ({L.int64(expected)})"
