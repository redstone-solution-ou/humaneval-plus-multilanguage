def render(case, args, expected) -> str:
    n = L.num(args[0])
    if expected:
        items = "c(" + ", ".join(L.num(v) for v in expected) + ")"
    else:
        items = "numeric(0)"
    return f"check({L.int(case)}, {n}, {items})"
