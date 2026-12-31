def render(case, args, expected):
    lst = L.list([L.int(x) for x in args[0]])
    exp = L.none() if expected is None else L.some(L.int(expected))
    return f"check {case} {lst} ({exp})"
