def render(case, args, expected) -> str:
    a, b, c = args
    parts = [L.int(case)]
    parts.extend(L.double(float(v)) for v in (a, b, c, expected))
    return "check(" + ", ".join(parts) + ")"
