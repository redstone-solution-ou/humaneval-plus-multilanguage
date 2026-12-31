def render(case, args, expected) -> str:
    lst = L.list([L.int64(x) for x in args[0]])
    want = L.none() if expected is None else L.some(L.int64(expected))
    return f"check {case} {lst} ({want})"
