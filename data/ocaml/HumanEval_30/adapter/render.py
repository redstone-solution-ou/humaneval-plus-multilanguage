def render(case, args, expected):
    def floats(values):
        return "[" + "; ".join(L.float(float(v)) for v in values) + "]"
    return "check " + L.int(case) + " " + floats(args[0]) + " " + floats(expected)
