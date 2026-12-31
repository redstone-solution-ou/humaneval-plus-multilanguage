def render(case, args, expected):
    arr = L.list([L.int(x) for x in args[0]])
    exp = L.list([L.str(s) for s in expected])
    return f"check {case} {arr} {exp}"
