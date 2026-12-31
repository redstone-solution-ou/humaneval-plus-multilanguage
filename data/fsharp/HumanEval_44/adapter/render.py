def render(case, args, expected) -> str:
    x, radix = args
    return f"check {case} ({L.int64(x)}) ({L.int64(radix)}) {L.str(expected)}"
