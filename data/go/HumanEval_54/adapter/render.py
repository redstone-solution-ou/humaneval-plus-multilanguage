def render(case, args, expected) -> str:
    s0, s1 = args
    return f"check(t, {L.int(case)}, {L.str(s0)}, {L.str(s1)}, {L.bool(expected)})"
