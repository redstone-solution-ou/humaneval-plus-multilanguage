def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    parts = [L.int(case)]
    parts.extend(number(arg) for arg in args)
    parts.append(L.double(float(expected)))
    return "(check " + " ".join(parts) + ")"
