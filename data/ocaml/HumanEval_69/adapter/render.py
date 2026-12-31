def render(case, args, expected):
    lst = L.list([L.int(x) for x in args[0]])
    return f"check {L.int(case)} {lst} ({L.int(expected)})"
