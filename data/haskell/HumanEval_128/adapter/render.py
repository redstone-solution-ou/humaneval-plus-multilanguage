def render(case, args, expected):
    arr = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    if expected is None:
        want = L.nothing()
    else:
        want = L.just(L.int(expected))
    return f"check {case} {arr} ({want})"
