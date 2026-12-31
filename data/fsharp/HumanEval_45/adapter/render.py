def render(case, args, expected) -> str:
    a, h = args
    return f"check {case} ({L.float(a)}) ({L.float(h)}) ({L.float(expected)})"
