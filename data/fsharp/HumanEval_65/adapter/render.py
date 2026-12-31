def render(case, args, expected) -> str:
    x, shift = args
    return f"check {case} ({L.bigint(x)}) ({L.bigint(shift)}) {L.str(expected)}"
