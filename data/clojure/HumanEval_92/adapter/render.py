def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(value)

    parts = [L.int(case)]
    parts.extend(number(a) for a in args)
    parts.append(L.bool(expected))
    return "(check " + " ".join(parts) + ")"
