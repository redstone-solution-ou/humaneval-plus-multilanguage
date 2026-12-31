def render(case, args, expected) -> str:
    parts = [L.int(case)]
    parts.extend(L.double(float(value)) for value in args)
    parts.append(L.double(float(expected)))
    return "check(" + ", ".join(parts) + ")"
