def render(case, args, expected):
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    return "check " + str(case) + " " + ints(args[0]) + " " + ints(expected)
