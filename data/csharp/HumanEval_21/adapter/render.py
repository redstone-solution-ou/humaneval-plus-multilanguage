def render(case, args, expected):
    def lst(values):
        return "new List<double> { " + ", ".join(L.double(v) for v in values) + " }"

    return "Test.Check(" + ", ".join([str(case), lst(args[0]), lst(expected)]) + ")"
