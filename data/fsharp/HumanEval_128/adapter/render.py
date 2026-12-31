def render(case, args, expected):
    arr = L.list([L.int64(x) for x in args[0]])
    if expected is None:
        want = L.none()
    else:
        want = L.some(L.int64(expected))
    return f"check {L.int(case)} ({arr}) ({want})"
