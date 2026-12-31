def render(case, args, expected) -> str:
    coll = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + coll + " " + L.int(expected) + ")"
