def render(case, args, expected) -> str:
    a, b, c = args
    values = ", ".join(L.float(v) for v in (a, b, c, expected))
    return f"check({case}, {values})"
