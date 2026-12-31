def render(case, args, expected) -> str:
    strings = L.list([L.str(s) for s in args[0]])
    if expected is None:
        want = L.none()
    else:
        want = L.some(L.str(expected))
    return f"check {case} {strings} ({want})"
