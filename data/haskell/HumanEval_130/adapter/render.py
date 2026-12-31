def render(case, args, expected):
    items = ", ".join(L.double(x) for x in expected)
    return f"check {L.int(case)} {L.int(args[0])} [{items}]"
