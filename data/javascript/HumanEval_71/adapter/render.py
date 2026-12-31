def render(case, args, expected) -> str:
    parts = [L.int(case)]
    parts.extend(L.float(value) for value in args)
    parts.append(L.float(expected))
    return "check(" + ", ".join(parts) + ")"
