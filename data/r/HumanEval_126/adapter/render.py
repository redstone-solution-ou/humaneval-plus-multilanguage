def render(case, args, expected):
    items = args[0]
    if items:
        x = "c(" + ", ".join(L.num(v) for v in items) + ")"
    else:
        x = "numeric(0)"
    return "check(" + L.int(case) + ", " + x + ", " + L.bool(expected) + ")"
