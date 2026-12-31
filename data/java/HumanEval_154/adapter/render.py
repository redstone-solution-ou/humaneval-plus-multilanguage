def render(case, args, expected) -> str:
    a, b = args
    return f"check({L.int(case)}, {L.str(a)}, {L.str(b)}, {L.bool(expected)})"
