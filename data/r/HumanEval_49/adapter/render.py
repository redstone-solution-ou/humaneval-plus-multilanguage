def render(case, args, expected) -> str:
    n, p = args
    return f"check({L.int(case)}, {L.num(n)}, {L.num(p)}, {L.num(expected)})"
