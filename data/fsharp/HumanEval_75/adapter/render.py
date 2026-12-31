def render(case, args, expected) -> str:
    a = L.int64(args[0])
    return f"check {L.int(case)} ({a}) {L.bool(expected)}"
