def render(case, args, expected):
    def vector(items):
        return "[" + " ".join(L.int(x) for x in items) + "]"

    return "(check " + L.int(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
