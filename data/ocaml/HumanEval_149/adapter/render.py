def render(case, args, expected):
    words = L.list([L.str(s) for s in args[0]])
    result = L.list([L.str(s) for s in expected])
    return f"check {case} {words} {result}"
