def render(case, args, expected) -> str:
    if expected:
        values = ", ".join(L.int(v) for v in expected.values())
        keys = ", ".join(L.str(k) for k in expected.keys())
        want = "setNames(c(" + values + "), c(" + keys + "))"
    else:
        want = "integer(0)"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + want + ")"
