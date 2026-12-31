def render(case, args, expected) -> str:
    n = args[0]
    return f"check {case} ({L.int64(n)}) ({L.int64(expected)})"
