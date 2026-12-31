def render(case, args, expected):
    def floats(values):
        return "[]float64{" + ", ".join(L.float(v) for v in values) + "}"

    return "check(t, " + str(case) + ", " + floats(args[0]) + ", " + floats(expected) + ")"
