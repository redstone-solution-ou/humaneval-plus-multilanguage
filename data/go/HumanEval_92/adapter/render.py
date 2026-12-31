def render(case, args, expected):
    def number(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return "int(" + L.int(value) + ")"
        return "float64(" + L.float(value) + ")"

    parts = ["t", str(case)]
    parts.extend(number(a) for a in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
