def render(case, args, expected) -> str:
    return "(check " + L.int(case) + " " + L.int(args[0]) + " " + L.bool(expected) + ")"
