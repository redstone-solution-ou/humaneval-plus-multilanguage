def render(case, args, expected):
    lst1, lst2 = args

    def vec(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    return "(check " + " ".join([str(case), vec(lst1), vec(lst2), L.str(expected)]) + ")"
