def render(case, args, expected) -> str:
    n = args[0]
    if expected:
        items = "c(" + ", ".join(L.float(v) for v in expected) + ")"
    else:
        items = "numeric(0)"
    return f"check({L.int(case)}, {L.num(n)}, {items})"
