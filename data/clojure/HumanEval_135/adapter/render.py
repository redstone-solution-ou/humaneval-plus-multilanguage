def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(value)

    arr = "[" + " ".join(number(x) for x in args[0]) + "]"
    return "(check " + str(case) + " " + arr + " " + L.int(expected) + ")"
