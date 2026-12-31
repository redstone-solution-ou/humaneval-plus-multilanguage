def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    numbers = L.row([number(x) for x in args[0]])
    pair = L.row([number(x) for x in expected])
    return f"check({case}, {numbers}, {pair})"
