def render(case, args, expected) -> str:
    def vector(values):
        return "[" + " ".join(L.double(float(v)) for v in values) + "]"

    return "(check " + L.int(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
