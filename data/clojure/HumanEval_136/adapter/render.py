def render(case, args, expected):
    def opt(value):
        return L.nil() if value is None else L.int(value)

    coll = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    want = "[" + " ".join(opt(x) for x in expected) + "]"
    return "(check " + str(case) + " " + coll + " " + want + ")"
