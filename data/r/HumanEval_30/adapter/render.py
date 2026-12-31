def render(case, args, expected) -> str:
    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(L.float(float(v)) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), vector(args[0]), vector(expected)]) + ")"
