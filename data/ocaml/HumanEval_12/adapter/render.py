def render(case, args, expected) -> str:
    strings = "[" + "; ".join(L.str(s) for s in args[0]) + "]"
    if expected is None:
        result = L.none()
    else:
        result = "(" + L.some(L.str(expected)) + ")"
    return f"check {L.int(case)} {strings} {result}"
