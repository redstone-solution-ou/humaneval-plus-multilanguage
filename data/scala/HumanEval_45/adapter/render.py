def render(case, args, expected) -> str:
    a, h = args
    return f"check({L.int(case)}, {L.double(a)}, {L.double(h)}, {L.double(expected)})"
