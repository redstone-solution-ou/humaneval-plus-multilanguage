def render(case, args, expected):
    n = L.int64(args[0])
    return f"check {L.int(case)} ({n}) {L.bool(expected)}"
