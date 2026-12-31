def render(case, args, expected):
    def vec(items):
        return "[" + " ".join(L.str(s) for s in items) + "]"

    lst1, lst2 = args
    return "(check " + " ".join([L.int(case), vec(lst1), vec(lst2), vec(expected)]) + ")"
