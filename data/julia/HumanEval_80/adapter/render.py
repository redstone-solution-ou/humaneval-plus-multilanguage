def render(case, args, expected) -> str:
    (s,) = args
    return f"check({case}, {L.str(s)}, {L.bool(expected)})"
