def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return "(Float (" + L.float(value) + "))"
        return "(Int (" + L.int64(int(value)) + "))"

    parts = ["check", str(case)]
    parts.extend(number(value) for value in args)
    parts.append(L.bool(expected))
    return " ".join(parts)
