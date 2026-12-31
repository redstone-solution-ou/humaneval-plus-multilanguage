def render(case, args, expected):
    def number(v):
        if isinstance(v, float):
            return "(Float (" + L.float(v) + "))"
        return "(Int (" + L.int64(v) + "))"

    parts = ["check", str(case)]
    parts.extend(number(a) for a in args)
    parts.append(L.bool(expected))
    return " ".join(parts)
