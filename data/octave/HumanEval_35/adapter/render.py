def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.num(value)

    items = L.row([number(x) for x in args[0]])
    return f"check({L.num(case)}, {items}, {number(expected)})"
