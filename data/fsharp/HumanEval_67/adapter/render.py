def render(case, args, expected) -> str:
    s, n = args
    return f"check {L.int(case)} {L.str(s)} ({L.int64(n)}) ({L.int64(expected)})"
