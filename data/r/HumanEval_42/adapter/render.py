def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.num(int(v))

    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(number(v) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), vector(args[0]), vector(expected)]) + ")"
