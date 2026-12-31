def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.long(value)

    items = [str(case)]
    items.extend(number(value) for value in args)
    items.append(L.bool(expected))
    return "Check(" + ", ".join(items) + ")"
