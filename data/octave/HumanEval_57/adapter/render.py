def render(case, args, expected) -> str:
    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.num(int(v))

    items = L.row([number(v) for v in args[0]])
    return f"check({case}, {items}, {L.bool(expected)})"
