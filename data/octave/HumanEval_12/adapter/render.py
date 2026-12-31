def render(case, args, expected) -> str:
    strings = L.cell([L.str(s) for s in args[0]])
    want = L.empty() if expected is None else L.str(expected)
    return "check(" + L.num(case) + ", " + strings + ", " + want + ")"
