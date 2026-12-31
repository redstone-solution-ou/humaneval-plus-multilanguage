def render(case, args, expected):
    numbers = L.list([L.float(float(x)) for x in args[0]])
    return f"check {case} ({numbers}) ({L.int64(expected)})"
