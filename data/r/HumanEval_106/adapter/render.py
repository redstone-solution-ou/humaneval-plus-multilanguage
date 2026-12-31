def render(case, args, expected) -> str:
    n = args[0]
    if len(expected) == 0:
        want = "numeric(0)"
    else:
        want = "c(" + ", ".join(L.num(v) for v in expected) + ")"
    return "check(" + L.int(case) + ", " + L.num(n) + ", " + want + ")"
