def render(case, args, expected) -> str:
    a, b = args
    return f"check({L.int(case)}, {L.num(a)}, {L.num(b)}, {L.num(expected)})"
