def render(case, args, expected) -> str:
    n = L.int(int(args[0]))
    return "(check " + L.int(case) + " " + n + " " + L.int(int(expected)) + ")"
