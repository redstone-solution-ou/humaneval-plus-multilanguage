def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    x, y, z = args
    return "check(" + ", ".join([
        L.int(case),
        number(x),
        number(y),
        number(z),
        L.bool(expected),
    ]) + ")"
