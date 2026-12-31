def render(case, args, expected) -> str:
    n, p = args
    return f"check {case} ({L.int64(n)}) ({L.int64(p)}) ({L.int64(expected)})"
