def render(case, args, expected):
    s = L.str(args[0])
    items = L.list([L.str(x) for x in expected])
    return f"check {case} {s} {items}"
