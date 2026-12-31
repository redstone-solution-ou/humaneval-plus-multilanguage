def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.num(value)

    def vector(values):
        if not values:
            return "numeric(0)"
        return "c(" + ", ".join(number(v) for v in values) + ")"

    return "check(" + ", ".join([L.int(case), vector(args[0]), vector(expected)]) + ")"
