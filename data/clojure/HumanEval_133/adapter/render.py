def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(value)

    numbers = "[" + " ".join(number(x) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + numbers + " " + L.int(expected) + ")"
