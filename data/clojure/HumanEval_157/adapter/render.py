def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(value)

    sides = " ".join(number(value) for value in args)
    return "(check " + L.int(case) + " [" + sides + "] " + L.bool(expected) + ")"
