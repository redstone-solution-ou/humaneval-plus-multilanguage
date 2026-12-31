def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    values = [L.int(case)]
    values.extend(number(value) for value in args)
    values.append(L.bool(expected))
    return "check(" + ", ".join(values) + ")"
