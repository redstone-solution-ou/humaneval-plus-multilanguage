def render(case, args, expected) -> str:
    s, = args
    return f"check({L.num(case)}, {L.str(s)}, {L.num(expected)})"
