def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.num(int(value))

    def vector(values):
        return L.row([number(v) for v in values])

    return f"check({case}, {vector(args[0])}, {vector(expected)})"
