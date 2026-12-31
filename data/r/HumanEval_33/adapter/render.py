def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.num(int(value))

    def vector(values):
        if len(values) == 0:
            return "numeric(0)"
        return "c(" + ", ".join(number(v) for v in values) + ")"

    return f"check({L.int(case)}, {vector(args[0])}, {vector(expected)})"
