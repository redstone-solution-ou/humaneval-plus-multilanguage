def render(case, args, expected):
    coll = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    exp = L.nil() if expected is None else L.int(expected)
    return "(check " + str(case) + " " + coll + " " + exp + ")"
