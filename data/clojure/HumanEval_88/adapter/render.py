def render(case, args, expected) -> str:
    def vector(values):
        return "[" + " ".join(L.int(int(v)) for v in values) + "]"

    return "(check " + str(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
