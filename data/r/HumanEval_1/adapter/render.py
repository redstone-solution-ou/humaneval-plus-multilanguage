def render(case, args, expected) -> str:
    if expected:
        want = "c(" + ", ".join(L.str(s) for s in expected) + ")"
    else:
        want = "character(0)"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + want + ")"
