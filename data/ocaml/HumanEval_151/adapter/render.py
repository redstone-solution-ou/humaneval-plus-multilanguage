def render(case, args, expected):
    def number(x):
        if isinstance(x, float):
            return "Float (" + L.float(x) + ")"
        return "Int (" + L.int(int(x)) + ")"

    numbers = L.list([number(x) for x in args[0]])
    return "check " + str(case) + " (" + numbers + ") (" + L.int(int(expected)) + ")"
