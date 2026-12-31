def render(case, args, expected):
    arr = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    exp = "[" + " ".join(L.str(s) for s in expected) + "]"
    return "(check " + str(case) + " " + arr + " " + exp + ")"
