def render(case, args, expected):
    numbers = L.list([L.int(x) for x in args[0]])
    result = L.list([L.int(x) for x in expected])
    return f"check {case} {numbers} {result}"
