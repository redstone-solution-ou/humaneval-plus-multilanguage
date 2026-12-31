def render(case, args, expected) -> str:
    x, n = args
    return f"check({L.int(case)}, {L.int(x)}, {L.int(n)}, {L.bool(expected)})"
