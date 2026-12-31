def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    parts = [L.int(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
