def render(case, args, expected) -> str:
    n, = args
    return f"check({L.int(case)}, {L.long(n)}, {L.bool(expected)})"
