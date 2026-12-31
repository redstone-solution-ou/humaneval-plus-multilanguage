def render(case, args, expected):
    arr = L.list([L.int(x) for x in args[0]])
    want = L.list([L.int(x) for x in expected])
    return f"check {case} {arr} {want}"
