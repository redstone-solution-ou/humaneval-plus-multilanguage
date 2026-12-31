def render(case, args, expected) -> str:
    a, b = args
    return f"check({L.int(case)}, {L.int(a)}, {L.int(b)}, {L.int(expected)})"
