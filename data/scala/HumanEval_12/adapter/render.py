def render(case, args, expected) -> str:
    strings = "List(" + ", ".join(L.str(s) for s in args[0]) + ")"
    if expected is None:
        want = "None"
    else:
        want = "Some(" + L.str(expected) + ")"
    return "check(" + L.int(case) + ", " + strings + ", " + want + ")"
