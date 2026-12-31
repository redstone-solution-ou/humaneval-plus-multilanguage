def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.num(value)
        if isinstance(value, float):
            return L.float(value)
        return L.str(value)

    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(scalar(v) for v in values) + ")"

    return "check(" + L.int(case) + ", " + vector(args[0]) + ", " + vector(expected) + ")"
