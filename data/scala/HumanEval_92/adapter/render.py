def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.long(value)

    parts = [L.int(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
