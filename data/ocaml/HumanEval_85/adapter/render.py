def render(case, args, expected):
    lst = L.list([L.int(x) for x in args[0]])
    return f"check {case} ({lst}) ({L.int(expected)})"
