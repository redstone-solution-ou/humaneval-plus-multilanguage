def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    parts = [L.int(case)]
    parts.extend(number(arg) for arg in args)
    parts.append(number(expected))
    return "check(" + ", ".join(parts) + ")"
