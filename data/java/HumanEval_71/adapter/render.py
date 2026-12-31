def render(case, args, expected) -> str:
    parts = [str(case)]
    parts.extend(L.double(float(v)) for v in args)
    parts.append(L.double(float(expected)))
    return "check(" + ", ".join(parts) + ")"
