def render(case, args, expected) -> str:
    x, y = args
    return f"check({L.int(case)}, {L.num(x)}, {L.num(y)}, {L.num(expected)})"
