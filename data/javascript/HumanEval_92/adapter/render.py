def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.bigint(int(value))

    parts = [str(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
