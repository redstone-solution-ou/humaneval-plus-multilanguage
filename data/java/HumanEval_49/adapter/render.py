def render(case, args, expected) -> str:
    n, p = args
    return f"check({L.int(case)}, {L.long(n)}, {L.long(p)}, {L.long(expected)})"
