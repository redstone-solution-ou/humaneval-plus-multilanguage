def render(case, args, expected):
    n = args[0]
    items = L.list([L.float(x) for x in expected])
    return f"check {L.int(case)} ({L.int(n)}) ({items})"
