def render(case, args, expected):
    words = "[" + " ".join(L.str(w) for w in args[0]) + "]"
    return "(check " + L.int(case) + " " + words + " " + L.str(expected) + ")"
