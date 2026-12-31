def render(case, args, expected):
    numbers = "[" + " ".join(L.int(int(x)) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + numbers + " " + L.bool(expected) + ")"
