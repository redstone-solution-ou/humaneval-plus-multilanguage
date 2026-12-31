def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        want = "Right(List(" + ", ".join(L.str(s) for s in expected) + "))"
    else:
        want = "Left(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + want + ")"
