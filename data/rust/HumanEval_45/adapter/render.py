def render(case, args, expected) -> str:
    a, h = args
    return f"check({case}, {L.float(float(a))}, {L.float(float(h))}, {L.float(float(expected))})"
