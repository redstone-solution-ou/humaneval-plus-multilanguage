def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(number(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + vector(args[0]) + ", " + vector(expected) + ")"
