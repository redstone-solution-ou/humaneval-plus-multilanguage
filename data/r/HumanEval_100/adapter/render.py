def render(case, args, expected) -> str:
    n = L.num(args[0])
    if expected:
        want = "c(" + ", ".join(L.num(x) for x in expected) + ")"
    else:
        want = "numeric(0)"
    return f"check({L.int(case)}, {n}, {want})"
