def render(case, args, expected) -> str:
    x, base = args
    return f"check({L.int(case)}, {L.num(x)}, {L.num(base)}, {L.str(expected)})"
