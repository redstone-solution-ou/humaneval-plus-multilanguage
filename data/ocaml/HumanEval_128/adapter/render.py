def render(case, args, expected):
    arr = L.list([L.int(x) for x in args[0]])
    if expected is None:
        want = L.none()
    else:
        want = L.some(L.int(expected))
    return f"check {case} ({arr}) ({want})"
