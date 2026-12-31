def render(case, args, expected) -> str:
    x, base = args
    return f"check({L.int(case)}, {L.long(x)}, {L.long(base)}, {L.str(expected)})"
