def render(case, args, expected) -> str:
    x, shift = args
    return f"check({L.int(case)}, {L.long(x)}, {L.long(shift)}, {L.str(expected)})"
