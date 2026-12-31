def render(case, args, expected) -> str:
    numbers = L.list([L.int64(int(x)) for x in args[0]])
    return f"check {case} {numbers} {L.bool(expected)}"
