def render(case, args, expected) -> str:
    x, n = args
    return f"check({case}, {L.i128(x)}, {L.i128(n)}, {L.bool(expected)})"
