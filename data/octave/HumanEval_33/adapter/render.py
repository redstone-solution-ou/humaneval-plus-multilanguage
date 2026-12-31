def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    def row(values):
        return L.row([number(value) for value in values])

    return f"check({L.num(case)}, {row(args[0])}, {row(expected)})"
