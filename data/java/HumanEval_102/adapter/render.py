def render(case, args, expected) -> str:
    x, y = args
    return f"check({L.int(case)}, {L.long(x)}, {L.long(y)}, {L.long(expected)})"
