def render(case, args, expected) -> str:
    s = args[0]
    return "(check " + L.int(case) + " " + L.str(s) + " " + L.int(expected) + ")"
