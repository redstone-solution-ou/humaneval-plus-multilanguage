def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        return L.double(value)

    def vector(values):
        return "[" + " ".join(scalar(v) for v in values) + "]"

    return "(check " + str(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
