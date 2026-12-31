def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        if abs(value) <= 2 ** 53:
            return "int64(" + L.num(value) + ")"
        return "parse_int64(" + L.str(str(value)) + ")"

    parts = [L.num(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
