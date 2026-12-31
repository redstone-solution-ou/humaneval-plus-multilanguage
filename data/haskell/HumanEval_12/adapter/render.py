def render(case, args, expected):
    strings = "[" + ", ".join(L.str(s) for s in args[0]) + "]"
    if expected is None:
        want = L.nothing()
    else:
        want = "(" + L.just(L.str(expected)) + ")"
    return f"check {L.int(case)} {strings} {want}"
