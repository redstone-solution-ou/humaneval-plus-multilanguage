def render(case, args, expected):
    a, b, c = args
    values = ", ".join(L.float(float(v)) for v in (a, b, c, expected))
    return f"check({case}, {values})"
