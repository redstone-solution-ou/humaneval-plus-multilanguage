def render(case, args, expected) -> str:
    n, x, y = args
    values = [case, n, x, y, expected]
    return "check(" + ", ".join(L.num(v) for v in values) + ")"
