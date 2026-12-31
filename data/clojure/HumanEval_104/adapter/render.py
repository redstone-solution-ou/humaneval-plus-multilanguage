def render(case, args, expected):
    def vector(items):
        return "[" + " ".join(L.int(v) for v in items) + "]"

    return "(check " + str(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
