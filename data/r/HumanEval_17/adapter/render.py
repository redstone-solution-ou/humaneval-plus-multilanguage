def render(case, args, expected) -> str:
    if expected:
        want = "c(" + ", ".join(L.int(x) for x in expected) + ")"
    else:
        want = "integer(0)"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + want + ")"
