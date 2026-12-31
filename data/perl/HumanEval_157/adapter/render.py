def render(case, args, expected) -> str:
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    parts = [L.int(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return "check(" + ", ".join(parts) + ")"
