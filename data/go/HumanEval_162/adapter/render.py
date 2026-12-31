def render(case, args, expected) -> str:
    text = L.str(args[0])
    if expected is None:
        want = L.str("") + ", " + L.bool(False)
    else:
        want = L.str(expected) + ", " + L.bool(True)
    return f"check(t, {L.int(case)}, {text}, {want})"
