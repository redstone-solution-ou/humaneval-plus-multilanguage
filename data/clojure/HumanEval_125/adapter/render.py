def render(case, args, expected) -> str:
    if isinstance(expected, (list, tuple)):
        want = "[" + " ".join(L.str(s) for s in expected) + "]"
    else:
        want = L.int(expected)
    return "(check " + L.int(case) + " " + L.str(args[0]) + " " + want + ")"
