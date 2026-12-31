def render(case, args, expected) -> str:
    x, n = args
    return f"check({case}, {L.str(x)}, {L.str(n)}, {L.bool(expected)})"
