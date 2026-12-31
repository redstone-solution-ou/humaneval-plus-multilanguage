def render(case, args, expected) -> str:
    parts = [L.int(case)]
    parts.extend(L.int(value) for value in args)
    parts.append("[" + ", ".join(L.int(value) for value in expected) + "]")
    return "check(" + ", ".join(parts) + ")"
