def render(case, args, expected):
    operations = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + operations + " " + L.bool(expected) + ")"
