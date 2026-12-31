def render(case, args, expected) -> str:
    a, b = args
    return f"Check({case}, {L.long(a)}, {L.long(b)}, {L.long(expected)})"
