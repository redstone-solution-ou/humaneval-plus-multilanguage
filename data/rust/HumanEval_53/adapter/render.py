def render(case, args, expected) -> str:
    x, y = args
    return f"check({case}, {L.i128(int(x))}, {L.i128(int(y))}, {L.i128(int(expected))})"
