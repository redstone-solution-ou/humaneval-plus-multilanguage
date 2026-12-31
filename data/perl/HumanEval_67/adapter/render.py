def render(case, args, expected) -> str:
    s, n = args
    return f"check({case}, {L.str(s)}, {L.int(n)}, {L.int(expected)})"
