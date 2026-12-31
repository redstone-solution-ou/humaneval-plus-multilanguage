def render(case, args, expected) -> str:
    (s,) = args
    return f"check({L.int(case)}, {L.str(s)}, {L.int(expected)})"
