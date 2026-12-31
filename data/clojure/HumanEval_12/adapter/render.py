def render(case, args, expected) -> str:
    strings = "[" + " ".join(L.str(s) for s in args[0]) + "]"
    result = L.nil() if expected is None else L.str(expected)
    return "(check " + L.int(case) + " " + strings + " " + result + ")"
