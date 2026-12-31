def render(case, args, expected):
    def doubles(values):
        if not values:
            return "emptyList<Double>()"
        return "listOf(" + ", ".join(L.double(v) for v in values) + ")"

    return "check(" + ", ".join([str(case), doubles(args[0]), doubles(expected)]) + ")"
