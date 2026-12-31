def render(case, args, expected):
    l, t = args
    items = L.list([L.float(float(x)) for x in l])
    return f"check {case} {items} ({L.float(float(t))}) {L.bool(expected)}"
