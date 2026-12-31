def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    numbers = "[" + " ".join(number(v) for v in args[0]) + "]"
    return "(check " + str(case) + " " + numbers + " " + L.int(int(expected)) + ")"
