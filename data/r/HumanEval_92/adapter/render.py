def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        value = int(value)
        # -2^31 is NA for an R integer, so it is written as a double.
        if abs(value) <= 2**31 - 1:
            return L.int(value)
        return L.num(value)

    parts = [L.int(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
