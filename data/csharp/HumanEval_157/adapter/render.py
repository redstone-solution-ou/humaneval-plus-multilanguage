def render(case, args, expected) -> str:
    a, b, c = args
    return f"Check({case}, {L.double(a)}, {L.double(b)}, {L.double(c)}, {L.bool(expected)})"
