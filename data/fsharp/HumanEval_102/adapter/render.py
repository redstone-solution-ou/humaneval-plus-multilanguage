def render(case, args, expected) -> str:
    x, y = args
    return f"check {L.int(case)} ({L.int64(x)}) ({L.int64(y)}) ({L.int64(expected)})"
