def render(case, args, expected):
    def number(x):
        if isinstance(x, float):
            return "DoubleNum (" + L.double(x) + ")"
        return "IntNum (" + L.int(int(x)) + ")"

    items = ", ".join(number(x) for x in args[0])
    return "check " + str(case) + " [" + items + "] (" + L.int(expected) + ")"
