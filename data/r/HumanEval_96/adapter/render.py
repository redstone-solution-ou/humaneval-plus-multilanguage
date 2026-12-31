def render(case, args, expected) -> str:
    if expected:
        items = "c(" + ", ".join(L.num(v) for v in expected) + ")"
    else:
        items = "numeric(0)"
    return "check(" + L.int(case) + ", " + L.num(args[0]) + ", " + items + ")"
