def render(case, args, expected):
    items = "[" + "; ".join(L.int(x) for x in expected) + "]"
    return f"check {case} {L.int(args[0])} {items}"
