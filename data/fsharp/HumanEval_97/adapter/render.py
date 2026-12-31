def render(case, args, expected) -> str:
    a, b = args
    return f"check {case} ({L.int64(a)}) ({L.int64(b)}) ({L.int64(expected)})"
