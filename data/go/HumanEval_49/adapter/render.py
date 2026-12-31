def render(case, args, expected) -> str:
    n, p = args
    return f"check(t, {L.int(case)}, {L.int(n)}, {L.int(p)}, {L.int(expected)})"
