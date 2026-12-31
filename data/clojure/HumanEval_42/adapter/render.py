def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    def vector(values):
        return "[" + " ".join(number(v) for v in values) + "]"

    return "(check " + str(case) + " " + vector(args[0]) + " " + vector(expected) + ")"
